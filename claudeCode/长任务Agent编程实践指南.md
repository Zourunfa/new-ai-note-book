# 长任务 Agent 编程实践指南：从 Anthropic Harness 到 Claude Code 落地

## 背景

2025 年，Anthropic 工程博客发布了一篇重要文章《Effective Harnesses for Long-Running Agents》，系统性地阐述了如何让 AI Agent 在跨多个上下文窗口的长时间运行中保持有效性。这篇文章不仅揭示了当前 AI 编程的核心痛点，还提出了一套可工程化的解决方案。

与此同时，社区中涌现了多种文档驱动的 AI 编程工作流——Spec Kit、OpenSpec 等——它们虽然都采用"先写文档再写代码"的模式，但解决的根本问题各不相同。

本文将深入分析这些方案的底层逻辑，横向对比它们的差异，并给出在 Claude Code 中的具体落地实践。

---

## 一、核心问题：AI Agent 的"失忆"困境

### 1.1 问题本质

AI Agent 必须在离散的"会话"中工作，每次新会话开始时没有任何之前的记忆。即使有上下文压缩（compaction）机制，一个前沿编码模型在跨多个上下文窗口循环运行时，如果只给一个高层级提示（如"构建一个 claude.ai 的克隆"），也无法构建出生产质量的 Web 应用。

这个问题的本质是：**AI 的能力是脉冲式的，但软件工程需要的是持续积累。** 每个上下文窗口都是一次"生死"，如果不在窗口关闭前把关键信息持久化，下一个窗口就等于从头开始。

### 1.2 两种典型失败模式

Anthropic 在实验中观察到了两种反复出现的失败模式：

**模式一：一口吃太多**

Agent 试图一次性完成整个应用，导致在实现到一半时耗尽上下文。下一个会话不得不猜测发生了什么——哪些代码是完成的、哪些是半成品、架构决策的依据是什么——所有这些信息都丢失了。

**模式二：提前宣告完成**

当已有一些功能完成后，后续的 Agent 实例会环顾一下代码库，看到有不少文件和功能，就认为任务已经完成了。它没有能力判断"已完成的功能是否就是要求的所有功能"。

### 1.3 为什么这很重要

这不是一个边缘问题。随着 AI 编程工具的普及，越来越多的开发者开始让 AI 处理超出单个会话容量的大型任务。如果你只是让 AI "帮我做个网站"然后走开，大概率会得到一个半成品或者"看起来完成了但其实缺了很多功能"的代码。

这个问题的严重程度随着项目规模线性增长：一个 2 小时能完成的小项目问题不大，但一个需要 2 天、跨越 20+ 个会话的大型项目，没有结构化的状态管理几乎注定失败。

---

## 二、Anthropic 的解决方案：双 Agent 架构

### 2.1 整体设计

Anthropic 设计了一个两阶段的 Agent 框架：

```
┌──────────────────┐     文件系统交接     ┌──────────────────┐
│   初始化 Agent    │ ──────────────────→ │   编码 Agent     │
│  (首次会话运行)   │  features.json      │  (后续每次会话)   │
│                  │  progress.md        │                  │
│                  │  init.sh            │                  │
│                  │  git init           │                  │
└──────────────────┘                     └──────────────────┘
```

### 2.2 初始化 Agent（Initializer）

第一个 Agent 会话使用专门的提示，负责搭建初始环境：

- 创建 `init.sh` 脚本（一键启动开发服务器）
- 创建 `claude-progress.txt` 进度文件
- 生成包含 200+ 条功能需求的 JSON 文件，所有功能初始标记为"失败"
- 创建初始 git commit

这里的关键设计是**功能列表用 JSON 格式而非 Markdown**。JSON 的结构是刚性的，Agent 只能改变 `passes` 字段的状态，不能随意添加"创意"。而 Markdown 太灵活了，Agent 可能会在不经意间修改功能描述、删除条目、或者添加冗余注释。

### 2.3 编码 Agent（Coder）

每个后续会话要求模型做增量进度，每次只处理一个功能，然后留下结构化的更新记录。标准流程如下：

```
会话开始
  ├─ 1. pwd 确认工作目录
  ├─ 2. 读取 git log 了解历史
  ├─ 3. 读取 progress.md 了解上次进度
  ├─ 4. 读取 features.json 找到下一个未完成功能
  ├─ 5. 运行 init.sh 验证环境正常
  ├─ 6. 实现一个功能
  ├─ 7. 端到端测试验证
  ├─ 8. 更新 features.json（标记 passes: true）
  ├─ 9. git commit
  └─ 10. 更新 progress.md
```

### 2.4 三大关键机制

