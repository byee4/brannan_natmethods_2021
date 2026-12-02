#!/bin/bash

TOP=200
WORKDIR=/tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/inputs
GENOMEDIR=/tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/inputs/chromosomes

perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/make_annot_bed.pl --genomeDir ${GENOMEDIR} --genePred ${WORKDIR}/hg19_gencode_v19.riboseq.top${TOP}.genePred > ${WORKDIR}/hg19_annot.riboseq.top${TOP}.bed # top 200 translated
perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/make_annot_bed.pl --genomeDir ${GENOMEDIR} --genePred ${WORKDIR}/hg19_gencode_v19.riboseq.Q1.genePred > ${WORKDIR}/hg19_annot.riboseq.Q1.bed # top Q1 translated
perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/make_annot_bed.pl --genomeDir ${GENOMEDIR} --genePred ${WORKDIR}/hg19_gencode_v19.riboseq.IRES.genePred > ${WORKDIR}/hg19_annot.riboseq.IRES.bed # IRES genes
perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/make_annot_bed.pl --genomeDir ${GENOMEDIR} --genePred ${WORKDIR}/hg19_gencode_v19.riboseq.TORIN.genePred > ${WORKDIR}/hg19_annot.riboseq.TORIN.bed # TORIN genes
perl /tscc/nfs/home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/figure_3/metagenes/metaPlotR/make_annot_bed.pl --genomeDir ${GENOMEDIR} --genePred ${WORKDIR}/hg19_gencode_v19.riboseq2.Q1.genePred > ${WORKDIR}/hg19_annot.riboseq2.Q1.bed # Riboseq2