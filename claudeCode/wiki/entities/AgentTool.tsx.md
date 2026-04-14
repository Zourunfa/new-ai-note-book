---
title: AgentTool.tsx — 多Agent 调度总控
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [agent, source-file, multi-agent]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# AgentTool.tsx — 多Agent 调度总控

## 概述

`AgentTool.tsx`（1397 行）是整个多 Agent 系统的调度中心。它处理的分支非常多，是 Claude Code 复杂度的集大成者之一。

## 核心职责

### 1. 判断 Agent 类型

```typescript
// 四种 Agent 类型
type AgentType = 'fork' | 'built-in' | 'multi-agent teammate' | 'remote'
```

### 2. 解析输入参数

- `description` — 任务描述
- `prompt` — 给 Agent 的指令
- `subagent_type` — Agent 类型
- `model` — 指定模型
- `run_in_background` — 是否后台运行
- `isolation` — 隔离模式
- `cwd` — 工作目录

### 3. 过滤与检查

- 根据权限规则过滤可用的 agent
- 检查 MCP 依赖
- 验证环境兼容性

### 4. 构造运行时

- 构造 system prompt 和 prompt messages
- 处理 worktree 隔离
- 注册前台/后台任务
- 调用 `runAgent()`

## 关联 Agent 类型

Claude Code 内置 6 个 Agent：

| Agent | 职责 | 特点 |
|-------|------|------|
| General Purpose Agent | 通用任务执行 | 默认 |
| Explore Agent | 纯只读代码探索 | 权限极度受限 |
| Plan Agent | 纯规划，不执行 | 只输出计划 |
| Verification Agent | 对抗性验证 | "想办法搞坏它" |
| Claude Code Guide Agent | 使用指导 | 内置 help |
| Statusline Setup Agent | 状态栏配置 | UI 相关 |

## fork path 的 cache 优化

fork 和 normal path 的区分是一个很精妙的设计。当你 fork 一个子任务时，它会继承：
- 主线程的 system prompt
- 完整对话上下文
- 工具集

尽量保持**字节级一致**，目的是让 API 请求的前缀一样，复用主线程的 prompt cache。

> 源码注释里写得很直白：fork 不应该换模型，因为换模型会改变 system prompt 里的模型描述字段，破坏 cache 前缀匹配。

## 关联页面

- [[query.ts]] — 主循环
- [[runAgent.ts]] — 子 Agent 的完整运行时
- [[Explore Agent]] — 只读专家
- [[Verification Agent]] — 对抗性验证者
- [[多Agent体系]] — 整体架构
