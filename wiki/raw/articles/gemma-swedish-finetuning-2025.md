# Fine Tuning Methods for Low-resource Languages

**arXiv:** 2510.04139v1  
**Authors:** Anton Johansson, Tim Bakkenes, Daniel Wang (Tsinghua University)  
**Date:** 2025  
**Category:** cs.CL  

## Abstract

The rise of Large Language Models has not been inclusive of all cultures. The models are mostly trained on English texts and culture which makes them underperform in other languages and cultural contexts. By developing a generalizable method for preparing culturally relevant datasets and post-training the Gemma 2 model, this project aimed to increase the performance of Gemma 2 for an underrepresented language and showcase how others can do the same to unlock the power of Generative AI in their country and preserve their cultural heritage.

## Key Contributions

1. **Hybrid approach combining LoRA + RAG** for Swedish language adaptation
2. **Generalizable dataset preparation pipeline** for low-resource languages
3. **Demonstrated feasibility** of fine-tuning Gemma 2B for underrepresented languages

## Methodology

- **Fine-tuning:** LoRA (Low-Rank Adaptation) with rank=8
- **RAG:** Retrieval Augmented Generation using FastText and pretrained Sentence-BERT embeddings
- **Dataset:** 500 Swedish prompt-response pairs + external knowledge base
- **Training:** TensorFlow, Cosine Decay with Warm-Up, Early Stopping
- **Hardware:** Google Colab A100 GPU (90GB VRAM)

## Results

- Question Answering F1: 64.98% (pretrain) → 77.63% (fine-tuned + RAG)
- Translation BLEU: 0.29 (pretrain) → 0.46 (fine-tuned)
- Overfitting was a major challenge with small dataset

## Related Work

- BigScience BLOOM
- Meta "No Language Left Behind" (NLLB)
- GPT-SW3 (Swedish model)

## References

Full paper at: https://arxiv.org/abs/2510.04139
