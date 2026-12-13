# César Camus-Emschwiller

**Machine learning engineer · MSc in Robotics, EPFL · Lisbon, Portugal**

I build models that interpret motion and speech. At Surf Eye, I took a surfing maneuver classifier from data annotation to real-time inference. At INESC-ID, I worked on European Portuguese speech recognition for AMALIA.

## Professional experience

### Surf Eye · Computer vision for surfing

I built annotation tools, trained temporal models on 3D poses and deployed the maneuver classifier using ONNX and NVIDIA Triton. I also benchmarked models for matching surfers across videos. The code, footage and model weights are private.

[Maneuver recognition](https://github.com/CesarCams/CesarCams/blob/main/projects/surf-eye.md#maneuver-recognition) · [Surfer re-identification](https://github.com/CesarCams/CesarCams/blob/main/projects/surf-eye.md#surfer-re-identification)

### INESC-ID · AMALIA-Fala

For my master’s thesis, I trained a projector to connect a speech encoder to a Portuguese language model. I evaluated transcription across domains and Portuguese varieties.

[Project overview](https://github.com/CesarCams/CesarCams/blob/main/projects/amalia.md) · [Thesis (PDF)](https://github.com/CesarCams/CesarCams/blob/main/reports/AMALIA-thesis.pdf) · [Speech models](https://huggingface.co/collections/amalia-llm/amalia-fala)

### Light in Derm · Optical sensors

I tested whether classifiers trained on multichannel optical measurements could generalize to devices they had never seen.

[How I evaluated the models](https://github.com/CesarCams/CesarCams/blob/main/projects/applied-ml.md#light-in-derm)

## Academic projects

### EPFL Study Companion · Academic chatbot

Could a compact language model answer multiple-choice questions from EPFL courses? Our team fine-tuned T5-small on scientific questions and used direct preference optimization. Quantization reduced the model size from **242 MB to 98 MB**, while accuracy fell from **32% to 29.99%**.

[Project report (PDF)](https://github.com/CesarCams/CesarCams/blob/main/reports/EPFL-Study-Companion.pdf) · [Training and evaluation](https://github.com/CesarCams/CesarCams/blob/main/projects/academic-ml.md#epfl-study-companion)

### Applied Data Analysis · Hollywood’s release calendar

Why do horror films cluster in October? In *And if we were in a time loop?*, our EPFL team explored seasonal patterns in film genres and box-office revenue. We found clear patterns across genres, but predicting an individual movie’s release season from its plot and metadata proved much harder.

[Explore the interactive story](https://jdrouet27.github.io/ada-template-website_Dat4k/) · [Website source](https://github.com/jdrouet27/ada-template-website_Dat4k)

### GAN training · Generating clothing images

I trained a Wasserstein GAN on Fashion-MNIST to compare two ways of constraining the critic. Weight clipping limits individual parameters. Spectral normalization rescales a weight matrix. The image grids show samples from both runs after **50 epochs**.

[PyTorch notebook](https://github.com/CesarCams/CesarCams/blob/main/projects/gan/Part_2_GAN.ipynb) · [Compare generated images](https://github.com/CesarCams/CesarCams/blob/main/projects/gan/README.md) · [Method](https://github.com/CesarCams/CesarCams/blob/main/projects/academic-ml.md#gan-training)

### Robotics and control

#### Legged locomotion

I explored oscillator-based gait generation and reinforcement learning in quadruped simulation. The clip shows a robot trotting onto an incline under the control of coupled oscillators.

<a href="https://github.com/CesarCams/CesarCams/blob/main/projects/legged-robotics.md"><img width="360" src="https://raw.githubusercontent.com/CesarCams/CesarCams/main/assets/trot.gif" alt="Simulated quadruped trotting onto an incline"></a>

[Gait experiments and bipedal walking](https://github.com/CesarCams/CesarCams/blob/main/projects/legged-robotics.md)

#### Navigation, control and applied research

- **[Thymio navigation](https://github.com/CesarCams/CesarCams/blob/main/projects/thymio.md)** combines ArUco vision, Kalman filtering and A* replanning on a physical robot. [Try the planning example](https://github.com/CesarCams/CesarCams/blob/main/examples/replan.py)
- **[Model predictive control](https://github.com/CesarCams/CesarCams/blob/main/projects/control.md)** covers constrained optimization and reference tracking in a rocket simulation. [MATLAB code](https://github.com/CesarCams/CesarCams/blob/main/projects/mpc/README.md)
- **[Bike fleet allocation](https://github.com/CesarCams/CesarCams/blob/main/projects/bike-sharing.md)** explores multi-agent learning with fairness constraints at each station. The code is private. [SYCAMORE report (PDF)](https://github.com/CesarCams/CesarCams/blob/main/reports/Bike-fleet-allocation.pdf)
- **[Learning by teaching](https://github.com/CesarCams/CesarCams/blob/main/projects/applied-ml.md#learning-by-teaching)** uses pronunciation assessment and speech synthesis to help children teach a virtual NAO robot. [CHILI report (PDF)](https://github.com/CesarCams/CesarCams/blob/main/reports/Learning-by-teaching.pdf)

### More experiments and code

- [Twitter sentiment analysis](https://github.com/CesarCams/CesarCams/blob/main/projects/twitter-sentiment.md) · [Classifier experiments](https://github.com/CesarCams/DigitalNomadie2) · [Transformer training scripts](https://github.com/CesarCams/Connection_to_scitas)
- [Parallel programming in C](https://github.com/CesarCams/CesarCams/blob/main/projects/parallel-programming.md) · [OpenMP and POSIX threads](https://github.com/CesarCams/parallel-programming-ITESM)

I’m particularly interested in applying machine learning to ocean conservation, environmental monitoring and accessibility.
