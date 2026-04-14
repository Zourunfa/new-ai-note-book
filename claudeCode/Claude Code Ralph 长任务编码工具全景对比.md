# Claude Code + Ralph 长任务编码工具全景对比

> 整理自本地资料库 | 更新日期：2026-04-14

---

## 一、Ralph 家族全解析

### 1.1 Ralph Wiggum Technique（原始版）

由 Geoffrey Huntley 在 2025 年 7 月提出，得名于《辛普森一家》里那个傻傻但执着的角色 Ralph Wiggum。

**核心理念：**
```bash
while :; do cat PROMPT.md | claude; done
```

就这一行。一个 `while` 死循环，反复把需求喂给 Claude Code，让它自主完成任务。

**三个关键文件：**

| 文件 | 作用 |
|------|------|
| `PROMPT.md` | 任务描述，告诉 Claude 要做什么 |
| `ralph.sh` | Bash 循环脚本 |
| `CLAUDE.md` | 项目级指令，作为护栏防止 Claude 乱来 |

**为什么有效？**
- 每次循环都是全新会话 → 不存在上下文腐烂
- 失败记录为护栏 → 犯过的错不会重犯
- 自主迭代直到完成 → 你可以去睡觉了

---

### 1.2 ralph-claude-code（工程化版）

项目地址：https://github.com/frankbria/ralph-claude-code

对原版 Ralph Loop 的工程化实现，加入了熔断器、速率限制、会话连续性、结构化状态协议。

**与原版对比：**

| 维度 | 原版 Ralph Loop | ralph-claude-code |
|------|----------------|-------------------|
| 本质 | 一行 bash 模式 | 完整 CLI 工具链 |
| 退出判断 | 文本匹配 `RALPH_COMPLETE` | 双条件退出门 + 熔断器 |
| 会话管理 | 每次全新会话 | 支持 `--resume` 会话连续 |
| 停滞检测 | 无 | 熔断器三状态机 + 自动恢复 |
| 速率控制 | `sleep 5` | API 调用次数 + token 预算双限制 |
| 输出解析 | `grep` 文本 | JSON/文本智能解析 |
| 进度追踪 | 手动看日志 | Git 集成自动检测文件变更 |

**核心机制：**

1. **双条件退出门**：退出需要同时满足
   - 完成指标 ≥ 2（测试通过 + 构建成功 + 无 lint 错误）
   - Claude 显式输出 `EXIT_SIGNAL: true`

2. **熔断器（Circuit Breaker）**：
   - 触发条件：3轮循环无文件变更，或5轮循环遇到相同错误
   - OPEN → 冷却30分钟 → HALF_OPEN → 给一次机会

3. **会话连续性**：通过 `--resume session_id` 实现 Claude 记得上一轮做了什么

4. **结构化状态协议**：Claude 每次响应末尾输出 RALPH_STATUS 块

**CLI 命令：**
- `ralph` - 启动主循环
- `ralph --live` - 主循环 + 实时日志流
- `ralph --unattended` - 无人值守模式（API 限额自动等待）
- `ralph --max-iterations N` - 限制最大迭代次数
- `ralph-monitor` - tmux 实时监控面板
- `ralph-setup` - 创建新 Ralph 项目
- `ralph-enable` - 给已有项目启用 Ralph

---

### 1.3 Claude Code 内置 /ralph-loop 插件

社区维护的轻量级集成，直接在 Claude Code 会话中使用。

**安装方式：**
```bash
# 方式一
claude plugin install ralph-wiggum

# 方式二（在 Claude Code 会话中）
/plugin install ralph-loop@claude-plugins-official
```

**使用：**
```bash
/ralph-loop
/ralph-loop --prompt PROMPT.md
```

**插件 vs 手搓的选择：**

| 维度 | 手搓 Bash | 官方插件 |
|------|-----------|----------|
| 透明度 | 完全透明，每一行都在掌控 | 封装了一层，需要信任插件 |
| 灵活性 | 随便改 | 按插件约定来 |
| 上手难度 | 需要写脚本 | 一行命令 |
| 适合场景 | 想完全控制 | 想快速开始 |

---

## 二、Claude Code 插件/技能（Skills）生态

### 2.1 Claude Code Skills vs Plugins 区别

