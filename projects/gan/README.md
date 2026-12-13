# Wasserstein GAN on Fashion-MNIST

[Open the PyTorch notebook](Part_2_GAN.ipynb) · [Training utilities](lib/utils.py)

In this EPFL Mathematics of Data project, I compared two ways to constrain a Wasserstein GAN critic. Weight clipping bounds each parameter individually. Spectral normalization rescales weights using a matrix norm.

## Samples after 50 epochs

| Weight clipping | Spectral normalization |
| --- | --- |
| ![Weight clipping samples](weight_clip.png) | ![Spectral normalization samples](spectral_norm.png) |

These grids come from the original training runs. They show individual samples and do not establish which method performs better across runs.

## Run the experiment

From this directory, install the dependencies in a Python environment and launch Jupyter.

```sh
python -m pip install torch torchvision matplotlib numpy tqdm ipywidgets jupyterlab
python -m jupyterlab Part_2_GAN.ipynb
```

Run the cells in order. The training helper downloads Fashion-MNIST on first use. The notebook selects CUDA, Apple MPS or CPU. To compare methods, restart the kernel, change `mode` from `weight_clip` to `spectral_norm` and rerun. Each run writes images to its own directory.

Adapted from the MathsOfData2 coursework notebook with the accompanying course utilities.

[Back to portfolio](../../README.md)
