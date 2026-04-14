---
title: Streaming Tool Execution
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [core, architecture]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# Streaming Tool Execution

## 概述

传统做法是等模型完整输出，收齐所有 tool_use block，再一起执行。Claude Code 做了一个优化：`StreamingToolExecutor`。模型还在输出的时候，已经完成的 tool_use block 就开始执行了。

## 性能影响

一次 turn 里如果有 5 个工具调用，传统做法要等模型输出完（可能 5-30 秒），然后串行或并行执行工具。streaming 模式下，第一个工具在模型还在生成第二个 tool_use 的时候就已经跑完了。

## 相关实体

- [[tool-execution]] — 工具执行 pipeline
- [[query]] — 主循环状态机

## 相关概念

- [[context-compression]] — 上下文压缩
