# MIRG-RL

## Datasets:
1. Links to medical datasets:
MGrounding-630k dataset: https://huggingface.co/datasets/Michael4933/MGrounding-630k
2. The MIRG-RL data used in this paper are stored in [/MIRG-RL/dataset](https://github.com/ZEUS2035/MIRG-RL/tree/main/data). The images in the data should be downloaded from the provided link and stored at the corresponding path.

## Model：
The model weights are available on [HuggingFace](https://huggingface.co/2U35/MIRG-RL-7B/tree/main).

## Train:
Our two-stage training process is conducted mainly based on [ms-swift](https://github.com/modelscope/ms-swift), where the whole LLM backbone parameters are finetuned. We provide our training script for these two stages.

## Evaluation:
We follow the [MIG-Bench](https://github.com/thunlp/Migician?tab=readme-ov-file#Inference) eval. We provide our eval script.