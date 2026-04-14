---
title: Gemma Fine-tuning Papers Comparison
created: 2026-04-13
updated: 2026-04-13
type: comparison
tags: [comparison, llm, fine-tuning]
sources: [raw/articles/gemma-swedish-finetuning-2025.md, raw/articles/gemma-financial-sentiment-2024.md]
---

# Gemma Fine-tuning Papers Comparison

Comparison of two Gemma fine-tuning papers in this wiki.

## Papers Overview

| Aspect | [[gemma-swedish-finetuning]] | [[gemma-financial-sentiment]] |
|--------|------------------------------|-------------------------------|
| **Target** | Swedish language | Financial sentiment |
| **Model** | Gemma 2B | Gemma-7B |
| **Method** | LoRA + RAG | PEFT/SFTTrainer |
| **Domain** | Cultural preservation | Finance NLP |
| **Year** | 2025 | 2024 |

## Method Comparison

| Technique | Swedish Paper | Financial Paper |
|-----------|-------------|-----------------|
| Fine-tuning approach | LoRA (rank=8) | PEFT with SFTTrainer |
| External knowledge | RAG (FastText, Sentence-BERT) | No RAG |
| Training framework | TensorFlow | Not specified |
| Key challenge | Overfitting | Neutral class detection |

## Results Comparison

| Metric | Swedish (Fine-tuned + RAG) | Financial (Fine-tuned) |
|--------|---------------------------|------------------------|
| Primary metric | F1=77.63% (QA) | Accuracy=0.874 |
| Improvement | +12.65% F1 | +24.4% accuracy |

## Key Insights

1. **LoRA effectiveness:** Both papers successfully used LoRA-based methods
2. **RAG value:** Swedish paper showed RAG helps with factual knowledge
3. **Overfitting:** Both papers noted overfitting challenges with small datasets
4. **Domain adaptation:** Both demonstrated domain-specific fine-tuning benefits

## Related Concepts

- [[Gemma-2]]
- [[LoRA]]
- [[RAG]]
- [[PEFT]]
- [[Fine-tuning]]
