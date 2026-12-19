"""The published set-indexing API is exercised in its pandas 1.x runtime."""

import importlib
from pathlib import Path

import pandas as pd
import pytest

pytestmark = pytest.mark.skipif(
    int(pd.__version__.split(".")[0]) >= 2,
    reason="The documented set-valued selector requires pandas 1.x; CI runs a separate legacy job",
)


@pytest.mark.parametrize(
    "edited,expected",
    [
        ({"HIGH"}, ["HIGH"]),
        ({"MID"}, ["HIGH", "MID"]),
        ({"LOW"}, ["HIGH", "MID", "LOW"]),
    ],
)
def test_tpm_cutoff_uses_the_lowest_expressed_edited_gene(
    tmp_path, monkeypatch, edited, expected
):
    source = (
        Path(__file__).resolve().parents[1] / "scripts/kris_apobec_20200121/scripts"
    )
    monkeypatch.syspath_prepend(str(source))
    module = importlib.import_module("calculate_editc_near_peaks")
    # Equal gene lengths make the TPM order depend only on read counts, with
    # ZERO excluded by every positive cutoff. No genomic tools are invoked.
    sample = "synthetic.bam"
    table = pd.DataFrame(
        {
            "Geneid": ["HIGH", "MID", "LOW", "ZERO"],
            "Chr": ["chr1"] * 4,
            "Start": [1, 101, 201, 301],
            "End": [100, 200, 300, 400],
            "Strand": ["+"] * 4,
            "Length": [100] * 4,
            sample: [40, 20, 10, 0],
        }
    ).set_index("Geneid")
    counts = tmp_path / "counts.tsv"
    with counts.open("w") as handle:
        handle.write("# synthetic featureCounts fixture\n")
        table.to_csv(handle, sep="\t")
    bed = tmp_path / "random.bed"
    bed.write_text(
        "".join(
            f"chr1\t{i * 100}\t{i * 100 + 100}\t{gene}\t0\t+\n"
            for i, gene in enumerate(table.index)
        )
    )
    out = tmp_path / "filtered"
    out.mkdir()

    result = module.filter_tpm(str(counts), str(bed), sample, edited, str(out))

    assert Path(result) == out / "random.expressed.bed"
    rows = pd.read_csv(result, sep="\t", header=None)
    assert rows[3].tolist() == expected
    assert all(rows[2] - rows[1] == 100)
