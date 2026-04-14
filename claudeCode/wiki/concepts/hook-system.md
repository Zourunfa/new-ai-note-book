---
title: Hook 系统
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [security, architecture]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# Hook 系统

## 概述

Hook 系统是整个安全层里最有表达力的部分。支持三个时点：

- **PreToolUse**：工具执行前
- **PostToolUse**：工具执行成功后
- **PostToolUseFailure**：工具执行失败后

## Pre-hook 能做的事

远不止"记日志"：
- 返回 `permissionBehavior`（allow / ask / deny）
- 返回 `updatedInput`（修改工具输入）
- 返回 `blockingError`（直接阻断）
- 返回 `preventContinuation`（阻止后续流程）
- 返回 `additionalContexts`（补充上下文信息）

Post-hook 也能修改 MCP 工具的输出、追加消息、注入上下文。

## resolveHookPermissionDecision

`toolHooks.ts` 里的 `resolveHookPermissionDecision()` 函数定义了一个关键规则：Hook 说 allow，不一定绕过 settings 里的 deny/ask 规则。

## 强大但受控

这个设计非常成熟。Hook 有足够的表达力来做运行时策略调整，但它不能绕开核心安全模型。这意味着即使某个 Hook 写了 bug 或者被恶意利用，它也不能让一个被 settings deny 掉的操作悄悄通过。

## 相关实体

- [[tool-execution]] — 工具执行 pipeline
- [[three-layer-defense]] — 三层防护网

## 相关文件

- `src/services/tools/toolHooks.ts` — 650 行
