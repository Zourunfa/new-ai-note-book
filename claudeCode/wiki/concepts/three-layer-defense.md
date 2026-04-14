---
title: 安全层：三层防护网
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [security, architecture]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# 安全层：三层防护网

## 概述

把权限系统、Hook 系统和工具执行 pipeline 放在一起看，Claude Code 有三层防护，且互不绕过。

## 三层防护

### 第一层：Speculative Classifier（提前预判）

BashTool 的风险分类器，在 Hook 执行的同时并行运行。它在正式权限检查之前就预判命令的风险，结果只是辅助信息，不能绕过 Hook。

### 第二层：Hook Policy Layer（策略层）

`PreToolUse` hooks 可以做权限决策、修改输入、阻断流程。能返回：
- `permissionBehavior`（allow / ask / deny）
- `updatedInput`（修改工具输入）
- `blockingError`（直接阻断）
- `preventContinuation`（阻止后续流程）
- `additionalContexts`（补充上下文信息）

### 第三层：Permission Decision（权限决策）

综合规则配置和用户交互的最终决策。`resolveHookPermissionDecision()` 定义了一个关键规则：**Hook 说 allow，不一定绕过 settings 里的 deny/ask 规则**。

具体逻辑：
- Hook allow + 工具要求用户交互 + Hook 没提供 updatedInput → 仍然走 `canUseTool`
- Hook allow + settings 里有 deny 规则 → deny 规则生效
- Hook allow + settings 里有 ask 规则 → 仍要弹窗
- Hook deny → 直接生效
- Hook ask → 作为 forceDecision 传给权限弹窗

## 强大但受控

这个设计非常成熟。Hook 有足够的表达力来做运行时策略调整，但它不能绕开核心安全模型。这意味着即使某个 Hook 写了 bug 或者被恶意利用，它也不能让一个被 settings deny 掉的操作悄悄通过。

## 权限系统组成

`utils/permissions/` 下有 27 个文件：
- `PermissionMode`：default、plan、auto 等模式
- `PermissionRule`：规则定义（allow/deny/ask）
- `PermissionResult`：决策结果
- `bashClassifier`：Bash 命令风险分类
- `yoloClassifier`：auto 模式下的分类器
- `dangerousPatterns`：危险命令模式匹配
- `shellRuleMatching`：Shell 命令的规则匹配
- `pathValidation`：文件路径校验

## Hook 系统

支持三个时点：
- **PreToolUse**：工具执行前
- **PostToolUse**：工具执行成功后
- **PostToolUseFailure**：工具执行失败后

## 相关实体

- [[tool-execution]] — 工具执行 pipeline

## 相关概念

- [[principles]] — 设计原则 5：安全层要互不绕过
