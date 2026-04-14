---
title: 生态：Skill、Plugin、MCP
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [architecture, ecosystem]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# 生态：Skill、Plugin、MCP

## Skill：带元数据的 workflow package

`skills/` 目录下有 17 个 bundled skills，包括 verify、commit、loop、simplify、stuck、debug 等。

Skill 的形态是带 frontmatter metadata 的 markdown 文件。它可以声明 `allowed-tools`、`model`、`effort hints`，可以按需注入当前上下文。

系统要求模型在任务匹配到某个 skill 时**必须**调用 Skill tool 执行，不能只是提到这个 skill 而不执行。

## Plugin：模型行为层面的扩展

`utils/plugins/` 有 42 个文件，涵盖从加载到验证到市场管理的完整链条。Plugin 能提供的能力包括：

- markdown commands 和 SKILL.md 目录
- hooks（Pre/PostToolUse）
- output styles
- MCP server 配置
- 模型和 effort hints
- 运行时变量替换（`${CLAUDE_PLUGIN_ROOT}` 等）
- 自动更新、版本管理、blocklist

Plugin 不是普通的 CLI 插件。它能影响模型的行为：改变 prompt、增加工具、修改权限规则。

## MCP：工具桥 + 行为说明注入

MCP 不只提供新工具。当 MCP server 连接上来的时候，如果 server 提供了 instructions，这些 instructions 会被拼进 system prompt。

也就是说，一个 MCP server 能同时给模型两样东西：
1. **新工具**（通过 MCP 协议注册）
2. **怎么用这些工具的说明**（通过 instructions 注入 prompt）

这让 MCP 的价值远高于一个简单的工具注册表。模型不只知道"有这个工具"，还知道"什么时候该用、怎么用"。

## 生态的关键：模型"感知到"自己的能力

很多平台也有插件系统、也有工具市场，但模型本身不知道这些东西存在。就像你给一个人配了一整套工具箱，但他不知道箱子里有什么。

Claude Code 通过 skills 列表、agent 列表、MCP instructions、session-specific guidance、command integration 这些通道，让模型感知到自己当前有哪些扩展能力。这才是生态真正发挥作用的前提。

## 相关文件

- `src/skills/` — Skill 系统
- `src/utils/plugins/` — Plugin 系统，42 个文件
- `src/services/mcp/` — MCP 集成，23 个文件
