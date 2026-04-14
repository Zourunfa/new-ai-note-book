# Wiki Index

> 内容目录。每个 wiki 页面按类型列出并附有一行摘要。
> 阅读此文件可快速查找相关页面。
> Last updated: 2026-04-14 | Total pages: 15

## Entities
- [[cli]] — CLI 入口，fast-path 分发逻辑
- [[main]] — 主应用，4683 行，状态初始化
- [[query]] — 主循环状态机，1729 行，while(true) 循环
- [[tool-execution]] — 工具执行 pipeline，1745 行，14 步治理
- [[agent-tool]] — Agent 调度总控，1397 行
- [[run-agent]] — 子 Agent 完整运行时，973 行
- [[tool-base-class]] — 工具基类，792 行，42 个工具

## Concepts
- [[multi-agent-system]] — 6 个内建 Agent，分工与调度
- [[prompt-assembly]] — Prompt 组装与缓存优化
- [[context-compression]] — 四道压缩机制（snip/micro/collapse/auto）
- [[three-layer-defense]] — 三层防护网（classifier/hook/permission）
- [[hook-system]] — Pre/Post ToolUse hooks 系统
- [[streaming-tool-execution]] — 流式工具执行，边收边跑
- [[token-budget]] — Token 预算管理
- [[memory-system]] — 跨会话记忆持久化，双模型召回
- [[ecosystem]] — Skill、Plugin、MCP 生态扩展
- [[design-principles]] — 7 条设计原则
- [[command-system]] — 101 个命令，统一控制面

## Comparisons
- [[core-file-index]] — 核心源码文件索引（来自报告附录）
