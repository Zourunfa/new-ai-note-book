# Wiki Log

> 按时序记录所有 Wiki 操作。Append-only。
> 格式：`## [YYYY-MM-DD] action | subject`
> Actions: ingest, update, query, lint, create, archive, delete
> 当此文件超过 500 条时轮转：重命名为 `log-YYYY.md`，重新开始。

## [2026-04-13] create | Wiki 初始化
- Domain: 大模型微调技术（LLM Fine-tuning）
- Structure: 创建了 SCHEMA.md、index.md、log.md
- 目录结构: raw/{articles,papers,transcripts,assets}, entities/, concepts/, comparisons/, queries/

## [2026-04-13] ingest | Gemma Swedish Fine-tuning (2510.04139v1)
- Raw source saved: raw/articles/gemma-swedish-finetuning-2025.md
- Created entities: [[gemma-2]]
- Created concepts: [[fine-tuning]], [[lora]], [[rag]]
- Created comparisons: [[gemma-finetuning-comparison]]
- Key finding: LoRA + RAG 混合方法微调 Gemma 2B 用于瑞典语

## [2026-04-13] ingest | Gemma Financial Sentiment (2406.13626v1)
- Raw source saved: raw/articles/gemma-financial-sentiment-2024.md
- Created concepts: [[peft]]
- Key finding: Gemma-7B 微调后金融情绪分析 F1=0.876，超越 DistilBERT 和 Llama

## [2026-04-13] update | index.md
- Total pages: 8
- Sections: 1 entity, 4 concepts, 1 comparison
