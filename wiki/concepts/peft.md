---
title: PEFT (参数高效微调)
created: 2026-04-13
updated: 2026-04-13
type: concept
tags: [peft, fine-tuning, optimization]
sources: [raw/articles/gemma-financial-sentiment-2024.md]
---

# PEFT (参数高效微调)

一类只微调少量附加参数、同时保持大部分预训练模型参数不变的技术。

## 常见方法

- **LoRA**（低秩自适应）
- **Adapter Tuning**（适配器调优）
- **Prefix Tuning**（前缀调优）
- **Prompt Tuning**（提示调优）

## 优点

- 降低计算和存储成本
- 缓解灾难性遗忘
- 支持多任务学习
- 训练迭代更快

## 论文应用

[[gemma-financial-sentiment]] 使用 SFTTrainer（简单微调训练器）配合 PEFT 对 Gemma-7B 进行金融情绪分析微调。

## 相关概念

- [[lora]]
- [[fine-tuning]]
