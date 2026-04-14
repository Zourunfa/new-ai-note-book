---
title: 命令系统
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [architecture, cli]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# 命令系统

## 概述

`src/commands/` 下有 101 个命令，涵盖 /mcp、/memory、/permissions、/hooks、/plugin、/skills、/tasks、/plan、/review、/agents，到 /compact、/doctor、/bridge、/teleport 等。

## 不仅是快捷操作

命令系统统一加载 plugin commands、skill commands、bundled skills、动态 skills。所以命令系统本身就是用户跟系统运行时交互的控制面，也是生态的入口。

## 相关实体

- [[cli]] — CLI 入口
- [[main]] — 主应用
