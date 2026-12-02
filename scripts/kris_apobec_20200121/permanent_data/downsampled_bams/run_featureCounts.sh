#!/bin/bash

module load subreadfeaturecounts;

featureCounts \
-a /projects/ps-yeolab3/bay001/annotations/hg19/gencode_v19/gencode.v19.annotation.gtf \
-s 2 \
-o outputs/counts.txt \
outputs/*.bam
