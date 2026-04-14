---
title: LoRA (低秩自适应)
created: 2026-04-13
updated: 2026-04-13
type: concept
tags: [lora, fine-tuning, optimization]
sources: [raw/articles/gemma-swedish-finetuning-2025.md]
---

# LoRA (低秩自适应)

通过使用低秩矩阵修改少量预训练权重来实现参数高效微调的技术。

## 核心思想

LoRA 不是更新所有权重，而是添加可训练的低秩矩阵：

```
W + ΔW = W + BA，其中 B∈ℝ^(d×r), A∈ℝ^(r×d), r << d
```

## 优点

- **参数高效：** 只需训练少量权重
- **显存高效：** 降低 GPU 显存需求
- **训练快速：** 计算成本更低
- **可与全量微调结合使用**

## 论文应用

1. **Gemma 瑞典语微调** [[gemma-swedish-finetuning]]：在 Gemma 2B 上使用 rank=8
2. **Gemma 金融情绪分析** [[gemma-financial-sentiment]]：使用 PEFT/SFTTrainer 方法

## 相关概念

- [[fine-tuning]]
- [[peft]]
- [[gemma-2]]
