"""Combine independent background draws without losing interval records."""

import importlib
import tempfile
from pathlib import Path
from unittest.mock import Mock

import pandas as pd
import pybedtools
import pytest


@pytest.mark.parametrize("count", [1, 3])
def test_randomized_background_keeps_both_independent_draws(
    tmp_path, monkeypatch, count
):
    source = (
        Path(__file__).resolve().parents[1] / "scripts/kris_apobec_20200121/scripts"
    )
    monkeypatch.syspath_prepend(str(source))
    monkeypatch.setattr(tempfile, "tempdir", str(tmp_path))
    # shuffle and sort are external bedtools operations. The combination uses
    # real BED records produced from the two simulated engine results.
    monkeypatch.setattr(pybedtools.BedTool, "sort", lambda bed: bed)
    module = importlib.import_module("calculate_editc_near_peaks")
    frames = [
        pd.DataFrame(
            [
                (
                    "chr1",
                    offset + i * 20,
                    offset + i * 20 + 10,
                    f"draw{offset}_{i}",
                    0,
                    "+",
                )
                for i in range(count)
            ],
            columns=["chrom", "start", "end", "name", "score", "strand"],
        )
        for offset in [0, 100]
    ]
    draws = [pybedtools.BedTool.from_dataframe(frame) for frame in frames]
    peaks = Mock()
    peaks.shuffle.side_effect = draws
    inclusion = tmp_path / "allowed.bed"
    inclusion.write_text("chr1\t0\t1000\n")

    result = list(module.randomize_peaks(peaks, str(inclusion)))

    assert len(result) == 2 * count
    assert {r.name for r in result} == {
        name for frame in frames for name in frame["name"]
    }
    assert all(r.end - r.start == 10 for r in result)
    assert peaks.shuffle.call_count == 2
    assert all(
        call.kwargs["incl"] == str(inclusion) for call in peaks.shuffle.call_args_list
    )
