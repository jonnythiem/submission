#!/bin/bash

# Define the list of values for --wm_type
WMs=("GSreference" "GSoptimised" "PRC" "GSchroma" "GSppReference")

# Define other default arguments
GSARGS="--fpr 1e-6"
DISTORTION="--distortion gaussian_std_fixed gaussian_std_fixed gaussian_std_fixed gaussian_std_fixed --distortion_value 0.05 0.5 1 2"
DISTORTIONBLUR="--distortion gaussian_blur_r gaussian_blur_r gaussian_blur_r gaussian_blur_r --distortion_value 4 6 8 12"

#generation
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --experiment batch_create --verbose --amount 10 --wm_type GSreference $GSARGS
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --experiment batch_create --verbose --amount 10 --wm_type PRC
#CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --experiment batch_create --verbose --amount 10000 --wm_type GSppReference $GSARGS --t 7 --prompt_dataset_split train
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --experiment batch_create --verbose --amount 10000 --wm_type T2SU $GSARGS --prompt_dataset_split train

LARGE="--large --filepath ./data/large/"

#top 100
TOP="--batch_size 1 --amount 100 --experiment top --verbose --filepath_img ./images/"
# $GPUPIN python3 final_experiment.py --wm_type GSreference $GSARGS $TOP
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type GSoptimised $GSARGS $TOP --randomness_check $LARGE
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type GSoptimised $GSARGS $TOP --db_lookup
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type GSchroma $GSARGS $TOP 
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type PRC $TOP
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type T2SU $TOP $GSARGS
#python3 final_experiment.py --wm_type T2SUChroma  $TOP --collection_name t2su2
#python3 final_experiment.py --wm_type T2SUDB  $TOP
#python3 final_experiment.py --wm_type T2SUrandcheck  $TOP


#misses 2
MISSESTWO="--batch_size 1 --amount 100 --experiment misses --verbose --filepath_img ./images/"
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type GSreference $GSARGS $MISSESTWO
# CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type GSoptimised $GSARGS $MISSESTWO --randomness_check $LARGE
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type GSoptimised $GSARGS $MISSESTWO --db_lookup
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type GSchroma $GSARGS $MISSESTWO 
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type PRC $MISSESTWO
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type GSppReference $MISSESTWO $GSARGS --t 7
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type T2SU $MISSESTWO
#python3 final_experiment.py --wm_type T2SUChroma  $MISSESTWO --collection_name t2su2
#python3 final_experiment.py --wm_type T2SUDB  $MISSESTWO
#python3 final_experiment.py --wm_type T2SUrandcheck  $MISSESTWO


#random 2
RANDOMTWO="--batch_size 1 --amount 1000 --step_size 10 --experiment random --verbose --filepath_img ./images/"
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type GSreference $GSARGS $RANDOMTWO
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type GSchroma $GSARGS $RANDOMTWO
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type GSoptimised $GSARGS $RANDOMTWO --randomness_check $LARGE
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type GSoptimised $GSARGS $RANDOMTWO --db_lookup
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type PRC $RANDOMTWO
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment.py --wm_type GSppReference $RANDOMTWO $GSARGS --t 7 --exact_inversion
CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type T2SU $RANDOMTWO
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type T2SUChroma  $RANDOMTWO --collection_name t2su2
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type T2SUDB  $RANDOMTWO
#CUDA_VISIBLE_DEVICES=0 python3 final_experiment.py --wm_type T2SUrandcheck  $RANDOMTWO
#noisy 
# NOISYTWO="--amount 2 --experiment random --verbose --filepath_img ./images/ --filepath ./data/"
# NOISE="--distortion jpeg_ratio gaussian_blur_r gaussian_std_fixed --distortion_value 90 2 0.05"
# CUDA_VISIBLE_DEVICES=1 python3 final_experiment_noisy.py --wm_type GSreference GSoptimised1 $GSARGS $NOISYTWO $NOISE
