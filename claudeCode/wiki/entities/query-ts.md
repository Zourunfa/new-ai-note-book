---
title: query.ts — 主循环状态机
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [core, source-file, state-machine]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# query.ts — 主循环状态机

## 概述

`query.ts`（1729 行）是 Claude Code 的心脏，实现了整个 Agent 的主循环。它是一个 `async generator`，内部是 `while(true)` 循环，通过 `state` 对象在迭代之间传递状态。

## 核心架构

### 为什么用状态机取代递归

早期版本的 query 是递归调用自身。但递归在长会话里会爆栈。现在改成了 `while(true) + state` 对象的设计，每次 `continue` 就是一个 state transition。

代码里有 **9 个不同的 continue 点**，每个对应一种"为什么要再跑一轮"的原因：
- `next_turn` — 有待执行的工具调用
- `reactive_compact_retry` — reactive compact 重试
- `max_output_tokens_recovery` — 输出 token 超限恢复
- `stop_hook_block` — stop hook 阻断
- `token_budget_continue` — token 预算继续
- 等等

### 每次循环迭代的 10 个步骤

1. **上下文预处理**：snip compact → micro compact → context collapse → auto compact。四道压缩机制依次执行。
2. **Token 预算检查**：如果 auto compact 关闭，检查是否快撞到硬限制。
3. **调用模型 API**：把消息、system prompt、工具定义发给模型。
4. **流式处理响应**：边收边处理。遇到 `tool_use` block 立刻开始执行工具（streaming tool execution）。
5. **错误恢复**：prompt 太长？试 context collapse drain，再试 reactive compact。输出 token 超限？注入恢复消息。模型降级？切 fallback model。
6. **Stop hooks**：模型停止输出后，运行 stop hooks，决定要不要让模型继续。
7. **Token budget**：检查是否该继续。
8. **工具执行**：通过 `runTools()` 或 `StreamingToolExecutor` 批量执行所有工具调用。
9. **附件注入**：工具执行完后，注入 memory attachments、skill discovery、queued commands。
10. **下一轮**：把结果组装成新的消息列表，回到循环开头。

## 关键设计

### 四道压缩机制

每次调用模型之前，消息列表会经过四道处理：

| 压缩层 | 作用 |
|--------|------|
| Snip Compact | 把历史消息中过长的部分裁剪掉 |
| Micro Compact | 更细粒度的压缩，基于 `tool_use_id` 做缓存编辑 |
| Context Collapse | 把不活跃的上下文区域折叠成摘要 |
| Auto Compact | 当总 token 数接近阈值时，触发全量压缩 |

优先级：先做轻量的（snip、micro compact），再做重量级的（context collapse、auto compact）。如果轻量压缩把 token 数压到阈值以下，重量压缩就不需要跑。

### Reactive Compact（API 413 的兜底）

如果四道压缩都没能把 token 数压下去，API 返回 413（prompt too long），会立刻触发 reactive compact 紧急压缩然后重试。

防循环设计：`hasAttemptedReactiveCompact` 标记确保每个 turn 只尝试一次。

## 关联页面

- [[AgentTool.tsx]] — 多 Agent 调度总控
- [[toolExecution.ts]] — 工具执行流水线
- [[Prompt组装]] — system prompt 的精密拼装
- [[上下文压缩经济学]] — 四道压缩机制的详细原理
- [[流式工具执行]] — streaming tool execution 优化
