# Language and generative models

## EPFL Study Companion

**Academic chatbot · EPFL team project · T5-small**

[Read the final report — The EPFL Study Companion: AI-Powered Academic Assistance (PDF, 9 pages)](../reports/EPFL-Study-Companion.pdf)

Our team investigated how to adapt a compact model to multiple-choice questions about EPFL course material. We separated the task into three stages.

1. Supervised fine-tuning on scientific question answering.
2. Direct Preference Optimization (DPO) to learn from preferred answers.
3. Fine-tuning for single-letter responses to multiple-choice questions.

Our final model achieved **32% accuracy on the project’s EPFL test set**, exceeding the T5-base comparison reported in our study. This measures answer selection on that particular test set. It leaves open how well the model could explain a solution to a student.

### Deployment trade-off

We also explored running the chatbot on devices with limited memory. Quantization reduced the model size from **242 MB to 98 MB**. Multiple-choice accuracy fell from **32% to 29.99%**, a drop of 2.01 percentage points.

## GAN training

[PyTorch notebook](gan/Part_2_GAN.ipynb) · [Compare generated samples](gan/README.md)

**Mathematics of Data · Generative adversarial networks**

I explored two ways to constrain a critic during adversarial training. Weight clipping bounds individual parameter values. Spectral normalization rescales a weight matrix using its largest singular value. The experiments produced separate sets of generated images for comparing the two approaches.

[Back to portfolio](../README.md)
