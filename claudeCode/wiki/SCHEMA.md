# Wiki Schema

## Domain
Claude Code 源码架构分析 — 深入理解 Claude Code 的内部实现、模块设计、数据流和扩展机制。

## Conventions
- 文件名：小写、中划线、无空格（如 `agent-core.md`）
- 每个 wiki 页面以 YAML frontmatter 开头（见下方）
- 使用 `[[wikilinks]]` 链接其他页面（每个页面至少 2 个出站链接）
- 更新页面时必须更新 `updated` 日期
- 每个新页面必须添加到 `index.md` 相应版块
- 每个操作必须追加到 `log.md`

## Frontmatter
```yaml
---
title: Page Title
created: YYYY-MM-DD
updated: YYYY-MM-DD
type: entity | concept | comparison | query | summary
tags: [from taxonomy below]
sources: [raw/papers/source-file.md]
---
```

## Tag Taxonomy
定义本 wiki 使用的标签（先在这里添加新标签，再使用）：

- **模块**: core, agent, mcp, skills, transport, cli, hooks, security
- **概念**: architecture, data-flow, state-machine, tool-calling, context-window, streaming
- **类型**: source-file, api, protocol, config, entry-point
- **Meta**: comparison, timeline, analysis, deepdive

## Page Thresholds
- **创建页面**：实体/概念在 2+ 来源中出现，或在单个来源中处于核心地位
- **追加到现有页面**：来源提到的内容已由其他页面覆盖
- **不创建页面**：仅一次性提及的次要细节
- **拆分页面**：页面超过 ~200 行时拆分
- **归档页面**：内容完全被取代时移动到 `_archive/`，从 index 移除

## Entity Pages
每个 notable 实体一页，包含：
- 概述/是什么
- 关键事实和日期
- 与其他实体的关系（[[wikilinks]]）
- 源码引用

## Concept Pages
每个概念/主题一页，包含：
- 定义/解释
- 当前认知状态
- 开放问题或争议
- 相关概念（[[wikilinks]]）

## Comparison Pages
对比分析，包含：
- 对比内容和原因
- 对比维度（表格格式）
- 结论或综合
- 来源

## Update Policy
新信息与现有内容冲突时：
1. 检查日期 — 新来源通常取代旧来源
2. 真正矛盾时，注明双方立场和日期
3. 在 frontmatter 标记：`contradictions: [page-name]`
4. 在 lint 报告中标记待用户审核

## Source Naming
PDF 文件命名格式：`claudecode-{section}-{version}.pdf`
例如：`claudecode-agent-core-1.0.pdf`
