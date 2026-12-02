#!/bin/bash
#PBS -N score_exon_edits_bulk_3utr_RBFOX2
#PBS -o score_exon_edits_bulk_3utr_RBFOX2.sh.out
#PBS -e score_exon_edits_bulk_3utr_RBFOX2.sh.err
#PBS -V
#PBS -l walltime=24:00:00
#PBS -l nodes=1:ppn=1
#PBS -A yeo-group
#PBS -q home
#PBS -t 1-0

# Go to the directory from which the script was called
cd $PBS_O_WORKDIR
eval ${cmd[$PBS_ARRAYID]}