| 维度 | Skills | Plugins (MCP) |
|------|--------|---------------|
| 本质 |  Markdown 指南文件 | 独立运行的服务器进程 |
| 触发方式 | 自然语言匹配自动调用 | 需要通过 `/` 命令调用 |
| 存放位置 | `.claude/skills/` | 通过 `settings.json` 配置 |
| 生命周期 | 会话级，自动加载 | 进程级，独立运行 |
| 通信方式 | 写入 Prompt | STDIN/STDOUT (MCP 协议) |

### 2.2 常用 MCP Plugins 推荐

#### ⭐⭐⭐⭐⭐ 必备插件

**1. Figma MCP**
- 从 Figma 设计稿生成代码
- 提取设计令牌和规范
- 配置：`npx -y @modelcontextprotocol/server-figma`

**2. Web Reader MCP**
- 获取并转换网页内容为 Markdown
- 支持缓存和链接摘要
- 配置：`npx -y @modelcontextprotocol/server-web-reader`

#### ⭐⭐⭐⭐ 推荐插件

**3. Vision MCP (4.5v)**
- AI 图像分析
- 前端代码复制（截图→代码）
- 配置：`npx -y 4.5v-mcp`

**4. GitHub MCP**
- 仓库管理、Issue 和 PR 操作
- 配置：`npx -y @modelcontextprotocol/server-github`

**5. Database MCP**
- PostgreSQL/MySQL/SQLite 支持
- Schema 探索和数据分析
- 配置：`npx -y @modelcontextprotocol/server-postgres`

**6. Filesystem MCP**
- 高级文件搜索和批量处理
- 配置：`npx -y @modelcontextprotocol/server-filesystem`

#### ⭐⭐⭐ 工具类插件

**7. Brave Search MCP** - 网络搜索
**8. Docker MCP** - 容器管理
**9. Kubernetes MCP** - K8s 集群管理
**10. AWS MCP** - 云服务集成
**11. Puppeteer MCP** - 网页自动化/E2E测试
**12. Slack MCP** - 团队通知

### 2.3 Skills 编写示例

创建 `.claude/skills/database-migration.md`：

```markdown
# Database Migration Skill

When asked to create or modify database migrations:
1. Use Alembic for migration generation
2. Always create a rollback function
3. Test migrations against a local database copy
```

---

## 三、长任务 Agent 编程方案横向对比

### 3.1 核心问题：AI Agent 的"失忆"困境

AI Agent 必须在离散的"会话"中工作，每次新会话开始时没有任何之前的记忆。

**两种典型失败模式：**

1. **一口吃太多**：Agent 试图一次性完成整个应用，实现到一半时耗尽上下文
2. **提前宣告完成**：后续 Agent 实例看到有不少文件就认为任务完成了

### 3.2 三大方案对比

| 维度 | Anthropic Harness | Spec Kit | OpenSpec |
|------|-------------------|----------|----------|
| **核心问题** | 跨会话记忆断裂 | 意图失真 | 存量代码演进 |
| **一句话描述** | Agent 失忆了怎么接着干 | AI 做的不是你想要的 | 代码库意图不可追溯 |
| **适用阶段** | 执行阶段 | 需求→执行过渡 | 全生命周期 |
| **文档角色** | 会话间的状态日志 | 一次性需求合同 | 持久的系统规格库 |
| **写作时机** | 边做边写 | 编码前全量写完 | 每次功能变更前写提案 |
| **完成后** | 持续追加更新 | 任务完成即完成使命 | 归档进规格库，永久保留 |
| **主要读者** | 下一个 Agent 会话 | 当前 Agent 执行 | 未来的 Agent + 人类开发者 |
| **人类控制** | 无（Agent 自己驱动） | 刚性流水线 | 灵活，无刚性阶段门控 |

**洞察一：增量比一次性完成更可靠**
约束越紧、边界越清晰，输出质量越高。这和敏捷开发的"小批量交付"理念一致。

**洞察二：文档的角色是"约束"而非"描述"**
好的 harness 不是告诉 Agent "你很棒去干吧"，而是"你只能做这一件事，做完必须这样报告"。

**洞察三：测试是信任的基础**
测试本质上是对 Agent 输出的独立验证，打破了自我评估的循环。

### 3.3 方案组合使用

```
Spec Kit / OpenSpec（需求阶段）
    ↓  明确"要做什么"
Anthropic Harness（执行阶段）
    ↓  解决"怎么持续做下去"
最终产出：高质量、可追溯的代码
```

---

## 四、AI 编码工具全面对比

### 4.1 主流工具快速对比

