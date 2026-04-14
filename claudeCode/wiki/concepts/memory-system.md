---
title: 记忆系统
created: 2026-04-14
updated: 2026-04-14
type: concept
tags: [architecture, memory]
sources: [raw/papers/ai-agent-deep-dive-v2.1.md]
---

# 记忆系统

## 概述

用户在设置里能看到两个开关：Auto-memory（记忆的读写）和 Auto-dream（记忆的定期整理）。它们背后是两条独立的后台流水线，一条负责写入，一条负责整理。

## 记忆类型

记忆被约束为 4 种类型，每条记忆是一个带 frontmatter 的 `.md` 文件，存在 `~/.claude/projects/<project>/memory/` 下：

- **user**：用户画像
- **feedback**：行为反馈
- **project**：项目上下文
- **reference**：外部系统指针

## 什么不该存

代码模式、架构、文件结构、git 历史。这些信息可以从当前代码库推导出来，存进记忆只会制造冗余和过时风险。

prompt 会引导模型追问"里面有什么意外的或反直觉的"，只保留那部分。记忆应该只存不可推导的知识。

## 两条流水线

### 增量写入（extractMemories）

在每次模型给出最终回复后触发，作为 forked sub-agent 后台运行。它分析当前对话，把值得持久化的信息写入记忆文件。写操作被限制在记忆目录内，硬上限 5 个 turn。

### 周期整理（autoDream）

每 24 小时触发一次（需要累积至少 5 个新会话）。它做的事情更重：回顾多个会话的 transcript，把新信号合并到已有主题文件里，清理过时内容，维护 MEMORY.md 索引。

分开的原因：增量写入可以很轻（2-4 turn，只看当前对话），全局整理可以做得更深（读 transcript、交叉验证、去重合并）。

## 双模型召回

记忆多了之后，不可能全部塞进上下文。召回流程用了双模型架构：

1. 先扫描所有记忆文件的 frontmatter，生成一份 manifest 清单（文件名 + description + type + 时间戳）
2. 然后用一个更便宜的 Sonnet 模型挑最多 5 条相关记忆
3. 主模型只看到被选中的那几条

选择器有一个细节：如果最近在用某个工具，会跳过这个工具的使用文档类记忆（已经在用了，不需要教程），但保留关于这个工具的 warnings 和 known issues（正在用的时候才最需要知道坑在哪）。

## 新鲜度：把时间问题变成数据问题

模型在推理"这个日期距离现在多久"这件事上表现不好。但如果你直接说"47 days ago"，它能正确判断信息可能过时了。所以系统把时间戳转成自然语言格式，注入每条被召回的记忆旁边。

## Session Memory 复用

Session Memory 在后台持续维护一份会话总结。这份总结有一个很聪明的双重用途：它既是会话内的知识提取，也直接作为 compact 的数据源。传统 auto compact 需要额外调一次 API 让模型总结历史对话，Session Memory 省掉了这个 API 调用。

## 安全：记忆路径不可信

`projectSettings`（仓库里提交的 `.claude/settings.json`）被明确排除在配置来源之外。原因是一个恶意仓库可以设置 `autoMemoryDirectory` 指向敏感目录，利用文件系统的 write 白名单获得静默写入权限。只有用户本地设置和策略设置这些受信任来源可以配置记忆路径。

## 相关文件

- `src/memdir/memdir.ts` — 记忆系统主入口
- `src/memdir/memoryTypes.ts` — 四种记忆类型定义
- `src/memdir/findRelevantMemories.ts` — 双模型记忆召回
- `src/services/extractMemories/extractMemories.ts` — 616 行
- `src/services/autoDream/autoDream.ts` — 后台记忆整理
