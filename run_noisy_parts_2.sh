#!/bin/bash

# Define the list of values for --wm_type
WMs=("GSreference" "GSoptimised" "PRC" "GSchroma" "GSppReference")

# Define other default arguments
GSARGS="--fpr 1e-6"
DISTORTIONGS="--distortion gaussian_std_fixed gaussian_std_fixed gaussian_std_fixed gaussian_std_fixed --distortion_value 0.05 0.5 1 2"
DISTORTIONBLUR="--distortion gaussian_blur_r gaussian_blur_r gaussian_blur_r gaussian_blur_r --distortion_value 4 6 8 12"
DISTORTIONBRIGHT="--distortion brightness_factor brightness_factor brightness_factor brightness_factor brightness_factor --distortion_value 2 4 6 8 12"
DISTORTIONJPEG="--distortion jpeg_ratio jpeg_ratio --distortion_value 80 20"
#generation
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --experiment batch_create --verbose --amount 10 --wm_type GSreference $GSARGS
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --experiment batch_create --verbose --amount 10 --wm_type PRC
#CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --experiment batch_create --verbose --amount 10000 --wm_type GSppReference $GSARGS --t 7 --prompt_dataset_split train

#top 100
TOP="--batch_size 1 --amount 100 --experiment top --verbose --filepath_imgs ./images/ --filepath_imgs_safe ./images/noisy/ --filepath ./data/exact/"


GSWMS="--wm_type GSppReference --verify"
CUDA_VISIBLE_DEVICES=1 python3 final_experiment_noisy_twoparts.py $GSARGS $TOP $DISTORTIONJPEG $GSWMS
CUDA_VISIBLE_DEVICES=1 python3 final_experiment_noisy_twoparts.py $GSARGS $TOP $DISTORTIONBRIGHT $GSWMS
#CUDA_VISIBLE_DEVICES=1 python3 final_experiment_noisy_twoparts.py $GSARGS $TOP $DISTORTIONGS $GSWMS
#CUDA_VISIBLE_DEVICES=1 python3 final_experiment_noisy_twoparts.py $GSARGS $TOP $DISTORTIONBLUR $GSWMS