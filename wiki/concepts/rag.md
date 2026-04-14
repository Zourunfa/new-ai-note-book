---
title: RAG (检索增强生成)
created: 2026-04-13
updated: 2026-04-13
type: concept
tags: [rag, fine-tuning, architecture]
sources: [raw/articles/gemma-swedish-finetuning-2025.md]
---

# RAG (检索增强生成)

一种通过在生成响应前从外部知识库检索相关信息来优化 LLM 输出 的技术。

## 三个步骤

1. **上下文检索：** 给定查询 q，从知识库 D 中检索 k 个相关文档
2. **组合拼接：** 将检索到的上下文与原始查询拼接
3. **生成响应：** LLM 利用组合后的上下文生成响应

## 优点

- 无需重训练即可扩展模型知识
- 相比完全重训练成本更低
- 提供可解释性（可追溯信息来源）
- 支持最新信息

## Embedding 方法

| 方法 | 描述 |
|------|------|
| FastText | 在领域数据上训练 embedding |
| Sentence-BERT | 预训练多语言 embedding |

## 在 [[gemma-swedish-finetuning]] 中的应用

用于为 Gemma 2 提供瑞典文化和历史知识，解决关于瑞典事实的幻觉问题。

## 相关概念

- [[lora]]
- [[fine-tuning]]
- [[gemma-2]]
