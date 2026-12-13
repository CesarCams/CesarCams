# César Camus-Emschwiller

**Machine learning engineer · MSc in Robotics, EPFL · Lisbon, Portugal**

I build models that interpret motion and speech. At Surf Eye, I took a surfing maneuver classifier from data annotation to real-time inference. At INESC-ID, I worked on European Portuguese speech recognition for AMALIA.

## Machine learning in practice

| Project | My contribution |
| --- | --- |
| [Surf Eye · Action recognition](projects/surf-eye.md) | Built the annotation tool, trained temporal models on 3D poses and exported them to ONNX for real-time serving with Triton. Code is private. |
| [Surf Eye · Re-identification](projects/surf-eye.md#surfer-re-identification) | Prepared data and benchmarked models for matching surfers across video sequences. Code is private. |
| [INESC-ID · AMALIA-Fala](projects/amalia.md) | Trained a projector connecting a speech encoder to an LLM and evaluated transcription across domains. [Master’s thesis (PDF)](https://github.com/CesarCams/CesarCams/blob/main/reports/AMALIA-thesis.pdf) |
| [Light in Derm · Optical sensors](projects/applied-ml.md#light-in-derm) | Tested whether classifiers generalized to measurements from previously unseen devices. |
| [EPFL Study Companion · Academic chatbot](projects/academic-ml.md#epfl-study-companion) | Our team fine-tuned T5-small for scientific questions, aligned answers with preference data and evaluated a quantized model. [Final report (PDF)](https://github.com/CesarCams/CesarCams/blob/main/reports/EPFL-Study-Companion.pdf) |


## Robotics and control

<a href="https://github.com/CesarCams/CesarCams/blob/main/projects/legged-robotics.md"><img align="right" width="300" src="https://raw.githubusercontent.com/CesarCams/CesarCams/main/assets/trot.gif" alt="Simulated quadruped trotting onto an incline"></a>

**[Legged locomotion](projects/legged-robotics.md)**

I explored oscillator-based gait generation and reinforcement learning in quadruped simulation. The clip shows a trot controlled by coupled oscillators as the robot reaches an incline.

[Explore the gait experiments and bipedal walking project →](projects/legged-robotics.md)

<br clear="right">

| Project | Focus |
| --- | --- |
| [Thymio · Autonomous navigation](projects/thymio.md) | ArUco vision, Kalman filtering and A* replanning on a physical robot. [Try the planning example](examples/replan.py). |
| [Model predictive control](projects/control.md) | Constrained optimization and reference tracking in a MATLAB rocket simulation. [MATLAB source code](projects/mpc/README.md) |
| [SYCAMORE · Bike fleet allocation](projects/bike-sharing.md) | Multi-agent learning with station-level fairness constraints in a shared mobility network. [Project report (PDF)](https://github.com/CesarCams/CesarCams/blob/main/reports/Bike-fleet-allocation.pdf) · Code is private. |
| [Learning by teaching](projects/applied-ml.md#learning-by-teaching) | Pronunciation assessment and speech synthesis for children teaching a virtual NAO robot. [Project report (PDF)](https://github.com/CesarCams/CesarCams/blob/main/reports/Learning-by-teaching.pdf) |

## Applied Data Analysis · Hollywood’s release calendar

**[Explore the interactive data story — And if we were in a time loop?](https://jdrouet27.github.io/ada-template-website_Dat4k/)**

Why do horror films cluster in October? Our EPFL team explored seasonal patterns in film genres and box-office revenue, then tested whether plot summaries and metadata could predict a movie’s release season. Some genre patterns were easy to spot, but predicting individual releases proved much harder.

[Read the analysis on GitHub](https://github.com/jdrouet27/ada-template-website_Dat4k/blob/HEAD/index.md)

## More experiments and code

- [Twitter sentiment analysis](projects/twitter-sentiment.md) · [Classifier experiments](https://github.com/CesarCams/DigitalNomadie2) · [Transformer training scripts](https://github.com/CesarCams/Connection_to_scitas)
- [GAN training](projects/academic-ml.md#gan-training) · Weight clipping and spectral normalization · [PyTorch code and samples](projects/gan/README.md)
- [Parallel programming in C](projects/parallel-programming.md) · [OpenMP and POSIX threads](https://github.com/CesarCams/parallel-programming-ITESM)

I’m particularly interested in applying machine learning to ocean conservation, environmental monitoring and accessibility.
