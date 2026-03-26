#!/bin/bash
#SBATCH --job-name=sft_trl
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=64
#SBATCH --gres=gpu:4
#SBATCH --time=02:00:00
#SBATCH --hint=nomultithread 
#SBATCH --qos=qos_gpu_h100-dev
#SBATCH --account=wuh@h100
#SBATCH --constraint=h100
#SBATCH --output=log_%x-%j.out

module load arch/h100 
module load uv/0.8.3
module load cuda/12.8.0
source $SCRATCH/handbook/bin/activate

export HF_HUB_OFFLINE=1

cd ~/alignment-handbook

ACCELERATE_LOG_LEVEL=info accelerate launch \
    --config_file recipes/luciole_1b/all_new/ddp_debug.yaml scripts/sft.py \
    --config $1