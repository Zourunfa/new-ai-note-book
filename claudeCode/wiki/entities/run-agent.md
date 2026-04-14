---
title: runAgent.ts — 子 Agent 运行时
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [core, agent, source-file]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# runAgent.ts — 子 Agent 运行时

## 概述

`runAgent.ts` 有 973 行，负责子 Agent 的完整生命周期。

## 职责

- 初始化 agent 专属的 MCP servers（可以从 frontmatter 定义）
- 克隆 file state cache
- 获取 user/system context
- 对只读 agent 做内容瘦身
- 构造 agent 专属的权限模式
- 组装工具池
- 注册 frontmatter hooks
- 预加载 skills
- 执行 SubagentStart hooks
- 调用 `query()` 进入主循环
- 记录 transcript
- 清理 MCP 连接、hooks、perfetto tracing、todos、shell tasks 等

## 生命周期管理

`runAgent.ts` 里有很多不起眼但说明问题的函数调用：
- `recordSidechainTranscript()`：记录子 agent 对话
- `writeAgentMetadata()`：写元数据
- `registerPerfettoAgent()`：性能追踪
- `cleanupAgentTracking()`：清理跟踪状态
- `killShellTasksForAgent()`：清理 shell 进程

大部分 Agent 系统在第一天跑得挺好。问题出在第二天。任务中断了怎么续？脏状态怎么清？子 Agent 的 shell 进程没杀掉怎么办？MCP 连接泄漏了怎么办？

Claude Code 对这些都有明确的处理。

## 相关实体

- [[agent-tool]] — 调度总控
- [[multi-agent-system]] — 多 Agent 体系

## 相关概念

- [[design-principles]] — 原则 7：产品化在于处理第二天
