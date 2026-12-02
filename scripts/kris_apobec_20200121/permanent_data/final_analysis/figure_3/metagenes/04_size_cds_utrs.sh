#!/bin/bash
TOP=200
WORKDIR=/tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/inputs

echo "Sorting BED files"

sort -k1,1 -k2,2n ${WORKDIR}/hg19_annot.riboseq.top${TOP}.bed > ${WORKDIR}/hg19_annot.riboseq.top${TOP}.sorted.bed
sort -k1,1 -k2,2n ${WORKDIR}/hg19_annot.riboseq.Q1.bed > ${WORKDIR}/hg19_annot.riboseq.Q1.sorted.bed
sort -k1,1 -k2,2n ${WORKDIR}/hg19_annot.riboseq.IRES.bed > ${WORKDIR}/hg19_annot.riboseq.IRES.sorted.bed
sort -k1,1 -k2,2n ${WORKDIR}/hg19_annot.riboseq.TORIN.bed > ${WORKDIR}/hg19_annot.riboseq.TORIN.sorted.bed
sort -k1,1 -k2,2n ${WORKDIR}/hg19_annot.riboseq2.Q1.bed > ${WORKDIR}/hg19_annot.riboseq2.Q1.sorted.bed

echo "Calculating CDS/UTR sizes"

perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/size_of_cds_utrs.pl --annot ${WORKDIR}/hg19_annot.riboseq.top${TOP}.sorted.bed > ${WORKDIR}/riboseq.region_sizes.top${TOP}.txt
perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/size_of_cds_utrs.pl --annot ${WORKDIR}/hg19_annot.riboseq.Q1.sorted.bed > ${WORKDIR}/riboseq.region_sizes.Q1.txt
perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/size_of_cds_utrs.pl --annot ${WORKDIR}/hg19_annot.riboseq.IRES.sorted.bed > ${WORKDIR}/riboseq.region_sizes.IRES.txt
perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/size_of_cds_utrs.pl --annot ${WORKDIR}/hg19_annot.riboseq.TORIN.sorted.bed > ${WORKDIR}/riboseq.region_sizes.TORIN.txt
perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/size_of_cds_utrs.pl --annot ${WORKDIR}/hg19_annot.riboseq2.Q1.sorted.bed > ${WORKDIR}/riboseq2.region_sizes.Q1.txt
