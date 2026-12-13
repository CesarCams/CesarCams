# AMALIA-Fala · European Portuguese speech recognition

**INESC-ID · EPFL master’s thesis**

[Read the final thesis — Equipping an Existing Portuguese LLM with Speech-to-Text Capabilities (PDF, 84 pages)](../reports/AMALIA-thesis.pdf)

[Explore the released speech models on Hugging Face](https://huggingface.co/collections/amalia-llm/amalia-fala)

## How can a text model transcribe speech?

I trained a projector to map speech encoder outputs into the input space of AMALIA. This let me compare speech encoders and language model variants while keeping the two backbones frozen.

## Evaluation and findings

I evaluated transcription on familiar domains, unseen domains and different varieties of Portuguese. Among the systems I tested, the AMALIA speech encoder paired with AMALIA-DPO performed best on European Portuguese.

The thesis also examines merging domain-specific projectors and correcting preliminary transcripts with audio. These experiments produced smaller gains than the main AMALIA-Fala refinement.

[Back to portfolio](../README.md)
