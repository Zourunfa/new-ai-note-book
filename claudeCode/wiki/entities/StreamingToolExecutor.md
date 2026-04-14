---
title: StreamingToolExecutor — 流式工具执行
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [tool, source-file, streaming]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# StreamingToolExecutor — 流式工具执行

## 概述

StreamingToolExecutor 是 Claude Code 对工具执行流程的一个性能优化。它允许**模型还在输出的时候**，已经完成的 tool_use block 就开始执行了。

## 传统做法 vs Streaming 模式

**传统做法**：
1. 等模型完整输出
2. 收齐所有 tool_use block
3. 一起执行工具

**Streaming 模式**：
- 模型还在生成第二个 tool_use 的时候，第一个工具就已经跑完了

## 对用户体验的影响

一次 turn 里如果有 5 个工具调用：

| 模式 | 等待时间 |
|------|----------|
| 传统 | 等模型输出完（可能 5-30 秒）+ 串行/并行执行工具 |
| Streaming | 第一个工具在模型还在生成第二个 tool_use 时已完成 |

## 关联页面

- [[toolExecution.ts]] — 工具执行流水线
- [[query.ts]] — 主循环中的流式处理
