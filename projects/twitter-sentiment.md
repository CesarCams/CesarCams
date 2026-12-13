# Twitter sentiment analysis

**EPFL · Machine learning** · [Main repository](https://github.com/CesarCams/DigitalNomadie2) · [Training runs](https://github.com/CesarCams/Connection_to_scitas)

Can a lightweight classifier use fixed tweet embeddings, or is it worth fine-tuning the language model? This coursework explored both approaches for predicting positive and negative sentiment.

## Follow one experiment

1. [Extract embeddings](https://github.com/CesarCams/DigitalNomadie2/blob/main/clean%20scripts/save_embeddings.py) to represent each tweet as a vector.
2. [Compare classifiers](https://github.com/CesarCams/DigitalNomadie2/blob/main/clean%20scripts/classifier_optimization.py) on saved features. Separating feature extraction from classification makes it possible to test several classifiers without running the encoder again.
3. [Inspect the MLP evaluation](https://github.com/CesarCams/DigitalNomadie2/blob/main/mlp_cross_validation.py) to see how five folds, accuracy and F1 are used.

## Fine-tuning alternative

The [MiniLM](https://github.com/CesarCams/Connection_to_scitas/blob/main/fine_tuning_miniLM.py) and [Twitter RoBERTa](https://github.com/CesarCams/Connection_to_scitas/blob/main/fine_tuning_twitter_roberta.py) experiments update the encoder itself. Their submission CSVs contain predictions. A fair comparison with the feature-based approach would require scoring both on the same held-out tweets.

[Ethics report](https://github.com/CesarCams/DigitalNomadie2/blob/main/DigitalNomadie_Ethics.pdf) · [All projects](../README.md)
