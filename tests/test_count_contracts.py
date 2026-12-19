"""FeatureCounts normalization is checked against hand-calculated expected values."""
import numpy as np
import pandas as pd
import pytest


@pytest.fixture
def feature_counts():
    return pd.DataFrame({'Chr': ['chr1', 'chr1'], 'Start': [1, 2001], 'End': [1000, 4000], 'Strand': ['+', '-'], 'Length': [1000, 2000], 'sampleA.bam': [10.0, 20.0], 'sampleB.bam': [20.0, 0.0]}, index=['GENE1', 'GENE2'])


def test_tpm_normalizes_by_length_then_sample_total(peak_helpers, feature_counts):
    result = peak_helpers.counts_to_tpm(feature_counts)
    assert result.index.tolist() == ['GENE1', 'GENE2']
    assert result.columns.tolist() == ['sampleA.bam', 'sampleB.bam']
    np.testing.assert_allclose(result.values, [[500000, 1000000], [500000, 0]])
    np.testing.assert_allclose(result.sum(), [1000000, 1000000])


def test_tpm_is_unchanged_when_all_sample_counts_are_scaled(peak_helpers, feature_counts):
    original = peak_helpers.counts_to_tpm(feature_counts)
    scaled = feature_counts.copy(deep=True)
    scaled[['sampleA.bam', 'sampleB.bam']] *= 3
    pd.testing.assert_frame_equal(peak_helpers.counts_to_tpm(scaled), original)


def test_rpkm_uses_all_mapped_counts_and_base_pair_lengths(peak_helpers, feature_counts):
    result = peak_helpers.counts_to_rpkm(feature_counts)
    np.testing.assert_allclose(result.values, [[1000000/3, 1000000], [1000000/3, 0]])


@pytest.mark.parametrize('start,end,expected', [(0, 10, 1), (99, 120, 100)])
def test_bed_to_saf_preserves_gene_and_inclusive_end(peak_helpers, tmp_path, start, end, expected):
    source = tmp_path / 'regions.bed'
    source.write_text(f'chr1\t{start}\t{end}\tGENE1\t0\t-\n')
    result = peak_helpers.read_and_create_SAF(str(source), str(tmp_path))
    assert result == str(tmp_path / 'regions.SAF')
    assert (tmp_path / 'regions.SAF').read_text() == f'GENE1\tchr1\t{expected}\t{end}\t-\n'
    assert source.read_text() == f'chr1\t{start}\t{end}\tGENE1\t0\t-\n'


@pytest.mark.parametrize('real,random,expected', [(0.5, 0.25, 2.0), (0.0, 0.5, 0.0)])
def test_real_random_fraction_ratio(peak_helpers, real, random, expected):
    frame = pd.DataFrame({'fraction': [real], 'mean_rand_fraction': [random]}, index=['cutoff'])
    assert peak_helpers.get_ratio_real_rand('cutoff', frame) == pytest.approx(expected)


@pytest.mark.parametrize('maximum,n_bins', [(1.0, 4), (0.5, 5)])
def test_cutoffs_evenly_partition_observed_fraction_range(peak_helpers, maximum, n_bins):
    frame = pd.DataFrame({'edited_over_all_c': [0.0, maximum/2, maximum]})
    cutoffs, labels = peak_helpers.choose_bins(frame, n_bins)
    assert len(cutoffs) == len(labels) == n_bins
    assert cutoffs[0] == 0
    np.testing.assert_allclose(np.diff(cutoffs), maximum/n_bins)
    np.testing.assert_allclose(labels, [round(i * maximum/n_bins, 4) for i in range(n_bins)])


def test_peak_histogram_reports_median_length(peak_helpers, tmp_path):
    import pybedtools
    peaks = pybedtools.BedTool('chr1\t0\t10\tone\t0\t+\nchr1\t20\t40\ttwo\t0\t-\nchr1\t50\t80\tthree\t0\t+\n', from_string=True)
    assert peak_helpers.plot_histogram_peak_lengths(peaks, 0, str(tmp_path)) == 20.0
    assert (tmp_path / 'peak_lengths.svg').stat().st_size > 100
