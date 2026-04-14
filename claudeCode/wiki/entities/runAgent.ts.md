---
title: runAgent.ts — 子Agent 完整运行时
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [agent, source-file, lifecycle]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# runAgent.ts — 子Agent 完整运行时

## 概述

`runAgent.ts`（973 行）负责子 Agent 的完整生命周期。它是 `AgentTool.tsx` 调用时的实际执行器。

## 完整执行流程

1. **初始化 agent 专属 MCP servers** — 可以从 frontmatter 定义，让 agent 连接自己专属的外部工具
2. **克隆 file state cache** — 保证子 agent 不污染主状态
3. **获取 user/system context** — 注入执行上下文
4. **对只读 agent 做内容瘦身** — Explore Agent 权限裁剪
5. **构造 agent 专属的权限模式** — 权限按角色动态调整
6. **组装工具池** — 根据 agent 类型选择可用工具
7. **注册 frontmatter hooks** — 注入式扩展
8. **预加载 skills** — 启动时注入相关 skills
9. **执行 SubagentStart hooks** — 生命周期回调
10. **调用 `query()` 进入主循环** — 实际执行
11. **记录 transcript** — 完整对话留存
12. **清理** — MCP 连接、hooks、perfetto tracing、todos、shell tasks 等

## 生命周期管理细节

`runAgent.ts` 里有大量"不起眼但说明问题的"函数调用：

```typescript
recordSidechainTranscript()   // 记录子agent对话
writeAgentMetadata()          // 写元数据
registerPerfettoAgent()       // 性能追踪
cleanupAgentTracking()        // 清理跟踪状态
killShellTasksForAgent()      // 清理shell进程
cleanupAgentTracking()        // 清理跟踪状态
```

这些细节体现了**产品化思维**：第一天跑起来不难，第二天问题才显现。任务中断怎么续？脏状态怎么清？子 Agent 的 shell 进程没杀掉怎么办？MCP 连接泄漏了怎么办？

Claude Code 对这些都有明确的处理。

## Agent 自带 MCP Servers

Agent 可以自带 MCP servers。通过 frontmatter 配置，一个 agent 可以连接自己专属的外部工具。这让**插件 agent** 有了非常强的扩展能力。

## 关联页面

- [[AgentTool.tsx]] — 调度总控
- [[query.ts]] — 主循环
- [[多Agent体系]] — 整体架构
- [[记忆系统]] — session memory 和 agent 记忆
- [[MCP生态集成]] — MCP 工具桥
