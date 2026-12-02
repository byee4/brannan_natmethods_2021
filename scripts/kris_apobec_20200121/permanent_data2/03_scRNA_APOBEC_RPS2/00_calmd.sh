#!/bin/bash

module load samtools/1.9;

samtools calmd --threads 15 -rb \
inputs/Apo_Control_possorted_genome_bam.bam \
inputs/refdata-cellranger-hg19_lenti_common-3.0.0/fasta/genome.fa > inputs/Apo_Control_possorted_genome_bam_MD.bam

samtools index inputs/Apo_Control_possorted_genome_bam_MD.bam