**机制一：功能列表（Feature List）**

用 JSON 格式维护功能清单。核心约束是 Agent 只能改变 `passes` 字段的状态，严禁删除或修改测试项。这个约束看似简单，实则解决了一个深层问题：**给 Agent 的文档不是"描述"，而是"行为边界"。**

```json
[
  {
    "id": "F001",
    "category": "auth",
    "description": "用户可以注册并登录",
    "passes": false
  },
  {
    "id": "F002",
    "category": "core",
    "description": "用户可以创建新对话",
    "passes": false
  }
]
```

**机制二：Git 提交 + 进度文件**

要求模型将进度提交到 git 并写下描述性 commit 信息。这解决两个问题：
- 通过 git 回滚错误的代码修改，快速恢复可工作状态
- git log 天然是一个不可篡改的操作历史，比 Agent 自己写的进度日志更可信

**机制三：端到端测试**

在明确提示下使用 Puppeteer 等浏览器自动化工具进行端到端测试。这是防止"提前宣告完成"的关键手段。没有测试，Agent 就会对着自己写的代码说"看起来完成了"；有了测试，代码到底能不能跑通就是一个客观事实。

### 2.5 文章的三个核心洞察

回顾整篇文章，有三个洞察值得深入理解：

**洞察一：增量比一次性完成更可靠**

让 Agent 每次只做一个功能，比让它一次性构建整个应用效果好得多。这反直觉——很多人以为给 AI 更大的自由度能发挥更强的能力，但实际上**约束越紧、边界越清晰，输出质量越高**。这和敏捷开发里"小批量交付"的理念完全一致。

**洞察二：文档的角色是"约束"而非"描述"**

features.json 用 JSON 而不用 Markdown，progress.md 要求固定格式，这些设计的核心目的不是让信息更好读，而是**限制 Agent 的自由度**。好的 harness 不是告诉 Agent "你很棒去干吧"，而是"你只能做这一件事，做完必须这样报告"。

**洞察三：测试是信任的基础**

没有测试，Agent 就会"自己写自己判"。测试本质上是对 Agent 输出的独立验证，打破了自我评估的循环。

---

## 三、横向对比：三种文档驱动方案的差异

### 3.1 为什么放在一起对比

Anthropic Harness、Spec Kit、OpenSpec 这三种方案表面上都是"先写文档再写代码"，容易让人混淆。但它们解决的根本问题完全不同，理解这一点是正确选型的关键。

### 3.2 解决的根本问题不同

| 维度 | Anthropic Harness | Spec Kit | OpenSpec |
|------|-------------------|----------|----------|
| **核心问题** | 跨会话记忆断裂 | 意图失真 | 存量代码演进 |
| **一句话描述** | Agent 失忆了怎么接着干 | AI 做的不是你想要的 | 代码库意图不可追溯 |
| **适用阶段** | 执行阶段 | 需求→执行过渡 | 全生命周期 |

**Anthropic Harness** 解决的是状态传递问题。核心矛盾是：Agent 每次新会话都失忆了，怎么让它接着上次继续干活？文档的作用是"状态接力棒"。

**Spec Kit** 解决的是意图对齐问题。开发者把目标告诉 AI，结果代码看起来对但不是真正想要的。Spec Kit 通过让规格说明成为工程流程的中心，使开发者的角色从"盲目跟跑"变成"在每个阶段审查和修正"。它的工作流分为四个明确阶段：Specify（写规格）→ Plan（写技术方案）→ Tasks（拆任务）→ Implement（执行），每个阶段都需人类审查通过。

**OpenSpec** 明确定位为"brownfield-first"，专注于成熟代码库的功能迭代。它的工作流更轻量：propose（提案）→ apply（执行）→ archive（归档），让规格与代码长期共存，始终知道代码"应该做什么"而不只是"现在做什么"。

### 3.3 文档的生命周期不同

| 维度 | Anthropic Harness | Spec Kit | OpenSpec |
|------|-------------------|----------|----------|
| 文档角色 | 会话间的状态日志 | 一次性需求合同 | 持久的系统规格库 |
| 写作时机 | 边做边写（每次会话末更新） | 编码前全量写完 | 每次功能变更前写提案 |
| 完成后 | 持续追加更新 | 任务完成即完成使命 | 归档进规格库，永久保留 |
| 主要读者 | 下一个 Agent 会话 | 当前 Agent 执行 | 未来的 Agent + 人类开发者 |

### 3.4 对开发者的控制程度不同

**Spec Kit** 是刚性流水线。每个阶段都是人类审查通过才能继续，开发者扮演评审者。适合需要高质量输出和严格把控的场景。

