---
title: Gemma 2
created: 2026-04-13
updated: 2026-04-13
type: entity
tags: [llm, base-model, google]
sources: [raw/articles/gemma-swedish-finetuning-2025.md]
---

# Gemma 2

Google's open-source large language model, successor to Gemma.

## Overview

Gemma 2 is available in multiple sizes: 2B, 9B, and 27B parameters. It is designed for instruction-following and text generation tasks.

## Variants

| Size | Use Case |
|------|----------|
| 2B | Edge devices, limited compute |
| 9B | General purpose |
| 27B | High-capability tasks |

## Fine-tuning for Swedish

In [[gemma-swedish-finetuning]], the 2B variant was fine-tuned for Swedish language using LoRA + RAG approach.

## Fine-tuning for Financial Sentiment

In [[gemma-financial-sentiment]], the 7B variant was fine-tuned for financial news sentiment classification using SFTTrainer with PEFT.

## Related

- [[LoRA]] - Low-Rank Adaptation technique used
- [[RAG]] - Retrieval Augmented Generation
- [[PEFT]] - Parameter-Efficient Fine-Tuning
