---
title: Token Budget
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [core, context-window]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# Token Budget

## 概述

`query/tokenBudget.ts` 实现了 token 预算系统。当用户指定一个 token 目标（比如"+500k"），系统会追踪每个 turn 的输出 token，在接近目标时注入 nudge message 让模型继续工作。

这对长任务很有用。以前模型可能自己觉得"差不多了"就停了，现在有了明确的预算概念。

## 相关实体

- [[query]] — 主循环状态机
- [[context-compression]] — 上下文压缩
