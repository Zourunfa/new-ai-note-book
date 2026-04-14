---
title: AgentTool.tsx — 调度总控
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [core, agent, source-file]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# AgentTool.tsx — 调度总控

## 概述

`AgentTool.tsx` 有 1397 行，是整个多 Agent 系统的调度中心。

## 职责范围

它要处理的分支非常多：

- 判断是 fork、built-in agent、multi-agent teammate 还是 remote
- 解析输入参数：`description`、`prompt`、`subagent_type`、`model`、`run_in_background`、`isolation`、`cwd`
- 根据权限规则过滤可用的 agent
- 检查 MCP 依赖
- 构造 system prompt 和 prompt messages
- 处理 worktree 隔离
- 注册前台/后台任务
- 调用 `runAgent()`

## 相关文件

- `src/tools/AgentTool/AgentTool.tsx` — 1397 行
- [[run-agent]] — 子 Agent 完整运行时

## 相关概念

- [[multi-agent-system]] — 多 Agent 体系
- [[fork-cache]] — Fork path 的 cache 优化
