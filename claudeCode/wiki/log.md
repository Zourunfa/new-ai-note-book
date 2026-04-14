# Wiki Log

> 所有 wiki 操作的按时间顺序记录。只追加，不修改。
> 格式：`## [YYYY-MM-DD] action | subject`
> 操作：ingest, update, query, lint, create, archive, delete

## [2026-04-14] create | Claude Code 源码架构分析 Wiki 初始化
- Domain: Claude Code 源码架构分析
- Path: /Users/a1804491927/Code/fly_with_ai/claudeCode/wiki
- Structure: SCHEMA.md, index.md, log.md + raw/{articles,papers,transcripts,assets}, entities/, concepts/, comparisons/, queries/, _archive/

## [2026-04-14] ingest | ai-agent-deep-dive-v2.1.pdf
- Source: Xiao Tan AI — Claude Code 源码架构深度解析 V2.1 (2026-04-04)
- Raw file: raw/papers/ai-agent-deep-dive-v2.1.md (25 pages, 25453 chars)
- Analysis: 从 4756 个文件中提炼的 Claude Code 架构解析

## [2026-04-14] create | 7 个 Entity 页面
- entities/cli.md — CLI 入口
- entities/main.md — 主应用
- entities/query.md — 主循环状态机
- entities/tool-execution.md — 工具执行 pipeline
- entities/agent-tool.md — Agent 调度总控
- entities/run-agent.md — 子 Agent 运行时
- entities/tool-base-class.md — 工具基类

## [2026-04-14] create | 11 个 Concept 页面
- concepts/multi-agent-system.md — 多 Agent 体系
- concepts/prompt-assembly.md — Prompt 体系
- concepts/context-compression.md — 上下文压缩
- concepts/three-layer-defense.md — 三层防护网
- concepts/hook-system.md — Hook 系统
- concepts/streaming-tool-execution.md — 流式工具执行
- concepts/token-budget.md — Token 预算
- concepts/memory-system.md — 记忆系统
- concepts/ecosystem.md — Skill/Plugin/MCP 生态
- concepts/design-principles.md — 设计原则
- concepts/command-system.md — 命令系统

## [2026-04-14] create | 1 个 Comparison 页面
- comparisons/core-file-index.md — 核心文件索引
