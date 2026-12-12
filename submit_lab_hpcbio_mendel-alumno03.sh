#!/bin/bash 

#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno03/lab3-git
#SBATCH -J cut-fastq
#SBATCH -N 1
#SBATCH -n 4

for f in *.fastq
do
	srun -n 1 --exclusive ./file-cut.sh "$f" & 
done 
wait
