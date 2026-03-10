#!/bin/bash

# Define the list of values for --wm_type
WMs=("GSreference" "PRC" "GSppReference", "sd21vanilla", "T2S", "T2SU")

COMPARE="--default_imgs ./images/sd21vanilla2/"

for wm in "${WMs[@]}"; do
    echo "$wm"
    CUDA_VISIBLE_DEVICES=1 python3 quality_fid.py $COMPARE --generated_imgs ./images/$wm
done
