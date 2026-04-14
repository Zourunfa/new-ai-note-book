---
title: 工具执行 Pipeline
created: 2026-04-14
updated: 2026-04-14
type: entity
tags: [core, tool-calling, source-file]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# 工具执行 Pipeline

## 概述

`toolExecution.ts`（1745 行）定义了一条完整的工具执行流水线。不是"模型说调就调"，而是有 14 步的治理流水线。

## 14 步执行流程

1. **找工具**：通过名字或别名（alias）找到对应的 Tool 对象
2. **解析 MCP 元数据**：如果是 MCP 工具，提取 server 信息
3. **Zod schema 校验**：用输入 schema 做第一道校验，挡住乱传参数
4. **`validateInput()`**：工具自己的细粒度校验
5. **Speculative classifier**：如果是 BashTool，启动一个预测性分类器，在权限决策之前就开始分析命令的风险等级
6. **PreToolUse hooks**：运行所有注册的 pre-hook
7. **解析 Hook 权限结果**：Hook 可能返回 allow、ask、deny，也可能修改输入
8. **走权限决策**：综合 Hook 结果、规则配置、用户交互，做出最终允许/拒绝决策
9. **修正输入**：如果权限决策或 Hook 修改了输入，用修改后的版本
10. **执行 `tool.call()`**：真正跑工具
11. **记录 analytics / tracing / OTel**：遥测和可观测性
12. **PostToolUse hooks**：成功后的 post-hook
13. **处理结果**：结构化输出、tool_result block 构建
14. **PostToolUseFailure hooks**：如果失败了，跑失败 hook

## Speculative Classifier

BashTool 有一个独特的设计：在正式权限检查之前，系统会启动一个 speculative classifier 来预判命令的风险。这个分类器可以在 Hook 执行的同时并行运行，不阻塞主流程。等到需要做权限决策的时候，分类结果可能已经出来了。这种"提前开始异步计算"的做法，减少了用户等待权限弹窗的时间。

## 相关文件

- `src/services/tools/toolExecution.ts` — 1745 行
- `src/services/tools/toolHooks.ts` — Hook 系统，650 行
- `src/services/tools/StreamingToolExecutor.ts` — 流式执行器

## 相关概念

- [[tool-base-class]] — 工具基类设计
- [[three-layer-defense]] — 三层防护网
- [[streaming-tool-execution]] — 流式工具执行
- [[hook-system]] — Hook 系统
