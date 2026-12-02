#!/bin/bash
#PBS -N lenti_dox_sailor-nterm
#PBS -o lenti_dox_sailor-nterm.sh.out
#PBS -e lenti_dox_sailor-nterm.sh.err
#PBS -V
#PBS -l walltime=72:00:00
#PBS -l nodes=1:ppn=4
#PBS -A yeo-group
#PBS -q home
#PBS -t 1-2

# Go to the directory from which the script was called
cd $PBS_O_WORKDIR
cmd[1]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./APOBEC-only_a0_b0_e0.01.json"
cmd[2]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./RBFOX2_a0_b0_e0.01.json"
eval ${cmd[$PBS_ARRAYID]}

