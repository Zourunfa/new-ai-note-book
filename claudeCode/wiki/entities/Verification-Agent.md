---
title: Verification Agent — 对抗性验证者
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [agent, source-file, verification]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# Verification Agent — 对抗性验证者

## 概述

Verification Agent 的 prompt 写了 **130 行**，可能是整个源码里最精心设计的一段文本。它的核心方向就一件事：**"想办法搞坏它"**（try to break it）。

## 两种常见的验证失败模式

### 1. Verification avoidance
只看代码，不跑检查，写个 PASS 就走了。

### 2. 被前 80% 迷惑
UI 看着不错，测试也过了，就忽略剩下 20% 的问题。

## 强制验证策略

根据变更类型有不同的验证策略：

| 变更类型 | 验证方式 |
|----------|----------|
| 前端改动 | 启动 dev server → 浏览器自动化去点 |
| 后端改动 | curl 实测 |
| CLI 改动 | 看 stdout/stderr/exit code |
| 数据库迁移 | 测 up/down + 已有数据 |

## "识别你自己的合理化倾向"

Verification Agent 列出了验证者常见的逃避借口，要求验证者自我审视：

| 借口 | 应对 |
|------|------|
| "代码看起来是对的" | →看是不是验证。**跑一下**。 |
| "实现者的测试已经通过了" | →实现者也是LLM。**独立验证**。 |
| "大概没问题" | →大概不是验证。**跑一下**。 |
| "这个太费时间了" | →不是你说了算的。 |

每个检查项必须包含**实际执行的命令和观察到的输出**，最后给出：
```
VERDICT: PASS | FAIL | PARTIAL
```

## 实现者和验证者分离

> "写代码的人不应该是验收代码的人"——这在传统软件工程里是常识。但在 AI Agent 系统里，大部分产品还没做到这一步。

Claude Code 把验证做成了一个**独立角色**，有：
- 自己的 system prompt
- 自己的工具集（不能 edit/write）
- 自己的评判标准

## 关联页面

- [[Explore Agent]] — 只读探索专家
- [[多Agent体系]] — 整体架构
- [[设计原则]] — 原则2：把角色拆开
