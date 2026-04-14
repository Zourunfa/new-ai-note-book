---
title: 微调 (Fine-tuning)
created: 2026-04-13
updated: 2026-04-13
type: concept
tags: [fine-tuning, training]
sources: [raw/articles/gemma-swedish-finetuning-2025.md, raw/articles/gemma-financial-sentiment-2024.md]
---

# 微调 (Fine-tuning)

将预训练语言模型通过修改部分参数来适应特定任务的过程。

## 概述

微调弥合了通用预训练模型与领域特定任务之间的差距。

## 全量微调 vs 参数高效微调

| 方法            | 优点      | 缺点          |
| ------------- | ------- | ----------- |
| 全量微调          | 最佳性能    | 高算力需求、灾难性遗忘 |
| PEFT (LoRA 等) | 参数高效、快速 | 可能需要更多调参    |

## 关键超参数

- **学习率：** 通常配合 warm-up 和衰减调度
- **批大小：** 影响梯度稳定性
- **Epoch 数：** 早停策略防止过拟合
- **序列长度：** 截断与填充的权衡

## 本 Wiki 中的论文

1. [[gemma-swedish-finetuning]]：Gemma 2B 瑞典语微调
2. [[gemma-financial-sentiment]]：Gemma-7B 金融情绪分析微调

## 相关概念

- [[lora]]
- [[peft]]
- [[rag]]
