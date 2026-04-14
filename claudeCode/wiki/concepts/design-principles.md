---
title: Claude Code 设计原则
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [architecture, design-principles]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# Claude Code 设计原则

从源码里提炼出的 7 条设计原则，每一条都有对应的源码实现做支撑。

## 原则 1：不信任模型的自觉性

好行为要写成制度。你希望模型先读代码再改代码，就写进 prompt。你希望模型不要乱加功能，就写进 prompt。你希望模型遇到风险操作停下来，就在 runtime 层加权限检查。

不要指望一个 LLM 每次都"想到"该怎么做。制度化的行为比临场发挥稳定得多。

**对应源码**：`getSimpleDoingTasksSection()`、`getActionsSection()`

## 原则 2：把角色拆开

至少把"做事的人"和"验收的人"分开。哪怕用同一个模型，职责拆开也会有明显改善。因为同一个 Agent 既实现又验证，天然倾向于觉得自己做得没问题。

**对应源码**：Verification Agent、Explore Agent、Plan Agent

## 原则 3：工具调用要有治理

模型说要调工具，中间还要过输入校验、权限检查、风险预判。执行完了还有后处理和失败处理。这层治理决定了系统在异常情况下的表现。

**对应源码**：`toolExecution.ts` 的 14 步 pipeline

## 原则 4：上下文是预算

每个 token 都有成本，每条信息都占空间。能缓存的要缓存，能按需加载的不要一开始就塞进去，能压缩的要压缩。

**对应源码**：`SYSTEM_PROMPT_DYNAMIC_BOUNDARY`、fork cache optimization、四道压缩机制

## 原则 5：安全层要互不绕过

三层防护（classifier、hook、permission）可以互相配合，但任何一层不能绕过另一层。Hook 的 allow 不能绕过 settings 的 deny。这样即使某一层出了问题，整体安全性不会崩塌。

**对应源码**：`resolveHookPermissionDecision()`

## 原则 6：生态的关键是模型感知

你给系统接了十个插件，但模型不知道什么时候该用哪个，那这十个插件就等于不存在。扩展机制的最后一步，是让模型看到自己的能力清单。

**对应源码**：MCP instructions injection、skill discovery、session-specific guidance

## 原则 7：产品化在于处理第二天

第一天跑起来不难。难的是任务中断怎么续、脏状态怎么清、进程泄漏怎么办、session 怎么恢复。这些问题不解决，产品就只能是 Demo。

**对应源码**：`runAgent.ts` 的 cleanup chain、transcript recording、task lifecycle
