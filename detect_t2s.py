#try to detect t2s watermarks


import argparse

from utils.wm.wm_utils import WmProviders
from utils.pipe import pipe_utils
from PIL import Image
import torch
from utils.utils import *
from utils.pipe import pipe_utils
parser = argparse.ArgumentParser() 
# wm_type
parser.add_argument("--wm_type", type=str, default="T2S", choices=["GSreference","PRC","GSoptimised","GSchroma","GSppReference","T2S"])  # add your new wm_type here 
parser.add_argument("--resolution", type=int, default=512)
parser.add_argument("--num_inference_steps", type=int, default=50)
parser.add_argument("--num_inversion_steps", type=int, default=50)
parser.add_argument("--guidance_scale", type=float, default=7.5)
parser.add_argument("--filepath",type=str,default="./data/",help="where to store the results")
parser.add_argument("--filepath_imgs",type=str,default="./images/")

parser.add_argument("--amount",type=int,default=3,help="how many images in total?")
parser.add_argument('--key_channel_idx', default=0, type=int, help="where to put the key and not the message")


args, unknown_args = parser.parse_known_args()

TAU = 0.674
MODELID ="stabilityai/stable-diffusion-2-1-base"
SCHEDULER ="DDIM"
DEVICE = torch.device("cuda" if torch.cuda.is_available() else "cpu")
folder_path = args.filepath_imgs+"/"+args.wm_type+"/"
pipe_provider = pipe_utils.get_pipe_provider(pretrained_model_name_or_path=MODELID,
                                             schedulers_name=SCHEDULER,
                                             resolution=args.resolution,
                                             device=DEVICE,
                                             eager_loading=True,
                                             disable_tqdm=True)


#invert two images
latents = list()
large_positions = list()
for i in range(args.amount):
    print(i)
    img = Image.open(folder_path+str(i)+".png")

    results_inversion = pipe_provider.invert_images(images=img, num_inference_steps=args.num_inversion_steps)
    zT_retrieved = results_inversion["zT_torch"]
    latents.append(zT_retrieved)

    #get positions for larger quantile
    #reversed_key_channel = latent[ self.key_channel_idx, :, :]

    flatlat = zT_retrieved[0,args.key_channel_idx,:,:].flatten().cpu().numpy()
    large_positions.append(np.abs(flatlat)> TAU)

#see if matches
from itertools import combinations
print("watermarked")
for i,j in combinations(large_positions,2):
    print(np.count_nonzero(i==j))