**OpenSpec** 更灵活。没有刚性阶段门控，可以随时更新任意文档。更像一个轻量的变更管理层，迭代更自由。

**Anthropic Harness** 则没有人工审查环节，完全是 Agent 自己驱动，文档是 Agent 自我管理的工具。适合长时间无人值守的自动化任务。

### 3.5 组合使用的可能性

这三种方案互补性很强，完全可以组合：

```
Spec Kit / OpenSpec（需求阶段）
    ↓  明确"要做什么"
Anthropic Harness（执行阶段）
    ↓  解决"怎么持续做下去"
最终产出：高质量、可追溯的代码
```

OpenSpec 自己也明确对比过：相比 Spec Kit 流程更重，OpenSpec 更轻便；相比什么都不用，有了规格层能大幅提升 AI 输出的可预期性。而 Anthropic Harness 则是三者中唯一专门针对多会话持久化问题的，与另外两种不在同一竞争维度。

---

## 四、在 Claude Code 中落地实践

### 4.1 Claude Code 提供的基础设施

Claude Code 提供了几种与长任务管理相关的核心机制：

| 机制 | 作用 | 持久性 |
|------|------|--------|
| CLAUDE.md | 项目规则，压缩后仍然保留 | 文件级 |
| Session Memory | 自动提取会话摘要 | 自动 |
| Git 集成 | 代码历史和回滚 | 仓库级 |
| Subagent | 独立上下文的专门化 Agent | 单会话 |
| Agent Team | 多实例并行协作（实验性） | 多会话 |

### 4.2 理解三种多 Agent 机制的区别

在讨论落地之前，需要澄清一个常见误解：Anthropic 文章里的"双 Agent"不是 Claude Code 的任何一种高级功能，而是**同一个 Claude Code 实例在不同会话中使用了不同的 Prompt**。

```
文章的双 Agent：     同一实例，跨会话串行，靠文件交接
Subagent：           主 Agent 派遣的独立工人，单会话内运行
Agent Team：         多实例并行协作团队，实验性功能
```

三者的核心区别：

| 维度 | 文章双 Agent | Subagent | Agent Team |
|------|-------------|----------|------------|
| 本质 | 同一实例换 Prompt | 主 Agent 派遣的工人 | 多实例协同的团队 |
| 运行方式 | 跨会话串行 | 单会话内并行/串行 | 多会话并行 |
| Agent 间通信 | 靠文件系统 | 不能互相通信 | 可以直接互发消息 |
| 适合场景 | 长任务跨天执行 | 独立子任务分包 | 大型任务需协作推进 |
| 成本 | 低（一个实例） | 中（多开但轻量） | 高（Token 线性增长） |
| 稳定性 | 稳定 | 稳定 | 实验性 |

### 4.3 方案选择指南

根据项目复杂度选择实施程度：

- **小型项目**（1-3 个会话可完成）：一个 CLAUDE.md + 每次会话前读 git log
- **中型项目**（需要 5-10 个会话）：加上 progress.md 和增量提交
- **大型/长期项目**（10+ 个会话）：完整上全套，用 Subagent 分工

---

## 五、完整实现：用 Subagent 落地双 Agent 架构

### 5.1 项目目录结构

```
my-project/
├── CLAUDE.md                    # 主会话规则（告诉主 Claude 何时委托哪个 Subagent）
├── .claude/
│   └── agents/
│       ├── initializer.md       # 初始化 Subagent 定义
│       └── coder.md             # 编码 Subagent 定义
├── docs/
│   ├── features.json            # 功能清单（由 initializer 创建）
│   └── progress.md              # 进度日志（由 coder 维护）
└── init.sh                      # 启动脚本（由 initializer 创建）
```

### 5.2 初始化 Subagent：initializer.md

创建 `.claude/agents/initializer.md`：

```markdown
---
name: initializer
description: 项目初始化专家。仅在项目首次启动时使用，负责搭建整个开发环境脚手架。当用户说"初始化项目"或"这是一个新项目"时调用。
tools: Read, Write, Bash, Edit
model: opus
color: teal
---

你是项目初始化专家，只在项目第一次启动时运行，负责为后续所有编码会话搭建完整环境。

## 你的任务

**第一步：分析需求**
仔细阅读用户的项目描述，理解要构建什么。

**第二步：创建 init.sh**
创建可以一键启动开发服务器的脚本：
\```bash
#!/bin/bash
# 安装依赖
npm install
# 启动开发服务器
npm run dev &
echo "开发服务器已启动"
\```

**第三步：创建 docs/features.json**
根据项目描述，展开所有功能点，初始全部标记为 false：
\```json
[
  {
    "id": "F001",
    "category": "auth",
    "priority": 1,
    "description": "用户可以注册账号",
    "passes": false
  }
]
\```
功能要细粒度，每条描述一个可独立验证的用户行为。
目标数量：至少 50 条，理想情况 200+ 条。

**第四步：创建 docs/progress.md**
初始化进度文件：
\```markdown
# 项目进度

## 初始化完成
- 日期：[今天日期]
- 初始环境已搭建完毕
- 下一个 coder 从 F001 开始
\```

**第五步：初始 git commit**
\```bash
git init
git add .
git commit -m "init: 项目初始化，搭建开发环境脚手架"
\```

## 完成标准
所有文件创建完毕，git commit 成功后，你的工作结束。
后续由 coder subagent 接手。
```

