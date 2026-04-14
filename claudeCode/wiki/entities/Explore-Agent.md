---
title: Explore Agent — 只读探索专家
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [agent, source-file, read-only]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# Explore Agent — 只读探索专家

## 概述

Explore Agent 是一个被裁剪到极致的只读专家。它的 prompt 非常严格，目标是**在探索阶段完全避免对系统做任何修改**。

## 严格的权限边界

Explore Agent 被明确禁止：
- ❌ 创建新文件（任何形式）
- ❌ 修改已有文件
- ❌ 删除文件
- ❌ 用重定向写文件
- ❌ 运行任何改变系统状态的命令

## 可用工具

它能用的工具只有：
- `Glob` — 文件搜索
- `Grep` — 内容搜索
- `FileRead` — 文件读取
- `Bash` — 仅限 `ls`、`git status`、`git log` 等读操作

## 设计哲学

> "探索阶段如果不小心改了东西，后面实现阶段就会出问题。把权限彻底隔离，是一种朴素但有效的安全设计。"

## 性能优化

- **外部用户**：默认使用 Haiku 模型（更快更便宜）
- **内部用户**：继承主模型

探索不需要最强的推理能力，速度更重要。

## 关联页面

- [[Verification Agent]] — 对抗性验证者
- [[AgentTool.tsx]] — 调度总控
- [[多Agent体系]] — 整体架构
