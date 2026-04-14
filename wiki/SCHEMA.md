	# Wiki Schema

## Domain
大模型微调技术（LLM Fine-tuning）— 涵盖预训练大语言模型的微调方法、算法、框架和最佳实践。

## Conventions
- 文件名：小写、中划线、无空格（如 `lora-fine-tuning.md`）
- 每个 Wiki 页面以 YAML frontmatter 开头（见下方）
- 使用 `[[wikilinks]]` 链接其他页面（每个页面至少 2 个出站链接）
- 更新页面时必须更新 `updated` 日期
- 每个新页面必须添加到 `index.md` 的正确 section
- 每个操作必须追加到 `log.md`

## Frontmatter
```yaml
---
title: 页面标题
created: YYYY-MM-DD
updated: YYYY-MM-DD
type: entity | concept | comparison | query | summary
tags: [标签列表]
sources: [raw/papers/paper-name.md]
---
```

## Tag Taxonomy
定义以下顶层标签（使用前必须先在此处定义）：

**方法论 (Methods)**
- fine-tuning: 全参数微调
- lora: LoRA 及其变体（QLoRA、DoRA 等）
- adapter: Adapter 系列的论文和方法
- rlhf: 人类反馈强化学习（RLHF）、DPO、PPO
- prefix-tuning: 前缀调优、prompt tuning
- prompt-engineering: prompt 工程

**技术维度 (Technical)**
- architecture: 模型架构相关
- training: 训练策略、技巧
- optimization: 优化器、学习率等
- regularization: 正则化、防止过拟合
- dataset: 数据集处理、构造
- evaluation: 评测基准、方法

**模型类型 (Model Types)**
- llm: 大语言模型（通用）
- vision-language: 视觉-语言模型
- multimodal: 多模态模型
- base-model: 基础模型

**应用场景 (Applications)**
- alignment: 对齐（安全性、有用性）
- domain-adaptation: 领域适配
- task-adaptation: 任务适配
- instruction-following: 指令遵循

**Meta**
- comparison: 对比分析
- timeline: 时间线
- survey: 综述
- framework: 框架、工具

## Page Thresholds
- **创建页面**：某个实体/概念在 2+ 篇论文中出现，或在 1 篇核心论文中占据重要位置
- **追加现有页面**：新来源提及已覆盖的内容
- **不创建页面**：仅一次提及、旁注、脚注级别的内容
- **拆分页面**：超过 200 行时拆分为子主题
- **归档页面**：内容完全被新知识取代时移至 `_archive/`

## Entity Pages
每个 notable 实体一页，包含：
- 概述 / 是什么
- 关键事实和日期
- 与其他实体的关系（[[wikilinks]]）
- 来源引用

## Concept Pages
每个概念/主题一页，包含：
- 定义 / 解释
- 当前认识状态
- 开放问题或争议
- 相关概念（[[wikilinks]]）

## Comparison Pages
对比分析页面，包含：
- 对比对象和对比原因
- 对比维度（推荐表格格式）
- 结论或综合
- 来源

## Update Policy
新信息与现有内容冲突时：
1. 检查日期 — 新来源通常取代旧来源
2. 确实矛盾时，同时记录两种观点并标注日期和来源
3. 在 frontmatter 中标记：`contradictions: [page-name]`
4. 在 lint 报告中标记供用户审阅
