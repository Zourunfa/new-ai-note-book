---
title: 多 Agent 体系
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [agent, architecture]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# 多 Agent 体系

## 为什么需要多个 Agent

Claude Code 至少有 6 个内建 Agent：

| Agent | 职责 | 特点 |
|-------|------|------|
| General Purpose Agent | 通用任务执行 | 主 agent |
| Explore Agent | 纯只读的代码探索 | 强制只读，Haiku 模型 |
| Plan Agent | 纯规划，不执行 | 只生成计划 |
| Verification Agent | 对抗性验证 | 找问题，不修补 | 
| Claude Code Guide Agent | 使用指导 | 用户教育 |
| Statusline Setup Agent | 状态栏配置 | 配置工作 |

这个设计选择的出发点：让一个 Agent 同时研究、规划、实现、验证，每件事都做不扎实。把职责拆开，每个角色专注一件事。

## Explore Agent

Explore Agent 的 prompt 非常严格。它被明确禁止：
- 创建新文件（任何形式）
- 修改已有文件
- 删除文件
- 用重定向写文件
- 运行任何改变系统状态的命令

它能用的工具只有 Glob、Grep、FileRead，Bash 也只允许 `ls`、`git status`、`git log` 这些读操作。

为什么要这么极端？因为探索阶段如果不小心改了东西，后面实现阶段就会出问题。把权限彻底隔离，是一种朴素但有效的安全设计。

它还有一个性能优化：外部用户默认用 Haiku 模型（更快更便宜），内部用户继承主模型。探索不需要最强的推理能力，速度更重要。

## Verification Agent

Verification Agent 的 prompt 写了 130 行，可能是整个源码里最精心设计的一段文本。它的核心方向就一件事："想办法搞坏它"（try to break it）。

prompt 开头就点出两种常见的验证失败模式：
1. **Verification avoidance**：只看代码，不跑检查，写个 PASS 就走了
2. **被前 80% 迷惑**：UI 看着不错，测试也过了，就忽略剩下 20% 的问题

然后它强制要求一系列验证动作。根据变更类型有不同策略：
- 前端改动 → 启动 dev server 然后用浏览器自动化去点
- 后端改动 → curl 实测
- CLI 改动 → 看 stdout/stderr/exit code
- 数据库迁移 → 测 up/down 还要测已有数据

**实现者和验证者分离**：这种设计在传统软件工程里是常识。Claude Code 把它做成了一个独立角色，有自己的 system prompt、工具集和评判标准。

## Fork path 的 Cache 优化

fork 和 normal path 的区分是一个很精妙的设计。当你 fork 一个子任务时，它会继承主线程的 system prompt、完整对话上下文、工具集，尽量保持字节级一致。为什么？为了让 API 请求的前缀一样，从而复用主线程的 prompt cache。

源码注释里写得很直白：fork 不应该换模型，因为换模型会改变 system prompt 里的模型描述字段，破坏 cache 前缀匹配。

## 任务系统

`tasks/` 目录下有 5 种任务类型：

- **DreamTask**：自主后台任务
- **LocalAgentTask**：本地 agent 任务（前台/后台/异步）
- **RemoteAgentTask**：远程 agent 任务
- **InProcessTeammateTask**：进程内 teammate
- **LocalShellTask**：shell 任务

后台 agent 有独立的 abort controller，可以在后台持续运行，完成后通过 notification 回到主线程。前台 agent 可以在执行过程中被转成后台。

## 相关实体

- [[agent-tool]] — 调度总控
- [[run-agent]] — 子 Agent 运行时
- [[explore-agent]] — 探索 Agent（概念层面）
- [[verification-agent]] — 验证 Agent（概念层面）

## 相关概念

- [[role-separation]] — 原则2：把角色拆开
- [[fork-cache]] — Fork 缓存优化
