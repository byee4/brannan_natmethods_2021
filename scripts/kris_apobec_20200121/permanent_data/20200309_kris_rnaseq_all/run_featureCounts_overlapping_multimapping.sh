#!/bin/bash

module load subreadfeaturecounts;

featureCounts \
-a /projects/ps-yeolab3/bay001/annotations/hg19/gencode_v19/gencode.v19.annotation.gtf \
-s 2 \
-O \
-M \
-R CORE \
-o counts.overlapping.multimapping.txt \
/home/bay001/projects/kris_apobec_20200121/permanent_data/20200309_kris_rnaseq_all/*.bam
