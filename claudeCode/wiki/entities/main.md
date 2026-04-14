---
title: main.tsx — 主应用
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [core, entry-point, source-file]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# main.tsx — 主应用

## 概述

`main.tsx`（4683 行）是 Claude Code 的主应用初始化文件。负责状态初始化、注册工具、构造 ToolUseContext。

## 代码库规模

先看几个数字：

| 模块 | 文件数 |
|------|--------|
| utils/ | 564 |
| components/ | 389 |
| commands/ | 207 |
| tools/ | 184 |
| services/ | 130 |
| hooks/ | 104 |
| ink/ (TUI 框架) | 96 |
| bridge/ (远程/IDE 集成) | 31 |
| skills/ | 20 |
| tasks/ | 12 |

## 关键文件行数

| 文件 | 行数 |
|------|------|
| main.tsx | 4,683 |
| toolExecution.ts | 1,745 |
| query.ts (主循环) | 1,729 |
| AgentTool.tsx | 1,397 |
| QueryEngine.ts | 1,295 |
| runAgent.ts | 973 |
| prompts.ts | 914 |
| Tool.ts (工具基类) | 792 |

## 相关实体

- [[cli]] — CLI 入口
- [[query]] — 主循环状态机
- [[agent-tool]] — Agent 调度总控
