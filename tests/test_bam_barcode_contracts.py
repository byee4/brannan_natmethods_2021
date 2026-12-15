"""Barcode filtering on tiny indexed BAMs, using real alignment records."""

import importlib.util
from pathlib import Path

import pysam
import pytest


@pytest.fixture(scope="module")
def api():
    source = (
        Path(__file__).resolve().parents[1]
        / "scripts/kris_apobec_20200121/scripts/split_bams.py"
    )
    spec = importlib.util.spec_from_file_location("barcode_split_api", source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def make_bam(path, records):
    header = {
        "HD": {"VN": "1.6", "SO": "coordinate"},
        "SQ": [{"SN": "chr1", "LN": 1000}],
    }
    with pysam.AlignmentFile(str(path), "wb", header=header) as handle:
        for index, (name, barcode, gene, flag) in enumerate(records):
            read = pysam.AlignedSegment(handle.header)
            read.query_name = name
            read.query_sequence = "A" * 20
            read.flag = flag
            read.query_qualities = pysam.qualitystring_to_array("I" * 20)
            if flag & 4:
                read.reference_id = -1
                read.reference_start = -1
            else:
                read.reference_id = 0
                read.reference_start = 10 + index * 25
                read.mapping_quality = 60
                read.cigarstring = "20M"
                read.set_tag("MD", "20")
            if barcode is not None:
                read.set_tag("CB", barcode)
            if gene is not None:
                read.set_tag("GX", gene)
            handle.write(read)
    pysam.index(str(path))
    return str(path)


@pytest.fixture
def barcoded_bam(tmp_path):
    return make_bam(
        tmp_path / "barcoded.bam",
        [
            ("keep_a", "CELL-A", "GENE1", 0),
            ("keep_b", "CELL-B", "GENE2", 0),
            ("keep_a_second", "CELL-A", "GENE3", 0),
            ("no_barcode", None, "GENE1", 0),
            ("no_gene", "CELL-A", None, 0),
            ("secondary", "CELL-A", "GENE1", 256),
            ("unmapped", "CELL-A", "GENE1", 4),
        ],
    )


@pytest.mark.parametrize(
    "records,expected",
    [
        ([], 0),
        ([("mapped", "A", "G", 0)], 1),
        ([("mapped", "A", "G", 0), ("unmapped", "A", "G", 4)], 2),
    ],
)
def test_readcount_includes_mapped_and_unmapped_records(
    api, tmp_path, records, expected
):
    path = make_bam(tmp_path / "count.bam", records)
    assert api.get_readcount(path) == expected


@pytest.mark.parametrize(
    "selected,invert,expected",
    [
        ({"CELL-A"}, False, ["keep_a", "keep_a_second"]),
        ({"CELL-A"}, True, ["keep_b"]),
        ({"CELL-A", "CELL-B"}, False, ["keep_a", "keep_b", "keep_a_second"]),
        (set(), False, []),
        (set(), True, ["keep_a", "keep_b", "keep_a_second"]),
    ],
)
def test_group_split_preserves_header_order_and_only_eligible_barcodes(
    api, barcoded_bam, tmp_path, selected, invert, expected
):
    destination = tmp_path / "selected.bam"
    assert api.split_bams_group(barcoded_bam, str(destination), selected, v=invert) == 0
    with (
        pysam.AlignmentFile(str(destination), "rb") as result,
        pysam.AlignmentFile(barcoded_bam, "rb") as original,
    ):
        assert result.header.to_dict() == original.header.to_dict()
        reads = list(result)
        assert [read.query_name for read in reads] == expected
        assert all(read.has_tag("CB") and read.has_tag("GX") for read in reads)
        assert all(read.query_sequence == "A" * 20 for read in reads)


@pytest.mark.parametrize(
    "selected,expected",
    [
        ({"CELL-A"}, {"CELL-A": ["keep_a", "keep_a_second"]}),
        ({"CELL-B", "absent"}, {"CELL-B": ["keep_b"]}),
    ],
)
def test_individual_split_groups_reads_by_requested_barcode(
    api, barcoded_bam, tmp_path, selected, expected
):
    groups = api.split_bams(barcoded_bam, str(tmp_path), selected)
    assert {
        barcode: [read.query_name for read in reads]
        for barcode, reads in groups.items()
    } == expected


def test_individual_split_omits_duplicate_alignments(api, tmp_path):
    path = make_bam(
        tmp_path / "duplicates.bam",
        [("original", "A", "G", 0), ("duplicate", "A", "G", 1024)],
    )
    groups = api.split_bams(path, str(tmp_path), {"A"})
    assert [read.query_name for read in groups["A"]] == ["original"]
