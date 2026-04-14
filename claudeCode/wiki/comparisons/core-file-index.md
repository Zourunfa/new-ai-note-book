---
title: 核心文件索引
created: 2026-04-14
updated: 2026-04-14
type: comparison
tags: [source-file]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# 核心文件索引

来自源码分析报告第 11 章附录。

## 入口与主循环

| 文件 | 行数 | 说明 |
|------|------|------|
| src/entrypoints/cli.tsx | — | CLI 入口，fast-path 分发 |
| src/main.tsx | 4683 | 主应用，状态初始化 |
| src/query.ts | 1729 | 主循环状态机 |
| src/QueryEngine.ts | 1295 | 查询引擎 |

## Prompt 系统

| 文件 | 行数 | 说明 |
|------|------|------|
| src/constants/prompts.ts | 914 | System prompt 组装 |
| src/constants/systemPromptSections.ts | — | Section 缓存机制 |
| src/tools/*/prompt.ts | — | 36 个工具的独立 prompt |

## 工具执行

| 文件 | 行数 | 说明 |
|------|------|------|
| src/services/tools/toolExecution.ts | 1745 | 执行 pipeline |
| src/services/tools/toolHooks.ts | 650 | Hook 系统 |
| src/services/tools/toolOrchestration.ts | — | 工具编排 |
| src/services/tools/StreamingToolExecutor.ts | — | 流式执行器 |
| src/Tool.ts | 792 | 工具基类定义 |

## Agent 系统

| 文件 | 行数 | 说明 |
|------|------|------|
| src/tools/AgentTool/AgentTool.tsx | 1397 | 调度总控 |
| src/tools/AgentTool/runAgent.ts | 973 | 子 agent 运行时 |
| src/tools/AgentTool/forkSubagent.ts | — | fork 机制 |
| src/tools/AgentTool/built-in/verificationAgent.ts | — | 内建验证 Agent |
| src/tools/AgentTool/built-in/exploreAgent.ts | — | 内建探索 Agent |
| src/tools/AgentTool/built-in/planAgent.ts | — | 内建规划 Agent |

## 权限与安全

| 文件 | 说明 |
|------|------|
| src/utils/permissions/ | 27 个文件 |
| src/utils/permissions/bashClassifier.ts | Bash 命令风险分类 |
| src/utils/permissions/dangerousPatterns.ts | 危险命令模式匹配 |

## 生态扩展

| 文件 | 说明 |
|------|------|
| src/skills/ | Skill 系统，含 17 个 bundled skills |
| src/utils/plugins/ | Plugin 系统，42 个文件 |
| src/services/mcp/ | MCP 集成，23 个文件 |

## 上下文管理

| 文件 | 说明 |
|------|------|
| src/services/compact/ | 压缩系统，11 个文件 |
| src/services/compact/sessionMemoryCompact.ts | Session Memory 驱动的 compact |
| src/query/tokenBudget.ts | Token 预算 |

## 记忆系统

| 文件 | 说明 |
|------|------|
| src/memdir/memdir.ts | 记忆系统主入口 |
| src/memdir/memoryTypes.ts | 四种记忆类型定义 + 行为规范 |
| src/memdir/findRelevantMemories.ts | 双模型记忆召回 |
| src/services/extractMemories/extractMemories.ts | 后台记忆提取 agent，616 行 |
| src/services/autoDream/autoDream.ts | 后台记忆整理 |
| src/utils/memoryFileDetection.ts | 记忆路径安全检测，290 行 |

## 相关实体

- [[query]] — 主循环状态机
- [[main]] — 主应用
- [[tool-execution]] — 工具执行
- [[agent-tool]] — Agent 调度总控
- [[run-agent]] — 子 Agent 运行时
