#!/bin/bash
#PBS -N add_randomer
#PBS -o add_randomer.sh.out
#PBS -e add_randomer.sh.err
#PBS -V
#PBS -l walltime=12:00:00
#PBS -l nodes=1:ppn=1
#PBS -A yeo-group
#PBS -q home
#PBS -t 1-10

# Go to the directory from which the script was called
cd $PBS_O_WORKDIR
cmd[1]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep1_clip.A01.r1.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep1_clip.A01.r1.fq.gz.addbarcode.fq.gz -b A01"
cmd[2]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep1_clip.B06.r1.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep1_clip.B06.r1.fq.gz.addbarcode.fq.gz -b B06"
cmd[3]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep1_clip.A01.r2.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep1_clip.A01.r2.fq.gz.addrandomer.fq.gz"
cmd[4]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep1_clip.B06.r2.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep1_clip.B06.r2.fq.gz.addrandomer.fq.gz"
cmd[5]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep1_input.NIL.r2.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep1_input.NIL.r2.fq.gz.addrandomer.fq.gz"
cmd[6]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep2_clip.C01.r1.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep2_clip.C01.r1.fq.gz.addbarcode.fq.gz -b C01"
cmd[7]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep2_clip.D8f.r1.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep2_clip.D8f.r1.fq.gz.addbarcode.fq.gz -b D08fixed"
cmd[8]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep2_clip.C01.r2.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep2_clip.C01.r2.fq.gz.addrandomer.fq.gz"
cmd[9]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep2_clip.D8f.r2.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep2_clip.D8f.r2.fq.gz.addrandomer.fq.gz"
cmd[10]="module load python2essential;python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/results/TIA_293T.rep2_input.NIL.r2.fq.gz -o /home/bay001/projects/kris_apobec_20200121/permanent_data/20200331_293T_TIA1/GEO/TIA_293T.rep2_input.NIL.r2.fq.gz.addrandomer.fq.gz"
eval ${cmd[$PBS_ARRAYID]}

