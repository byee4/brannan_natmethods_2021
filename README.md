# Robust single-cell discovery of RNA targets of RNA-binding proteins and ribosomes

Notebooks and scripts for the STAMP (Surveying Targets by APOBEC-Mediated Profiling) and Ribo-STAMP analyses in:

> Brannan KW, Chaim IA, Marina RJ, Yee BA, Kofman ER, Lorenz DA, Jagannatha P, Dong KD, Madrigal AA, Underwood JG, Yeo GW. *Nature Methods* 2021;18(5):507-519. https://doi.org/10.1038/s41592-021-01128-0 (PMID 33963355, PMC8148648). GEO: GSE155729 (SuperSeries).

Only code whose outputs reach a published figure panel, supplementary table, GEO processed file or number in the text is included, plus the upstream steps that produced those inputs. `MANIFEST.md` lists the evidence for each file and what was excluded. Only B. Yee's code is included. Co-author analyses are in the authors' publication-era repository, [YeoLab/Yeo_STAMP_Nature_Methods](https://github.com/YeoLab/Yeo_STAMP_Nature_Methods) (see *Co-author analyses* below).

Layout: `notebooks/<source>/<original subpath>` and `scripts/<source>/<original subpath>`, where `<source>` is
`kris_apobec_20200121` (B. Yee project; `permanent_data` = `/tscc/projects/ps-yeolab3/bay001/kris_apobec_20200121/permanent_data`, `permanent_data2` = `.../from_yeolab4/permanent_data`, `scripts` = `/tscc/nfs/home/bay001/processing_scripts/kris_apobec_20200121/scripts`).

## Contents

### Bulk STAMP: RNA-seq/eCLIP pipeline manifests and read counting (upstream)

| File | Feeds |
|---|---|
| `scripts/kris_apobec_20200121/permanent_data/lenti_common_mapping/featurecounts/run_no3utr_featurecounts.sh` | Upstream: Fig 1E, S1H, S2A |
| `scripts/kris_apobec_20200121/permanent_data/lenti_common_mapping/featurecounts/run_3utr_only_featurecounts.sh` | Upstream: Fig 1E, S1H, S2A |
| `scripts/kris_apobec_20200121/permanent_data/lenti_common_mapping/20191003_riboseq.yaml` | Upstream: Fig 1E, S1H, S2A |
| `scripts/kris_apobec_20200121/permanent_data/lenti_common_mapping/20191220_rnaseq.yaml` | Upstream: Fig 1E, S1H, S2A |
| `scripts/kris_apobec_20200121/permanent_data/lenti_common_mapping/20200228_kris_rnaseq.yaml` | Upstream: Fig 1E, S1H, S2A |
| `scripts/kris_apobec_20200121/permanent_data/lenti_common_mapping/20200309_kris_Apo_rnaseq.yaml` | Upstream: Fig 1E, S1H, S2A |
| `scripts/kris_apobec_20200121/permanent_data/lenti_common_mapping/20200309_kris_missing_rnaseq.yaml` | Upstream: Fig 1E, S1H, S2A |
| `scripts/kris_apobec_20200121/permanent_data/lenti_common_mapping/20200309_kris_RBFOX2_rnaseq.yaml` | Upstream: Fig 1E, S1H, S2A |
| `scripts/kris_apobec_20200121/permanent_data/lenti_common_mapping/20200309_kris_RPS2_rnaseq.yaml` | Upstream: Fig 1E, S1H, S2A |
| `scripts/kris_apobec_20200121/permanent_data/20191003_riboseq.yaml` | Upstream: Bulk STAMP BAMs (hg19) -> SAILOR; GEO |
| `scripts/kris_apobec_20200121/permanent_data/20191220_rnaseq.yaml` | Upstream: Bulk STAMP BAMs -> SAILOR; GEO |
| `scripts/kris_apobec_20200121/permanent_data/20200228_kris_rnaseq.yaml` | Upstream: Bulk STAMP BAMs -> SAILOR; GEO |
| `scripts/kris_apobec_20200121/permanent_data/20200309_kris_Apo_rnaseq.yaml` | Upstream: Bulk STAMP BAMs -> SAILOR; GEO |
| `scripts/kris_apobec_20200121/permanent_data/20200309_kris_missing_rnaseq.yaml` | Upstream: Bulk STAMP BAMs -> SAILOR; GEO |
| `scripts/kris_apobec_20200121/permanent_data/20200309_kris_RBFOX2_rnaseq.yaml` | Upstream: Bulk STAMP BAMs -> SAILOR; GEO |
| `scripts/kris_apobec_20200121/permanent_data/20200309_kris_RPS2_rnaseq.yaml` | Upstream: Bulk STAMP BAMs -> SAILOR; GEO |
| `scripts/kris_apobec_20200121/permanent_data/20200328_kris_rnaseq/RNASEQ_20200328_kris_rnaseq_INPUT.yaml` | Upstream: Bulk STAMP BAMs (Torin-1 TI_* etc.) -> SAILOR; GEO |
| `scripts/kris_apobec_20200121/permanent_data/20200228_kris_eclip_batch1.yaml` | Upstream: STAMP-fusion eCLIP peaks (Figs 1F-H, S1C/F/G/J/K, 4D-F); GEO eCLIP |
| `scripts/kris_apobec_20200121/permanent_data/20200228_kris_eclip_batch2.yaml` | Upstream: as batch1 |
| `scripts/kris_apobec_20200121/permanent_data/20200228_kris_eclip/IDR/kris_apobec.yaml` | Upstream: eCLIP reproducible peaks |
| `scripts/kris_apobec_20200121/permanent_data/20200331_293T_TIA1.yaml` | Upstream: TIA1-APOBEC1 eCLIP (Fig 1K, S1K); GEO TIA_293T |
| `scripts/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/IDR/TIA1.yaml` | Upstream: TIA1 reproducible peaks |
| `scripts/kris_apobec_20200121/permanent_data/20191003_riboseq/run_featureCounts_cds.sh` | Upstream: EPKM denominators (Fig 2C-E, S2) and quartile boxplots |
| `scripts/kris_apobec_20200121/permanent_data/20191003_riboseq/run_featureCounts_cds_and_3utr.sh` | Upstream: EPKM CDS+3'UTR (Fig 2C-E, 6C/E, S6) |
| `scripts/kris_apobec_20200121/permanent_data/20191003_riboseq/run_featureCounts.sh` | Upstream: read counts for TPM (quartile boxplots counts.txt) |
| `scripts/kris_apobec_20200121/permanent_data/20200309_kris_rnaseq_all/run_featureCounts.sh` | Upstream: read counts (all bulk samples) |
| `scripts/kris_apobec_20200121/permanent_data/20200309_kris_rnaseq_all/run_featureCounts_overlapping_multimapping.sh` | Upstream: read counts |
| `scripts/kris_apobec_20200121/permanent_data/20200309_kris_rnaseq_all/featurecounts/run_cds_only_featurecounts.sh` | Upstream: CDS counts for EPKM |
| `scripts/kris_apobec_20200121/permanent_data/downsampled_bams/run_downsample_10M.sh` | Upstream: Fig 2G/2H, S2G-I (10M-read downsampled Torin/vehicle sets) |
| `scripts/kris_apobec_20200121/permanent_data/downsampled_bams/run_downsample_21M.sh` | Upstream: Fig 2F (21M downsample RPS2/APO) |
| `scripts/kris_apobec_20200121/permanent_data/downsampled_bams/run_featureCounts.sh` | Upstream: quartile_boxplots reads downsampled_bams/outputs/counts.txt |
| `scripts/kris_apobec_20200121/permanent_data/20210105_fred_polysome/SRX3586132/RNASEQ_SRX3586132_INPUT.yaml` | Upstream: Fig 2E, S2F, 6C, 6E (GSE109423 polysome-seq reprocessing) |
| `scripts/kris_apobec_20200121/permanent_data/20210105_fred_polysome/SRX3586133/RNASEQ_SRX3586133_INPUT.yaml` | Upstream: as above |
| `scripts/kris_apobec_20200121/permanent_data/20210105_fred_polysome/SRX3586137/RNASEQ_SRX3586137_INPUT.yaml` | Upstream: as above |
| `scripts/kris_apobec_20200121/permanent_data/20210105_fred_polysome/SRX3586138/RNASEQ_SRX3586138_INPUT.yaml` | Upstream: as above |

### Bulk STAMP: SAILOR edit calling, annotation, scoring (01_SAILOR_bulk_rnaseq)

| File | Feeds |
|---|---|
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/00_calculate_coords_with_motif.ipynb` | Upstream: Fig 1F, S1C (motif coordinate BEDs: GCATG/UGCAUG positions in hg19) |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/01_generate_json_manifests.ipynb` | Upstream: All bulk panels; GEO bulk BED/bigWig |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/lenti_dox_sailor.sh` | Upstream: All bulk panels; GEO bulk BED/bigWig |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/lenti_dox_sailor-nterm.sh` | Upstream: Fig S1G (N-terminal RBFOX2 fusion) |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/02_combine_edits_edit_coverage_fraction.ipynb` | GEO GSE155729 bulk *_a0_b0_e0.01.bed.gz; Tables S1/S2/S4 edit coordinates |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/03_generate_annotation_cmds_on_02.ipynb` | Upstream: Annotated edits used by 05/07/15b/quartile boxplots/metagenes |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/annotate_editing_sites.sh` | Upstream: as 03 |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/04_generate_bam_to_bigwig_cmds.ipynb` | GEO GSE155729 bulk *.fwd/rev.sorted.rmdup.readfiltered.sorted.bw; IGV coverage in Figs 1B/C/J/K, 2A/B, 3A |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/bamToBigWig.sh` | as 04 |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/05_generate_score_cmds_on_03.ipynb` | Upstream: 51-nt edit windows (epsilon score) used by IDR (S1A/S1I), 15b, 18 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_edits.sh` | Upstream: as 05 |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/07_generate_exon_score_cmds_on_03.ipynb` | Upstream: Fig 2H, S2G (exon/CDS epsilon scores) |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk-2.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk_cds.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk_cds_RBFOX.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk_cds_Sample.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk_3utr_ApoControl.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk_3utr_RBFOX2.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk_3utr_RPS2.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk_3utr_RPS3.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk_3utr_Sample.sh` | Upstream: as 07 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/score_exon_edits_bulk_3utr_TI.sh` | Upstream: as 07 |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/14_reproducibility/E_IDR_analysis.ipynb` | Fig S1A, S1I (IDR of >=0.5 conf 51-nt windows) |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/15_edit_peak_overlaps_v3.ipynb` | Upstream: original-submission version of Fig S1C; the published S1C/S4B were made by E. Kofman's `AnalyzeOverlap.ipynb` (`figures1c`, `figures4b` in YeoLab/Yeo_STAMP_Nature_Methods) |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/15b_edit_peak_overlaps_v4_batch.ipynb` | Upstream: original-submission version of Fig S1C/S4B (batch across samples incl. TIA1); see 15 |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/figure_1/editc_bar-RBFOX2_orig.sh` | Upstream: as 15b |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/figure_1/editc_bar-TIA1.sh` | Upstream: as 15b |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/17_bed_to_bedgraph_on_02.ipynb` | IGV edit-fraction tracks Figs 1B/C/J/K, 2A/B, 3A |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/19_bulk_bed_to_bam_and_featurecounts.ipynb` | Upstream: Fig 4A (bulk edit counts per gene vs single cell) |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/20_combine_scored_windows_from_07.ipynb` | Upstream: Fig 2H, S2G-I (scored_edits_*.txt) |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/23_motif_finding_on_erics_peaks.ipynb` | Fig 1I (HOMER on de-noised edit clusters) |

### Bulk STAMP: figure notebooks (Figs 1, 2, S1, S2)

| File | Feeds |
|---|---|
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/figure_1/analyze_distance_bt_editing_and_motifs_nonoverlapping.ipynb` | Original-submission version of Fig 1F; the published Fig 1F was made by E. Kofman's `AnalyzeOverlap.ipynb` (`figure1f` in YeoLab/Yeo_STAMP_Nature_Methods) |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/figure_3/quartile_boxplots.ipynb` | Not panel code: edit/C by GSE112353 ribo-seq quartile (Sample_38 vs TI_55); gives the GSE112353 gene count in Methods (n = 19,724). The published Fig 2H/S2G-I (EPKM) are R. J. Marina's (see *Co-author analyses*) |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/01_filter_bed_files.ipynb` | Upstream: Fig 2F/2G/6F metagenes |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/02_select_genes_for_metaplot.ipynb` | Upstream: Fig 2F/2G/6F (Q1 ribo-seq gene set, n=4,677/4,931) |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/03_make_annot_bed.sh` | Upstream: Fig 2F/2G/6F |
| `scripts/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/04_size_cds_utrs.sh` | Upstream: Fig 2F/2G/6F |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/05_annotate_bed_file.ipynb` | Upstream: Fig 2F/2G/6F |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/06_rel_and_abs_dist_calc.ipynb` | Upstream: Fig 2F/2G/6F |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/07_metaPlotR_just_compute_rel_location.ipynb` | Upstream: Fig 2F/2G/6F |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/08_matplotlib_metaPlotR_outputs.ipynb` | Fig 2F (RPS2 vs control vs RBFOX2), 2G (Torin-1 vs vehicle), 6F (metagene_single_cell.svg) |
| `notebooks/kris_apobec_20200121/permanent_data/lenti_common_mapping/featurecounts/make_reference_SAF.ipynb` | Upstream: Fig 1E, S1H, S2A (fusion vs endogenous expression) |
| `notebooks/kris_apobec_20200121/permanent_data/lenti_common_mapping/featurecounts/tpm.ipynb` | Fig 1E, S1H, S2A |
| `notebooks/kris_apobec_20200121/permanent_data/rebuttal/01d_epkm_from_annotated_files.ipynb` | Fig 2C-E, S2F (EPKM vs ribo-seq/polysome RPKM, R^2) |

### Long-read STAMP (Fig 3)

| File | Feeds |
|---|---|
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/03_NANOPORE/SUPPLEMENT_split_bed.ipynb` | Upstream: Fig 3B |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/03_NANOPORE/01_generate_score_cmds_on_03.ipynb` | Upstream: Fig 3B |
| `notebooks/kris_apobec_20200121/permanent_data/final_analysis/03_NANOPORE/02_motif_finding_on_01.ipynb` | Fig 3B (HOMER on >=0.99 long-read edits) |

### Single-cell STAMP (Figs 4-6, S4-S6)

| File | Feeds |
|---|---|
| `scripts/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/00_calmd.sh` | Upstream: Figs 6, S6 (RPS2/control scRNA) |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/01_split_bams.ipynb` | Upstream: Figs 6, S6; GEO RPS2-STAMP_edits / control-STAMP_edits |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/02_generate_json_manifests.ipynb` | Upstream: Figs 6, S6 |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/03_join_editing_results_from_02.ipynb` | Upstream: Figs 6, S6; GEO sc edits |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/05_generate_annotation_cmds_on_03.ipynb` | Upstream: Figs 6, S6 |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/06_generate_bam_to_bigwig_cmds_from_02.ipynb` | Upstream: Figs 6, S6 (coverage for epsilon) |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/07_generate_exon_score_cmds_on_05.ipynb` | Upstream: Fig 6D-G, S6E-G (per-cell epsilon) |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/08_join_exon_scores_from_07.ipynb` | Upstream: Fig 6D-G, S6E-G |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/09_assign_genenames_to_geneids_from_08.ipynb` | Upstream: Fig 6G (Table S8) |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/07g_GEO_generate_exon_score_cmds_on_05.ipynb` | GEO version of 07: scores CDS + 5'UTR + 3'UTR together into `..._merged_scores_no_APO_filter` (April 2020 settings) |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/08g_GEO_join_exon_scores_from_07.ipynb` | GEO version of 08 (no `.cds_only` suffix) |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/09g_GEO_assign_genenames_to_geneids_from_08.ipynb` | GEO GSE155729 RPS2-STAMP (GSM4711284) and control-STAMP (GSM4711283) `*_STAMP_edits` tables |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/10_generate_bed_to_bedgraph_from_02.ipynb` | Upstream: Fig 6H IGV |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/11_bed_to_bedgraph_n_edits_rps2_apo.ipynb` | Fig 6H (top-10 cells IGV tracks) |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/12_sc_bed_to_bam_featurecounts.ipynb` | Upstream: Fig 6A-C, S6 (per-cell edit counts) |
| `scripts/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/RPS2_possorted_genome_bam_MD-featureCounts.sh` | Upstream: as 12/14 |
| `scripts/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/Apo_Control_possorted_genome_bam_MD-featureCounts.sh` | Upstream: as 12/14 |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/14_new_epkm_on_05.ipynb` | Upstream: Fig 6A-C, S6A-D (per-cell CDS EPKM -> I. Chaim UMAP/Louvain) |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/15_join_epkm_scores_from_14.ipynb` | Upstream: Fig 6A-C |
| `notebooks/kris_apobec_20200121/permanent_data2/03_scRNA_APOBEC_RPS2/16_assign_genenames_to_geneids_from_15.ipynb` | Upstream: Fig 6A-C |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/01_split_bams.ipynb` | Upstream: Figs 4, 5A-E, S4, S5A-D; GEO RBP-STAMP_edits |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/02_generate_json_manifests.ipynb` | Upstream: as 01 |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/03_join_editing_results_from_02.ipynb` | Upstream: as 01 |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/05_generate_annotation_cmds_on_03.ipynb` | Upstream: as 01 |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/06_generate_bam_to_bigwig_cmds.ipynb` | Upstream: as 01 |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/07_generate_exon_score_cmds_on_05.ipynb` | Upstream: Fig 5B-D, S5A-C (per-cell epsilon -> UMAP by I. Chaim) |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/09_join_exon_scores_from_07.ipynb` | Upstream: Fig 5B-D |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/10_assign_genenames_to_geneids_from_09.ipynb` | Upstream: Fig 5D (Table S5) |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/11_group_bams.ipynb` | Upstream: Fig 4/5 aggregate (RBFOX2/TIA1 groups) |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/12_generate_json_manifests_on_11.ipynb` | Upstream: as 11 |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/13_join_outputs_from_12.ipynb` | Upstream: as 11 |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/14_generate_annotation_cmds_on_13.ipynb` | Upstream: as 11 |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/15_generate_bam_to_bigwig_cmds_on_12.ipynb` | Upstream: as 11 |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/16_generate_score_cmds_on_12.ipynb` | Upstream: as 11 |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/19_bed_to_bedgraph_n_edits_rbfox2_tia1.ipynb` | Fig 4B, 5E (top-N cells IGV) |
| `notebooks/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/21_sc_bed_to_bam_featurecounts.ipynb` | Upstream: Fig 4A / per-cell edit counts |
| `scripts/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/featureCounts.sh` | Upstream: as 21 |
| `scripts/kris_apobec_20200121/permanent_data2/04_scRNA_RBFOX2_TIA/featureCounts-3utr.sh` | Upstream: as 21 |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/01_split_bams.ipynb` | Upstream: Fig 5F-J, S5E-F; GEO NPC_HEK_*_edits |
| `scripts/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/split-bam.sh` | Upstream: as 01 |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/02_generate_json_manifests.ipynb` | Upstream: as 01 |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/03_join_editing_results_from_02.ipynb` | Upstream: as 01 |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/05_generate_annotation_cmds_on_03.ipynb` | Upstream: as 01 |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/06_generate_bam_to_bigwig_cmds.ipynb` | Upstream: as 01 |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/07_generate_exon_score_cmds_on_05.ipynb` | Upstream: Fig 5G-H (per-cell epsilon; Table S7) |
| `scripts/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/score_exon_edits.sh` | Upstream: as 07 |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/08_join_exon_scores_from_07.ipynb` | Upstream: Fig 5G-H |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/09_assign_genenames_to_geneids_from_08.ipynb` | Upstream: Fig 5G-H, Table S7 |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/10_index_bams_for_coverage_figures.ipynb` | Upstream: Fig 5J IGV |
| `notebooks/kris_apobec_20200121/permanent_data2/05_scRNA_RBFOX2_APO_transient/11_topN_barcodes_individual_bedgraph.ipynb` | Fig 5J (top-5 control/RBFOX2 cells, RPL14/RPL13A) |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/01_group_RBFOX2_TIA_barcodes.ipynb` | Upstream: Fig 4A/C-F, S4, S5D (RBFOX2 capture n=844, TIA1 n=527 aggregates) |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/01_group_random_barcodes_for_downsample_motif.ipynb` | Upstream: Fig 4G |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/01_group_round2E_apobec_barcodes.ipynb` | Upstream: Fig 6C-F, S5F, S6 (population aggregates from I. Chaim lists) |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/01_group_RPS2_Apo_for_metagene.ipynb` | Upstream: Fig 6F (aggregate metagene) |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/02_generate_json_manifests_on_01.ipynb` | Upstream: Figs 4, 6F, S5 |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/03_join_outputs_from_02.ipynb` | Upstream: Figs 4, 6F, S5 |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/04_generate_annotation_cmds_on_03.ipynb` | Upstream: Figs 4, 6F, S5 |
| `scripts/kris_apobec_20200121/permanent_data2/07_scRNA_groups/annotate_editing_sites.sh` | Upstream: as 04 |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/05_generate_bam_to_bigwig_cmds_on_02.ipynb` | Upstream: Figs 4, S5 |
| `scripts/kris_apobec_20200121/permanent_data2/07_scRNA_groups/bamToBigWig.sh` | Upstream: as 05 |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/06_generate_score_cmds_on_03.ipynb` | Upstream: Fig 4G, S5D/F |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/07_motif_finding_on_06.ipynb` | Fig 4G, S5D, S5F (HOMER >=0.99/0.999 windows) |
| `scripts/kris_apobec_20200121/permanent_data2/07_scRNA_groups/run_recalculate_motifs.sh` | Upstream: Fig 4G |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/08_bed_to_bedgraph_on_01.ipynb` | Fig 4B (aggregate RBFOX2 cells track), IGV |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/09_aggr_bed_to_bam_featurecounts.ipynb` | Upstream: Fig 4A |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/10_check_editfrac_bulk_vs_sc_3utr.ipynb` | Fig 4A (bulk vs sc edit fraction, top 200 genes by bulk TPM) |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/10_check_editfrac_bulk_vs_sc_cds.ipynb` | Fig 4A (CDS; same code as `figures/figure4/figure4a2.ipynb` in YeoLab/Yeo_STAMP_Nature_Methods) |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/11_generate_exon_score_cmds_on_03.ipynb` | Upstream: Fig 6E/S6 rebuttal CDS epsilon |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/12_combine_scored_windows_from_11.ipynb` | Upstream: as 11 |
| `notebooks/kris_apobec_20200121/permanent_data2/07_scRNA_groups/15_randn_motif_barcharts_v2.ipynb` | Fig 4G (-log10 p of UGCAUG vs # cells, n=10 trials) |

### Shared helper scripts

| File | Feeds |
|---|---|
| `scripts/kris_apobec_20200121/scripts/calculate_editc_near_peaks.py` | Upstream: Fig S1C/S4B |
| `scripts/kris_apobec_20200121/scripts/score_edits_total_coverage.py` | Upstream: 51-nt windows (IDR, motifs, eCLIP overlap) |
| `scripts/kris_apobec_20200121/scripts/score_edits_total_coverage_np.py` | Upstream: Fig 3B |
| `scripts/kris_apobec_20200121/scripts/score_edits_total_coverage_sc.py` | Upstream: sc aggregate windows (Fig 4G, S5D/F) |
| `scripts/kris_apobec_20200121/scripts/score_edits_total_exon_coverage.py` | Upstream: exon epsilon (Fig 2H, S2G-I) |
| `scripts/kris_apobec_20200121/scripts/score_edits_total_exon_coverage_sc.py` | Upstream: per-cell epsilon (Fig 5B-D, 5G-H, 6D-G) |
| `scripts/kris_apobec_20200121/scripts/split_bams.py` | Upstream: all single-cell figures |
| `scripts/kris_apobec_20200121/scripts/filter_edits.py` | Upstream: ApoControl background filtering of windows |
| `scripts/kris_apobec_20200121/scripts/recalculate_motif.py` | Upstream: Fig 4G |
| `scripts/kris_apobec_20200121/scripts/knownResultsNull.txt` | Upstream: Fig 4G |

### GEO submission

| File | Feeds |
|---|---|
| `notebooks/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/add_randomer_commandline.ipynb` | GEO GSE155729 TIA1 eCLIP raw FASTQ preparation |
| `scripts/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/add_randomer.sh` | as above |
| `scripts/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/merge_fastq.sh` | as above |
| `notebooks/kris_apobec_20200121/GEO_SUBMISSION_FILES/get_bigwigs.ipynb` | GEO GSE155729 processed bulk BED + bigWig |

## Co-author analyses

Panels made by co-authors are not included here. Their code is in [YeoLab/Yeo_STAMP_Nature_Methods](https://github.com/YeoLab/Yeo_STAMP_Nature_Methods) (`figures/figureN/` links each panel to its notebook), except where noted.

| Panels | Author | Code |
|---|---|---|
| Fig 1D, 2C-E, S2B-D/F (EPKM replicates; vs ribo-seq/polysome) | R. J. Marina | `Fig1D_2C-E_S2_epkm_sample_replicates_cds_3utr.ipynb` |
| Fig 2H, S2G-I (EPKM by ribo-seq quartile; Torin-1) | R. J. Marina | `Fig2H_S2_epkm_quartiles_torin_*.ipynb` |
| Fig S2E (CDS vs CDS+3'UTR) | R. J. Marina | `FigS2_CDS_vs_CDS_plus_3UTR.ipynb` |
| Fig S1A, S1I (IDR plots) | R. J. Marina | `S1_IDR_*_plotting.ipynb` |
| Fig S1B, Table S3 (DESeq2) | R. J. Marina | `S1_RBFOX_v_noDox_DESeq2.ipynb` |
| Fig 6C, 6E, S6A-D (bulk vs single-cell EPKM) | R. J. Marina | `Fig6_S6_epkm_clustered_bulk_vs_sc_comparison.ipynb`, `Fig6_escore_bulk_vs_sc_comparison_epkm.ipynb` |
| Edit-cluster de-noising (Poisson filter, merge) | E. R. Kofman | `python_scripts/poisson_filtering_and_merging/` |
| Fig 1F, S1C, S4B | E. R. Kofman | `figure1f.ipynb` / `figures1c.ipynb` |
| Fig 1G, 1H, S1F, S1G, S1J/K, 4C-F, S4A | E. R. Kofman | `figure1g`, `figure4c`, `figure4e`, `figure4f`, `figures1f` notebooks; the eCLIP peak shuffles (`eCLIPShuffle-Cterminus_eCLIP.ipynb`) and the TIA1 HOMER run (Ext. Data Fig 1L, `TIA1_filtered_motif_analysis.sh`) are only in `/tscc/projects/ps-yeolab3/ekofman/New_STAMP_framework` |
| Fig 3C, S3A; GEO PacBio tables | P. Jagannatha | `PacBio/*-bugfix.ipynb` |
| Fig 3A, 3B (ONT); GEO ONT site BEDs | D. A. Lorenz | `Nanopore/` notebooks; bcftools mpileup and motif scripts in `/tscc/projects/ps-yeolab5/d2lorenz/Notebooks/Notebooks/APOBEC/` |
| Fig 3B (PacBio motifs) | P. Jagannatha | `/tscc/projects/ps-yeolab3/pjaganna1/notebooks/STAMP-PacBio/sailor_analysis/HOMER_Motif_Enrichment_RBFOXdp5_pacBio_SAILOR-RBFOXMD_wconf-noReadFilter.ipynb` (not in the repository) |
| Figs 5, 6A/B/D/G, S5, S6E-G; Tables S5-S8 (Scanpy QC, UMAP, clustering, Scrublet) | I. A. Chaim | not in the repository; `/tscc/projects/ps-yeolab3/iachaim/notebooks/10X/APOBEC/*Subsetting_on_non_APO_overlap/` |

## Tools (as used in the code)

- RNA-seq: Yeo lab `rnaseq` pipeline manifests (0.0.2-0.0.4; cutadapt, RepBase filtering, STAR, hg19), Subread featureCounts (`subreadfeaturecounts` module), samtools (1.5/1.9), GENCODE v19 (hg19) annotations. Paper: cutadapt 1.14.0, RepBase 18.05, STAR 2.4.0i, samtools 1.5, featureCounts 1.5.3.
- eCLIP: Yeo lab eCLIP pipeline 0.5.0 manifests, IDR 2.0.2 (`idr/2.0.2`), region-level normalization.
- Edit calling: SAILOR 1.1.0 (`sailor/1.1.0`, C>T mode; `SAILOR-deep` for deep single-cell aggregates), alpha 0, beta 0, edit_fraction 0.01, min_variant_coverage 5; annotator 0.0.14; epsilon (edit/C) window/exon scoring with `score_edits_total_*coverage*.py`; IDR 2.0.2 on 51-nt windows.
- Motifs: HOMER via `eclipanalysis/0.0.3a` (`clip_analysis_legacy` analyze_motifs / findMotifs.pl); paper: HOMER 4.9.1.
- Metagenes: metaPlotR (https://github.com/olarerin/metaPlotR; perl scripts not included).
- Single cell: 10x Cell Ranger outputs from I. A. Chaim (references named `refdata-cellranger-hg19_lenti_common-3.0.0`, i.e. Cell Ranger 3.x references; the paper states Cell Ranger 2.0.1); per-barcode BAM splitting (`split_bams.py`), SAILOR per cell and per aggregate.
- Public data reprocessed: GSE109423 polysome-seq (SRX3586132/33/37/38), GSE112353 and GSE94460 ribo-seq tables.

## Notes

- Kernels: Python 2.7.15 (`python2-essential`, `python2essential (tscc)`, `bfx`) for pipeline/command-generation notebooks; Python 3.6.7 (`python3-essential`, `python3-essential-tscc`, `python3essential (tscc)`, `python3essential-module`, `python3essential (brian)`) for most analysis notebooks; Python 3.10.6 (`python3essential 0.0.5 (tscc)`) for two single-cell EPKM join notebooks re-saved in 2022; R 3.5.1 for `07_metaPlotR_just_compute_rel_location.ipynb`.
- Notebook outputs and execution counts were cleared; cell metadata emptied. Code is unmodified except the file paths and environments noted below for the metagene and `03_scRNA_APOBEC_RPS2` notebooks.
- Paths refer to the original storage on the UCSD TSCC cluster (`/home/...` is now `/tscc/nfs/home/...`, `/projects/...` is now `/tscc/projects/...`). No data are included.
- `figure_*` folder names in the source project follow the bioRxiv draft numbering, not the published figures (e.g. source `figure_3` = published Fig 2 Ribo-STAMP; source `figure_1` = published Fig 1F/S1C).
- `figure_3/metagenes/*.ipynb` (Fig 2F, 2G, 6F) are the 2021-03-23 versions (YeoLab/Yeo_STAMP_Nature_Methods commit 9329ad6, same code as the 2023 git snapshot in `kris_apobec_20200121/notebooks/`), with file paths updated for the current TSCC. They plot Fig 2F and 6F with the "Riboseq2" Q1 gene set (R. J. Marina's `rps2_for_boxplots_RepsCombined_quartiles.txt`); the published Fig 2F and 6F match these outputs (e.g. 6F TIA1-population peak ~10,400 edits). The final GitHub commit (7e39058, 2021-03-24) switched Fig 2F/6F to the GSE112353 Q1 set (n = 4,677) that the Methods describe, but those plots are not the published panels. Fig 2G uses the GSE112353 TORIN set and is the same in both. The working copies in `permanent_data` were re-edited in Feb-Mar 2024 (a "redo" writing to `inputs/redo`) and are not used. The two metaPlotR shell scripts (`03_make_annot_bed.sh`, `04_size_cds_utrs.sh`) exist only in their 2024 form; their working directory was set back to `inputs/`.
- Re-run in 2026 (`figure_3/environment.yml`, conda env `brannan2021_py36`; R notebook 07 in `ressential.sif`; `bioperl` 1.7.8, `bedtools` 2.29.2; metaPlotR olarerin/metaPlotR 2446ae1): all GSE112353-based inputs and outputs (all 40 conf>=0.5 BEDs, Q1 n = 4,677, 70 rel_location files, Fig 2G) are byte-identical to 2021. Fig 2F/6F have 11-19% fewer edits on re-run (e.g. RPS2 196,931 vs 223,915), because the Riboseq2 Q1 annotation the 2021 plots used (`hg19_annot.riboseq2.Q1.bed`, 2021-01-24, 3,609 genes) was built from an earlier gene list; re-running 02 gives 3,597 genes and 574 different transcripts. The 2021 annotation file is still in `permanent_data/final_analysis/figure_3/inputs`.
- The `permanent_data2/03_scRNA_APOBEC_RPS2` notebooks were re-saved after publication (2022-2023 mtimes). As saved, 07-09 are the December 2020 CDS-only version (the same code as YeoLab/Yeo_STAMP_Nature_Methods). The GEO tables were made with the April 2020 settings, recorded in `score_exon_edits.sh` (2020-04-07) and the May 2020 `.ipynb_checkpoints` copies: 07 scored CDS + 5'UTR + 3'UTR together, 08 had no `.cds_only` suffix and 09 matched `*possorted_*.tsv`. `07g`/`08g`/`09g` are 07-09 with only those settings restored.
- As saved, 07 passes only the 3'UTR file but writes to `..._scores_cds_only`, so 07-09 do not reproduce the `cds_only` outputs either (a re-run matched the original `3utr_only` scores for 329 of 329 cells).
- Re-run in 2026 on 329 cells (01 -> 02 -> 03 -> 05 -> 06 -> 07g -> 08g -> 09g): every cell matches the GEO RPS2-STAMP and control-STAMP tables string for string. The paths and environments in `03_scRNA_APOBEC_RPS2` were updated for that run: `/home/` and `/projects/` paths to `/tscc/...`; the 10x reference and barcode lists point to I. A. Chaim's Cell Ranger outputs directly; 02 sources `scripts/.../03_scRNA_APOBEC_RPS2/sailor-1.1.0_env.sh` (by absolute path) because the `sailor/1.1.0` module is retired; 07 runs the scoring jobs in `python3essential-0.0.1` (pandas 0.24.1; current pandas raises ZeroDivisionError); 08/09 need pandas 0.24 for bit-exact output; 12 renames a duplicate column that current pandas rejects.
- The SNP file in 02 names chromosomes `chr1`, but the 10x hg19 reference uses `1`, so SAILOR removed no dbSNP sites from the single-cell calls. The GEO processing text says dbSNP v147 filtering was applied.
- 01 writes both of its job scripts to the same file name (the second, for missing barcodes, also uses the non-MD BAM for RPS2). 12 references 3'UTR outputs it doesn't create. 10's input is unreadable.
- Large auto-generated per-cell command scripts (`bedToBigWig.sh`, 58-80 MB; `annotate_editing_sites.sh`, 7 MB; `07_score_exon_edits.sh`, 28 MB) were not included; they are regenerated by the notebooks that wrote them.
- The GEO single-cell `*_STAMP_edits.txt` tables are written by `permanent_data2/03_scRNA_APOBEC_RPS2/09g_GEO_assign_genenames_to_geneids_from_08.ipynb` (RPS2 and control; the GEO files are byte-identical to the April 2020 outputs, md5 d39db917... and b327cb35...) and the analogous `04_scRNA_RBFOX2_TIA/10_` and `05_*/09_` notebooks (not re-run).
- Not found: per-step edit-cluster filter counts (Ext. Data Fig 1D/E); the text counts 6,003, 1,841 and 6,623 cells. metaPlotR perl scripts are third-party.

## License

See `LICENSE` (UC Regents, non-commercial academic use).
