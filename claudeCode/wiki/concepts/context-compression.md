---
title: 上下文压缩：四道机制
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [core, context-window, architecture]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# 上下文压缩：四道机制

## 概述

query.ts 里，每次调用模型之前，消息列表会经过四道处理。这四道不是互斥的，可以叠加执行。优先级是：先做轻量的，再做重量的。

## 四道压缩

| 顺序 | 机制 | 类型 | 说明 |
|------|------|------|------|
| 1 | Snip Compact | 轻量 | 把历史消息中过长的部分裁剪掉 |
| 2 | Micro Compact | 轻量 | 更细粒度的压缩，基于 tool_use_id 做缓存编辑 |
| 3 | Context Collapse | 重量 | 把不活跃的上下文区域折叠成摘要 |
| 4 | Auto Compact | 重量 | 当总 token 数接近阈值时，触发全量压缩 |

如果轻量压缩把 token 数压到阈值以下了，重量压缩就不需要跑。

## Reactive Compact：API 413 的兜底

如果四道压缩都没能把 token 数压下来，API 返回了 413（prompt too long），还有一个 reactive compact 机制。它会在收到 413 之后立刻触发一次紧急压缩，然后重试。

但有防循环设计：`hasAttemptedReactiveCompact` 标记确保每个 turn 只尝试一次。

## 其他上下文优化

- **Skill 按需注入**：匹配到了才注入，启动时不会全部塞进去
- **MCP instructions 按连接状态注入**：没连上的 server 的说明不占空间
- **Memory prefetch**：在模型流式输出的同时，预取可能相关的 memory 内容
- **Skill discovery prefetch**：同上，预取可能相关的 skill
- **Tool result budget**：单个工具结果太大时，持久化到磁盘，只保留摘要在上下文里

## 相关实体

- [[query]] — 主循环状态机

## 相关概念

- [[token-budget]] — Token 预算
- [[prompt-assembly]] — Prompt 体系