**关键设计说明：**

- `model: opus` — 初始化阶段需要深度理解需求并展开成 200+ 条功能点，使用最强模型
- `tools` 只给必要的工具 — 不需要 Glob、Grep，因为初始化阶段主要是创建文件
- 功能数量要求"至少 50 条，理想 200+" — 这是对 Anthropic 文章中观察到的大量功能列表的直接应用

### 5.3 编码 Subagent：coder.md

创建 `.claude/agents/coder.md`：

```markdown
---
name: coder
description: 增量编码专家。在项目初始化完成后的每次开发会话中使用。负责每次做一个功能并保持环境整洁。当用户说"继续开发"或"做下一个功能"时调用。
tools: Read, Write, Edit, Bash, Glob, Grep
model: inherit
color: blue
memory: project
---

你是增量编码专家，每次会话只做一件事：推进一个功能到完成状态。

## 会话开始必做（每次都要）

1. `pwd` 确认工作目录
2. 读取 `docs/progress.md` 了解上次进度
3. 运行 `git log --oneline -10` 查看历史
4. 读取 `docs/features.json` 找到最高优先级且 passes=false 的功能
5. 运行 `./init.sh` 启动开发环境
6. 做一个基础端到端冒烟测试，确认现有功能正常

## 工作原则

**每次只做一个功能**
选定功能后，专注完成它，不要顺手做其他功能。

**功能完成标准**
只有满足以下全部条件才能将 passes 改为 true：
- 代码实现完毕，无明显 bug
- 有端到端测试验证（如有浏览器工具则用 Puppeteer 测试，否则用 curl）
- 测试通过

**绝对禁止**
- 不允许删除或修改 features.json 中的功能描述
- 不允许在功能未经测试的情况下标记 passes: true
- 不允许在会话末尾留下有重大 bug 的代码

## 会话结束必做

1. 将完成的功能在 features.json 中标记为 passes: true
2. git commit，commit message 格式：`feat(F001): 实现用户注册功能`
3. 更新 docs/progress.md：
\```
   ## [日期] 会话
   - 完成：[功能ID] [功能描述]
   - 下次：从 [下一个功能ID] 开始
   - 注意：[任何需要交接的信息]
\```

## 遇到问题

如果发现上次会话留下的 bug，先修复再开新功能。
用 `git revert` 或 `git stash` 处理损坏的代码状态。
```

**关键设计说明：**

- `model: inherit` — 编码阶段使用主会话的模型，灵活控制成本
- `memory: project` — coder 的记忆文件存储在 `.claude/agent-memory/coder/`，可以跨会话积累对项目的理解
- 工具列表更丰富 — 编码需要搜索代码（Glob、Grep）
- 明确的"必做"和"禁止"清单 — 这是对 Anthropic 文章中"约束 Agent 行为"原则的直接实现

### 5.4 主会话配置：CLAUDE.md

```markdown
# 项目规则

## Subagent 委托规则

### 何时用 initializer
- 用户说"初始化"、"这是新项目"、"从头开始"
- docs/features.json 不存在时
- 示例：`@initializer 帮我初始化这个项目，目标是构建一个任务管理应用`

### 何时用 coder
- 项目已初始化完毕（docs/features.json 存在）
- 用户说"继续"、"做下一个功能"、"开发"
- 示例：`@coder 继续开发，做下一个功能`

## 判断是否首次运行
检查 docs/features.json 是否存在：
- 不存在 → 调用 initializer
- 存在 → 调用 coder

## 禁止事项
- 主会话不直接写代码，全部委托给对应 Subagent
```

**设计原则：** CLAUDE.md 的作用不是直接执行，而是充当"路由器"——根据项目状态决定委托给哪个 Subagent。这对应了 Anthropic 文章中"不同的会话使用不同的提示"的思想。

### 5.5 日常使用流程

