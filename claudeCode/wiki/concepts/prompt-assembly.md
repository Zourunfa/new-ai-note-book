---
title: Prompt 体系
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [core, prompt, architecture]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# Prompt 体系

## 概述

Claude Code 的 prompt 不是一个大字符串，而是一台精密的拼装机器。`prompts.ts` 里的 `getSystemPrompt()` 返回的是一个字符串数组，每个元素对应一个 section。

## 两大块：静态 + 动态

### 静态部分（可缓存）

这些 section 组成 system prompt 的前缀，可以被 API 层缓存：

- 身份定位（`getSimpleIntroSection`）
- 系统运行规范（`getSimpleSystemSection`）
- 做任务的行为规范（`getSimpleDoingTasksSection`）
- 风险动作规范（`getActionsSection`）
- 工具使用语法（`getUsingYourToolsSection`）
- 语气风格（`getSimpleToneAndStyleSection`）
- 输出效率（`getOutputEfficiencySection`）

### 动态部分（按会话状态注入）

中间用 `SYSTEM_PROMPT_DYNAMIC_BOUNDARY` 标记隔开：

- Session guidance（当前启用了哪些工具，影响行为指引）
- Memory（CLAUDE.md 内容）
- 环境信息（OS、shell、cwd、模型名称）
- 语言偏好、输出风格
- MCP server instructions
- Function result clearing 说明
- Token budget 说明

## Prompt Cache 经济学

`SYSTEM_PROMPT_DYNAMIC_BOUNDARY` 这个标记的存在，说明 Anthropic 在管理 system prompt 的时候已经在考虑成本。

原理：API 层可以对 system prompt 做前缀缓存。如果两次请求的 system prompt 前缀完全一样（字节级一致），第二次就可以跳过对前缀部分的处理。所以把不变的内容放前面，会变的放后面，缓存命中率就上去了。

源码注释里写得很直白：不要随意修改 boundary 之前的内容，否则会破坏缓存。

## Prompt Section Registry

动态部分的 section 不是每次都重新计算的。`systemPromptSections.ts` 里有一个 section registry，用 `systemPromptSection()` 创建的 section 会被缓存，直到 `/clear` 或 `/compact`。只有用 `DANGEROUS_uncachedSystemPromptSection()` 创建的才会每次重算。MCP instructions 就是用的 DANGEROUS 版本，因为 MCP server 可能在两个 turn 之间连接或断开。

## 行为规范

`getSimpleDoingTasksSection()` 可能是整个 prompt 里最有价值的部分。核心规则：

- 不要加用户没要求的功能
- 不要过度抽象，三行重复代码好过一个不成熟的抽象
- 不要给你没改的代码加注释和文档字符串
- 不要做不必要的错误处理和兜底逻辑
- 不要设计面向未来的抽象
- 先读代码再改代码
- 不要轻易建新文件
- 不要给时间估计
- 方法失败了先诊断，不要盲目重试
- 结果要如实汇报，没跑过的不要说跑过了

## 相关文件

- `src/constants/prompts.ts` — 914 行
- `src/constants/systemPromptSections.ts` — Section 缓存机制

## 相关概念

- [[context-compression]] — 四道压缩机制
- [[token-budget]] — Token 预算
