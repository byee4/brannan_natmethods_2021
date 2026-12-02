#!/bin/bash

module load subreadfeaturecounts;

featureCounts \
-a featureCounts \
-a /home/bay001/projects/kris_apobec_20200121/permanent_data2/07_scRNA_groups/inputs/genes.cds_and_3utr.SAF \
-F SAF \
-o counts.cds_and_3utr.txt \
-s 2 \
results/*.bam
