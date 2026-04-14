---
title: Tool.ts — 工具基类
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [core, tool-calling, source-file]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# Tool.ts — 工具基类

## 概述

`Tool.ts`（792 行）定义了一个工具接口。这不是一个简单的"函数名 + 输入 + 输出"的结构。一个完整的 Tool 有这些关键方法：

| 方法 | 用途 |
|------|------|
| `call()` | 执行工具 |
| `inputSchema` | Zod schema，做输入校验 |
| `validateInput()` | 更精细的输入校验 |
| `checkPermissions()` | 工具级别的权限检查 |
| `preparePermissionMatcher()` | 为 Hook 模式匹配做预处理 |
| `isReadOnly()` | 是否只读 |
| `isDestructive()` | 是否有破坏性 |
| `isConcurrencySafe()` | 是否可以并发执行 |
| `prompt()` | 动态生成这个工具的 prompt 描述 |
| `backfillObservableInput()` | 在 SDK stream 和 transcript 里补充可观测字段 |
| `toAutoClassifierInput()` | 给安全分类器的紧凑表示 |

还有 6 个以上的 render 方法，分别处理工具调用的展示、进度、结果、错误、拒绝、分组等 UI 场景。

## buildTool() 工厂函数

提供 fail-closed 的默认值：
- `isConcurrencySafe` 默认 false（假设不安全）
- `isReadOnly` 默认 false（假设会写）
- `checkPermissions` 默认 allow（交给通用权限系统处理）

## fail-closed 默认值

这个选择很有意思。新写一个工具的时候，如果忘了声明并发安全性，系统会默认它不安全，串行执行。忘了声明只读，系统会默认它会写，走更严格的权限检查。这种"忘了就严格"的设计，避免了一个很常见的问题：某个工具忘了配置，结果在没有权限检查的情况下执行了危险操作。

## 42 个工具分类

| 类别 | 工具 |
|------|------|
| 文件操作 | FileRead、FileEdit、FileWrite、GlobTool、GrepTool、NotebookEdit |
| Shell 执行 | BashTool、PowerShellTool |
| Agent 调度 | AgentTool、TaskCreate/Get/List/Stop/Update/Output |
| MCP 集成 | MCPTool、ListMcpResources、ReadMcpResource、McpAuth |
| Web 能力 | WebSearch、WebFetch |
| 用户交互 | AskUserQuestion、SendMessage |
| 模式切换 | EnterPlanMode、ExitPlanMode、EnterWorktree、ExitWorktree |
| 其他 | SkillTool、SleepTool、TodoWrite、Config、ToolSearch、Brief、ScheduleCron、RemoteTrigger |

## 相关实体

- [[tool-execution]] — 工具执行 pipeline

## 相关概念

- [[three-layer-defense]] — 三层防护网
