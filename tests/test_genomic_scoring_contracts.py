"""Genomic coordinate contracts shared by the published scoring variants."""

import importlib.util
import tempfile
from pathlib import Path
from types import SimpleNamespace

import gffutils
import pybedtools
import pytest

VARIANTS = [
    "score_edits_total_coverage.py",
    "score_edits_total_coverage_np.py",
    "score_edits_total_coverage_sc.py",
    "score_edits_total_exon_coverage.py",
    "score_edits_total_exon_coverage_sc.py",
]


@pytest.fixture(scope="module", params=VARIANTS)
def api(request):
    path = (
        Path(__file__).resolve().parents[1]
        / "scripts/kris_apobec_20200121/scripts"
        / request.param
    )
    spec = importlib.util.spec_from_file_location("genomic_coordinate_api", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


@pytest.mark.parametrize(
    "text,expected", [("chr1\t100\nchr2\t55\n", {"chr1": 100, "chr2": 55}), ("", {})]
)
def test_chromosome_lengths_are_read_as_integer_boundaries(
    api, tmp_path, text, expected
):
    path = tmp_path / "chrom.sizes"
    path.write_text(text)
    assert api.create_chrom_sizes_dict(str(path)) == expected


@pytest.mark.parametrize("strand", ["+", "-"])
@pytest.mark.parametrize(
    "center,flank,expected",
    [(10, 0, (10, 11)), (10, 2, (8, 13)), (1, 3, (0, 5)), (98, 4, (94, 100))],
)
def test_windows_include_center_and_clip_to_chromosome_boundaries(
    api, center, flank, expected, strand
):
    site = pybedtools.create_interval_from_list(
        ["chr1", str(center), str(center + 1), "editing-site", "7.5", strand]
    )
    window = api.create_window_interval(site, flank, {"chr1": 100})
    assert (window.start, window.end) == expected
    assert (window.chrom, window.name, window.score, window.strand) == (
        "chr1",
        "editing-site",
        "7.5",
        strand,
    )
    assert 0 <= window.start <= center < window.end <= 100


def test_gene_positions_convert_annotation_starts_to_bed_coordinates(api, tmp_path):
    gtf = (
        'chr1\tsynthetic\tgene\t11\t20\t.\t+\t.\tgene_id "GENE_A";\n'
        'chr2\tsynthetic\tgene\t1\t10\t.\t-\t.\tgene_id "GENE_B";\n'
        'chr1\tsynthetic\texon\t12\t18\t.\t+\t.\tgene_id "GENE_A"; transcript_id "TX_A";\n'
    )
    database = gffutils.create_db(
        gtf,
        dbfn=str(tmp_path / "genes.db"),
        from_string=True,
        disable_infer_genes=True,
        disable_infer_transcripts=True,
    )
    assert dict(api.get_gene_positions_dict(database)) == {
        "GENE_A": {"chrom": "chr1", "start": 10, "end": 20, "strand": "+"},
        "GENE_B": {"chrom": "chr2", "start": 0, "end": 10, "strand": "-"},
    }


@pytest.mark.parametrize(
    "strand,expected",
    [
        ("+", {"chr1:101": 2.0, "chr1:102": 3.0}),
        ("-", {"chr1:103": 4.0, "chr1:104": 5.0}),
    ],
)
@pytest.mark.parametrize("sequence", ["AcCgGt", "atatat"])
def test_base_positions_use_genomic_offsets_and_absolute_strand_coverage(
    api, tmp_path, monkeypatch, strand, expected, sequence
):
    monkeypatch.setattr(tempfile, "tempdir", str(tmp_path))
    window = pybedtools.BedTool(
        f"chr1\t100\t106\twindow\t0\t{strand}\n", from_string=True
    )
    genome = tmp_path / "genome.fa"
    genome.write_text(">chr1\n" + "N" * 100 + sequence + "N" * 94 + "\n")
    extracted = tmp_path / "window.fa"
    extracted.write_text(">window\n" + sequence + "\n")

    def extract(bed, **kwargs):
        assert kwargs["fi"] == str(genome)
        return SimpleNamespace(seqfn=str(extracted))

    # Isolate FASTA extraction and density I/O; reader-specific chromosome
    # naming is covered separately by the existing BigWig reader tests.
    monkeypatch.setattr(pybedtools.BedTool, "sequence", extract)

    def values(chrom, start, end, strand):
        assert (chrom, start, end) == ("chr1", 100, 106)
        return [float(i if strand == "+" else -i) for i in range(1, 7)]

    density = SimpleNamespace(values=values)
    assert api.get_c_positions_and_coverage_in_window(window, density, str(genome)) == (
        {} if sequence == "atatat" else expected
    )
