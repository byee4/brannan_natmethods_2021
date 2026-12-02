#!/bin/bash
#PBS -N lenti_dox_sailor
#PBS -o lenti_dox_sailor.sh.out
#PBS -e lenti_dox_sailor.sh.err
#PBS -V
#PBS -l walltime=72:00:00
#PBS -l nodes=1:ppn=4
#PBS -A yeo-group
#PBS -q home
#PBS -t 1-26

# Go to the directory from which the script was called
cd $PBS_O_WORKDIR
cmd[1]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R7_S14_L001_R1_001_a0_b0_e0.01.json"
cmd[2]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R16_S23_L002_R1_001_a0_b0_e0.01.json"
cmd[3]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R13_S21_L002_R1_001_a0_b0_e0.01.json"
cmd[4]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R1_S5_L001_R1_001_a0_b0_e0.01.json"
cmd[5]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R21_S28_L002_R1_001_a0_b0_e0.01.json"
cmd[6]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R4_S11_L001_R1_001_a0_b0_e0.01.json"
cmd[7]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./RBFOX2-0_S6_L001_R1_001_a0_b0_e0.01_noRmDup.json"
cmd[8]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R5_S12_L001_R1_001_a0_b0_e0.01.json"
cmd[9]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R20_S27_L002_R1_001_a0_b0_e0.01.json"
cmd[10]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R11_S7_L001_R1_001_a0_b0_e0.01.json"
cmd[11]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R12_S8_L001_R1_001_a0_b0_e0.01.json"
cmd[12]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./RBFOX2-50_S13_L002_R1_001_a0_b0_e0.01_noRmDup.json"
cmd[13]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R19_S26_L002_R1_001_a0_b0_e0.01.json"
cmd[14]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R23_S30_L002_R1_001_a0_b0_e0.01.json"
cmd[15]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R10_S6_L001_R1_001_a0_b0_e0.01.json"
cmd[16]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R2_S9_L001_R1_001_a0_b0_e0.01.json"
cmd[17]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R18_S25_L002_R1_001_a0_b0_e0.01.json"
cmd[18]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R3_S10_L001_R1_001_a0_b0_e0.01.json"
cmd[19]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R22_S29_L002_R1_001_a0_b0_e0.01.json"
cmd[20]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R6_S13_L001_R1_001_a0_b0_e0.01.json"
cmd[21]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R17_S24_L002_R1_001_a0_b0_e0.01.json"
cmd[22]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R8_S15_L001_R1_001_a0_b0_e0.01.json"
cmd[23]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R24_S31_L002_R1_001_a0_b0_e0.01.json"
cmd[24]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./RBFOX2-1000_S20_L002_R1_001_a0_b0_e0.01_noRmDup.json"
cmd[25]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R9_S16_L001_R1_001_a0_b0_e0.01.json"
cmd[26]="module load sailor/1.1.0;cd /home/bay001/projects/kris_apobec_20200121/permanent_data/final_analysis/01_SAILOR_bulk_rnaseq/outputs;./R14_S22_L002_R1_001_a0_b0_e0.01.json"
eval ${cmd[$PBS_ARRAYID]}