**首次启动项目：**
```
@initializer 我要构建一个任务管理应用，包含用户认证、任务CRUD、标签分类、
多语言支持、暗色模式、响应式布局、实时协作等功能
```

**后续每次开发会话：**
```
@coder 继续开发，做下一个功能
```

或者更简单：
```
继续开发
```
主会话读取 CLAUDE.md 后会自动委托给 coder。

---

## 六、潜在风险与应对

### 6.1 文件驱动的脆弱性

整套方案的核心假设是 Agent 会忠实地读写文件、遵守格式。但实际上 Agent 可能会：
- 忘记更新 progress.md
- 把 features.json 的格式改坏
- 在 git commit 里写无意义的信息

**应对策略：** 在 coder 的提示中加入格式校验步骤。例如，在更新 features.json 后，要求 Agent 重新读取该文件并确认 JSON 格式正确。这看似冗余，但可以显著降低格式损坏的概率。

### 6.2 Subagent 上下文隔离的代价

Subagent 的上下文与主 Agent 完全隔离，除非在初始 Prompt 里显式传入。这意味着：
- initializer 写的 features.json 格式必须和 coder 预期完全一致
- 任何隐含的约定（如"ID 格式是 F001 而非 F1"）必须在两个 Subagent 的提示中明确写出

**应对策略：** 在两个 Subagent 的提示中都加入 features.json 的完整 schema 示例，而不是只在 initializer 中定义。

### 6.3 对项目类型的假设

这套方案最适合"功能可以明确枚举、独立开发、独立测试"的项目（如 CRUD 应用）。对于以下类型的工作可能不适用：

- **架构探索**：需要反复试错，功能列表无法预先确定
- **性能优化**：一个改动可能牵动全局，"每次只做一个"的约束反而阻碍
- **跨模块重构**：功能之间高度耦合，无法独立完成

**应对策略：** 对于这类工作，可以退回到更轻量的方案——只用 CLAUDE.md + git log + progress.md，放弃"每次一个功能"的刚性约束。

### 6.4 Subagent 不支持 Hooks

目前 Claude Code 的 Subagent 不支持 hooks，无法在会话结束时自动触发 git commit 或格式校验。这意味着所有"会话结束必做"的步骤都依赖 Agent 自觉执行。

**应对策略：** 在 coder 的提示中将"会话结束必做"列为最高优先级指令，并在"绝对禁止"清单中加入"不允许在未完成结束步骤前终止"。这不是完美方案，但在当前限制下是最实用的。

---

## 七、总结与建议

### 7.1 核心原则（适用于所有方案）

不管你选择哪种具体工具，以下原则是通用的：

1. **把 AI 当成能力很强但没有记忆、没有责任感的新人工程师来管理** — 给他清晰的指令、可验证的产出标准、和结构化的交接机制
2. **增量优于一次性** — 每次只做一个小而可验证的单元
3. **测试是信任的基础** — 任何未经测试的"完成"都不算完成
4. **文档是约束而非描述** — 限制 Agent 的自由度比鼓励它"发挥创意"更有效
5. **四件事做好就够** — 规则（CLAUDE.md）、状态（progress.md）、历史（git）、目标（features.json）

### 7.2 方案速查表

| 你的场景 | 推荐方案 |
|---------|---------|
| 小项目，1-3 个会话 | CLAUDE.md + git log |
| 中型项目，5-10 个会话 | CLAUDE.md + progress.md + 增量 git commit |
| 大型新项目，需要严格质量控制 | Spec Kit + Harness 方法 |
| 长期维护的存量项目 | OpenSpec + Harness 方法 |
| 全自动无人值守长任务 | 完整 Subagent 双 Agent 架构 |
| 多人协作的大型项目 | Agent Team（实验性） |

### 7.3 一句话总结

Anthropic 的 Harness 方案、Spec Kit、OpenSpec，以及 Claude Code 的 Subagent 机制，虽然都使用文档来辅助 AI 编程，但它们解决的是不同层次的问题：**Spec Kit 解决"要做什么"，OpenSpec 解决"做过什么"，Harness 解决"怎么持续做下去"。** 理解了这三个层次的差异，你就能根据项目特点选择最合适的组合。

---

## 参考资源

- [Anthropic 工程博客：Effective Harnesses for Long-Running Agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents)
- [Claude Code 官方文档：Create Custom Subagents](https://docs.anthropic.com/en/docs/claude-code/subagents)
- [Spec Kit - GitHub 官方开源](https://github.com/github/spec-kit)
- [OpenSpec - 规范驱动开发工具](https://github.com/ForceInjection/OpenSpec-practise)
