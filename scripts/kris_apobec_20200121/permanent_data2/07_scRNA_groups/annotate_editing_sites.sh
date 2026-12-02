#!/bin/bash
#PBS -N annotate_editing_sites
#PBS -o annotate_editing_sites.sh.out
#PBS -e annotate_editing_sites.sh.err
#PBS -V
#PBS -l walltime=2:00:00
#PBS -l nodes=1:ppn=2
#PBS -A yeo-group
#PBS -q home
#PBS -t 1-0

# Go to the directory from which the script was called
cd $PBS_O_WORKDIR
eval ${cmd[$PBS_ARRAYID]}

