#!/usr/bin/bash

#!/bin/bash -l

# Use the current working directory, default
#SBATCH -D ./

# Use the current environment, default
#SBATCH --export=ALL

# Specifiy username
#SBATCH -J pathogenicityIsland

# Specify dtime limit
#SBATCH -t 23:30:00

# Request the partition
#SBATCH -p nodes

# Request the number of nodes
#SBATCH -N 1

# Request the number of cores
#SBATCH -n 40



#conda activate pi-pipeline


PI_PIPELINE_ENTRYPOINT=${PI_PIPELINE_ENTRYPOINT:-parasitismIslandPipeline.py}
"$PI_PIPELINE_ENTRYPOINT" -t 40 config_300724.yml

