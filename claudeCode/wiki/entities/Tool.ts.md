---
title: Tool.ts — 工具基类
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [tool, source-file, interface]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# Tool.ts — 工具基类

## 概述

`Tool.ts`（792 行）定义了 Claude Code 的工具接口。这不是简单的"函数名+输入+输出"结构，而是一个复杂的能力抽象。

## 完整的 Tool 方法体系

一个完整的 Tool 有以下关键方法：

| 方法 | 作用 |
|------|------|
| `call()` | 执行工具 |
| `inputSchema` | Zod schema，输入校验 |
| `validateInput()` | 更精细的输入校验 |
| `checkPermissions()` | 工具级别的权限检查 |
| `preparePermissionMatcher()` | 为 Hook 模式匹配做预处理 |
| `isReadOnly()` | 是否只读 |
| `isDestructive()` | 是否有破坏性 |
| `isConcurrencySafe()` | 是否可以并发执行 |
| `prompt()` | 动态生成工具的 prompt 描述 |
| `backfillObservableInput()` | SDK stream 和 transcript 里补充可观测字段 |
| `toAutoClassifierInput()` | 给安全分类器的紧凑表示 |

还有 **6+ 个 render 方法**，分别处理：
- 展示、进度、结果、错误、拒绝、分组等 UI 场景

## buildTool() 工厂函数

`buildTool()` 提供 **fail-closed 的默认值**：

- `isConcurrencySafe` 默认 `false`（假设不安全，串行执行）
- `isReadOnly` 默认 `false`（假设会写，走更严格权限检查）
- `checkPermissions` 默认 `allow`（交给通用权限系统处理）

### fail-closed 设计哲学

> "忘了声明并发安全性，系统会默认它不安全；忘了声明只读，系统会默认它会写。"

这种"忘了就严格"的设计，避免了一个很常见的问题：某个工具忘了配置，结果在没有权限检查的情况下执行了危险操作。

## 42 个工具的分类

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

## 关联页面

- [[toolExecution.ts]] — 工具执行流水线
- [[工具治理流水线]] — 14 步执行 pipeline
- [[安全层]] — 权限与 Hook 系统
- [[StreamingToolExecutor]] — 流式执行器
