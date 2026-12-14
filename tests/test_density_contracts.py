"""Published scoring variants retain strand-specific density in genomic order."""
import importlib.util
from pathlib import Path

import pyBigWig
import pytest


@pytest.mark.parametrize('filename', ['score_edits_total_coverage.py', 'score_edits_total_coverage_np.py', 'score_edits_total_coverage_sc.py', 'score_edits_total_exon_coverage.py', 'score_edits_total_exon_coverage_sc.py'])
@pytest.mark.parametrize('strand,expected', [('+', [1.0, 0.0, 3.0]), ('-', [-1.0, 0.0, -3.0])])
def test_density_variants_read_coordinates_and_zero_signal_gaps(filename, strand, expected, tmp_path):
    directory = Path(__file__).resolve().parents[1] / 'scripts' / 'kris_apobec_20200121' / 'scripts'
    spec = importlib.util.spec_from_file_location('scoring_variant', directory / filename)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    paths = [tmp_path / 'positive.bw', tmp_path / 'negative.bw']
    for path, values in zip(paths, [[1.0, 3.0], [-1.0, -3.0]]):
        with pyBigWig.open(str(path), 'w') as handle:
            handle.addHeader([('1', 10)])
            handle.addEntries(['1', '1'], [0, 2], ends=[1, 3], values=values)
    density = module.ReadDensity(str(paths[0]), str(paths[1]), name='synthetic')
    try:
        assert density.values('1', 0, 3, strand) == expected
    finally:
        density.pos.close()
        density.neg.close()
