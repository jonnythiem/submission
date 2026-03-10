#!/bin/bash


#CUDA_VISIBLE_DEVICES=3 python3 nonceDB_chroma2.py --image_folder ../../COCO/val2017 --collection_name large --image_prefix coco- --renewChroma
#CUDA_VISIBLE_DEVICES=3 python3 nonceDB_chroma2.py --image_folder ../../COCO/train2017 --collection_name large --image_prefix coco-
CUDA_VISIBLE_DEVICES=3 python3 nonceDB_chroma2.py --collection_name large --image_prefix coco- --image_dataset coco
CUDA_VISIBLE_DEVICES=3 python3 nonceDB_chroma2.py --image_folder ./images/GSreference --collection_name large --image_prefix img-
CUDA_VISIBLE_DEVICES=4 python3 nonceDB_chroma2.py --image_folder ./images/PRC --collection_name large --image_prefix prc-