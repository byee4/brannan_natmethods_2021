#!/bin/bash

module load subreadfeaturecounts;

featureCounts \
-a /home/bay001/projects/kris_apobec_20200121/permanent_data2/07_scRNA_groups/inputs/genes.cds_only.SAF \
-F SAF \
-s 2 \
-o featurecounts/counts.cds_only.txt \
results/*.sorted.bam
