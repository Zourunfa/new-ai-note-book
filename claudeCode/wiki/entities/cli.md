---
title: CLI 入口
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [core, cli, entry-point]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# CLI 入口

## 概述

`cli.tsx` 是 Claude Code 的 CLI 入口点，负责命令分发和快速路径优化。

## 核心设计：Fast-Path 分发

Claude Code 有多个入口：`cli.tsx`、`init.ts`、`mcp.ts`、`sdk/`。同一套 agent 运行时，服务 CLI 终端、MCP 协议、SDK 调用、IDE 插件。这是平台化设计的体现。

`cli.tsx` 有一套 fast-path 分发逻辑：

| 命令 | 行为 |
|------|------|
| `--version` | 零模块加载，直接打印版本号退出 |
| `remote-control` | 走 bridge 模式，不进主 REPL |
| `daemon` | 走长驻进程模式 |
| `ps / logs / attach / kill` | 走后台会话管理 |
| `--worktree --tmux` | 直接 exec 进 tmux，不加载完整 CLI |

只有没命中任何 fast-path 时，才加载 `main.tsx`。所有 import 都是 dynamic import，按需加载。

## 为什么这很重要

当 CLI 工具每天被上百万次调用时，`--version` 的响应速度直接影响用户体验和 CI 流水线性能。把"不需要加载整个运行时"的场景全部用 fast-path 拦截，是产品化思维的体现。

## 相关文件

- [[main]] — 主应用初始化
- [[query]] — 主循环
- [[agent-tool]] — Agent 调度总控
