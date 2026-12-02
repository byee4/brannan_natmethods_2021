#!/bin/bash

module load eclipanalysis/0.0.3a;

python /home/bay001/projects/kris_apobec_20200121/scripts/recalculate_motif.py \
--input_dirs /home/bay001/projects/kris_apobec_20200121/permanent_data2/07_scRNA_groups/motifs_deep/*rand*.trial-*conf0.99/ \
--output_dir /home/bay001/projects/kris_apobec_20200121/permanent_data2/07_scRNA_groups/motifs_deep_recalc/ \
--region all \
--p 8 \
--mknown /home/bay001/projects/kris_apobec_20200121/permanent_data2/07_scRNA_groups/motifs_deep/RBFOX2-TIA1-STAMP_round2E_read1_feature_FB_possorted_genome_bam_MD-34_barcodes.rand844.trial-1.txt.fx.annotated.windows_51.e0.001_conf0.99/homer/RBFOX2-TIA1-STAMP_round2E_read1_feature_FB_possorted_genome_bam_MD-34_barcodes.rand844.trial-1.txt.fx.annotated.windows_51.e0.001_conf0.99.bed/all/homerResults/motif1.motif > run_recalculate_motifs.log 2>&1