| 特性 | Cursor | Claude Code | GitHub Copilot | Cline | Continue |
|------|--------|-------------|----------------|-------|----------|
| **类型** | 独立 IDE | CLI 工具 | IDE 插件 | IDE 插件 | IDE 插件 |
| **底层模型** | Claude 3.5/4 | Claude 4 (Sonnet/Opus) | OpenAI GPT-4 | Claude 3.5/4 | 多模型 |
| **主要交互** | 图形界面 | 命令行 | 代码补全 | 聊天面板 | 聊天面板 |
| **MCP 支持** | ⚠️ 有限 | ✅ 完整支持 | ❌ | ⚠️ 实验性 | ⚠️ 实验性 |
| **自定义指令** | ✅ .cursorrules | ✅ CLAUDE.md | ❌ | ✅ 支持 | ✅ 支持 |
| **价格** | $20/月 | 免费 | $10/月 | 一次性买断 | 免费 |

### 4.2 核心差异

- **Cursor**：AI 原生 IDE，用户体验最佳
- **Claude Code**：AI 原生 CLI，扩展性最强（MCP 生态）
- **Copilot**：代码补全先驱，稳定性高
- **Cline/Continue**：开源替代，性价比高

### 4.3 场景选择指南

| 场景 | 推荐工具 |
|------|----------|
| 日常主力开发 | Cursor |
| 自动化与脚本 | Claude Code |
| 预算有限 | Cline 或 Continue |
| 团队标准化 | Cursor 或 Copilot Enterprise |
| 学习与实验 | Claude Code + Continue |

---

## 五、Claude Code 长任务落地实践

### 5.1 Claude Code 提供的基础设施

| 机制 | 作用 | 持久性 |
|------|------|--------|
| CLAUDE.md | 项目规则，压缩后仍然保留 | 文件级 |
| Session Memory | 自动提取会话摘要 | 自动 |
| Git 集成 | 代码历史和回滚 | 仓库级 |
| Subagent | 独立上下文的专门化 Agent | 单会话 |
| Agent Team | 多实例并行协作（实验性） | 多会话 |

### 5.2 三种多 Agent 机制的区别

| 维度 | 文章双 Agent | Subagent | Agent Team |
|------|-------------|----------|------------|
| 本质 | 同一实例换 Prompt | 主 Agent 派遣的工人 | 多实例协同的团队 |
| 运行方式 | 跨会话串行 | 单会话内并行/串行 | 多会话并行 |
| Agent 间通信 | 靠文件系统 | 不能互相通信 | 可以直接互发消息 |
| 适合场景 | 长任务跨天执行 | 独立子任务分包 | 大型任务需协作推进 |
| 成本 | 低（一个实例） | 中（多开但轻量） | 高（Token 线性增长） |
| 稳定性 | 稳定 | 稳定 | 实验性 |

### 5.3 方案选择

| 项目规模 | 推荐方案 |
|----------|----------|
| 小型（1-3个会话） | CLAUDE.md + 每次会话前读 git log |
| 中型（5-10个会话） | CLAUDE.md + progress.md + 增量提交 |
| 大型/长期（10+个会话） | 完整上全套，用 Subagent 分工 |
| 小型新项目，需要严格质量控制 | Spec Kit + Harness 方法 |
| 长期维护的存量项目 | OpenSpec + Harness 方法 |
| 全自动无人值守长任务 | 完整 Subagent 双 Agent 架构 |

---

## 六、核心原则总结

不管选择哪种具体工具，以下原则是通用的：

1. **把 AI 当成能力很强但没有记忆、没有责任感的新人工程师来管理**
   — 给他清晰的指令、可验证的产出标准、和结构化的交接机制

2. **增量优于一次性** — 每次只做一个小而可验证的单元

3. **测试是信任的基础** — 任何未经测试的"完成"都不算完成

4. **文档是约束而非描述** — 限制 Agent 的自由度比鼓励它"发挥创意"更有效

5. **四件事做好就够** — 规则（CLAUDE.md）、状态（progress.md）、历史（git）、目标（features.json）

---

## 七、参考资源

- [ralph-claude-code GitHub](https://github.com/frankbria/ralph-claude-code)
- [Geoffrey Huntley 原始演示](https://www.youtube.com/watch?v=6w65b8HWU8g)
- [MCP 官方文档](https://modelcontextprotocol.io)
- [Claude Code 文档](https://docs.anthropic.com/claude-code)
- [MCP Servers 列表](https://github.com/modelcontextprotocol/servers)

---

*文档由 Hermes Agent 整理 | 源数据来自 ~/Code/fly_with_ai/claudeCode/*
