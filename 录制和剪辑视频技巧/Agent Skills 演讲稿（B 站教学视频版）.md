
## 第1页：开场 - Agent Skills：AI 编程的新范式
大家好，我今天准备分5个点，全面深入的梳理一遍agents的概念。
agent skill 为什么这么值得讲 来源于 我昨天看到的一片文章“

---

**第一张图（各模型加Skills前后对比）：**

> "不管你用哪个AI，加上skill之后得分都涨了，涨幅在17%到30%之间。其中Claude Code Opus 4.5涨得最猛，将近30%。"

---

**第二张图（小模型+Skills vs 大模型）：**

> "这张图是最有意思的结论——**最便宜的Haiku加上skill（27.7分），直接打败了不带文档的Opus 4.5（22分）**。意思就是：与其花大钱用最强的模型，不如给便宜的模型配一份好skill，效果反而更好、更省钱。"

---

**一句话总结两张图：**

> "第一张告诉你'加文档都有效'，第二张告诉你'加了好文档，小模型能打大模型'。"
有人发现，提前给AI一份结构化的"技能文档"（就像说明书），可以大幅提升它的完成率。这篇文章做了一个系统性的测试，覆盖86个真实任务，结论是：**文档要简洁、要有可运行的代码示例，2~3份刚刚好，给多了反而干扰AI**。更有意思的是，一个小模型配上好的文档，能打败一个没有文档的大模型——意味着你不一定要花大钱用最强的模型。



今天，我希望通过这次讲解，让你真正理解：

1. Skills 到底解决了什么问题？
    
2. 它的技术架构是怎样的？
    
3. 如何在实际项目中使用？
    
4. 它和其他技术（MCP、Workflow、SubAgent）是什么关系？
5. skill有哪些设计模式
    

---

## 第2页：Prompt vs claude.md vs Skills

首先，我们需要厘清三个经常被混淆的概念：**Prompt、claude.md、Skills**。

理解这三者的区别，是理解 Skills 的基础。

### 第一个概念：Prompt

**Prompt** 就是一次性的提示词。

你打开 ChatGPT 或 Claude，输入"帮我写个排序算法"，这就是一个 Prompt。

**特点**：

- ✅ 简单直接，即发即用
    
- ❌ **不可复用**：下次还要重新写
    
- ❌ **不可共享**：无法在项目或团队间复用
    
- ❌ **无法版本管理**：混在对话历史里，很难追踪
    

**适用场景**：一次性问答、快速实验、简单任务。

### 第二个概念：claude.md

**claude.md** 是什么？

它是 Claude Code 的项目级配置文件，本质上也是 Prompt，但被持久化成了文件。

你通过 `/init` 命令创建它，用来定义：

- 项目使用的技术栈（React、Python、Go）
    
- 代码风格约定（命名规则、文件结构）
    
- 架构模式（MVC、微服务、单体）
    

**特点**：

- ✅ 项目级配置，一次配置全局生效
    
- ✅ 可以版本管理（提交到 Git）
    
- ❌ **仍然是 Prompt 本质**：一次性全部加载
    
- ❌ **项目级作用域**：无法跨项目复用
    
- ❌ **没有渐进式加载**：无论用不用，全部内容都发给 AI
    

**关键理解**：**claude.md 属于 Prompt 的一种**，只是它被持久化了，作用域是项目级别。

你可以把它理解为"项目级别的系统提示词"。

### 第三个概念：Skills

**Skills** 是什么？

它是一个**标准化的技能包**，用文件夹组织，包含三层结构：元数据、指令、资源。

**核心特点**：

- ✅ **文件夹组织**：可以有多个文件（SKILL.md + 资源文件）
    
- ✅ **渐进式加载**：先发元数据，AI 需要时再加载完整内容
    
- ✅ **跨项目复用**：一次开发，到处使用
    
- ✅ **可组合**：可以同时激活多个 Skills
    
- ✅ **标准化格式**：所有平台遵循同一规范
    

**举个类比**：

| 概念 | 类比 | 作用域 | 加载方式 |

|------|------|--------|----------|

| Prompt | 临时命令 | 单次对话 | 立即发送 |

| claude.md | 项目配置文件 | 单个项目 | 启动时加载 |

| Skills | 函数库/组件库 | 跨项目 | 按需加载 |

**为什么说"Skills ≠ Prompt"？**

因为：

- Prompt 是"告诉 AI 做什么"
    
- Skills 是"告诉 AI 怎么做，并提供所需资源"
    

Skills 包含了 Prompt（SKILL.md），但不仅仅是 Prompt——它是一个**完整的可执行单元**。

---

## 第3页：三层架构

现在深入 Skills 的技术架构：**三层结构设计**。

为什么需要三层？因为每一层解决不同的问题。

### 第一层：元数据层（Metadata Layer）

**作用**：回答"什么时候用这个 skill"
    

**工作流程**
### 第二层：指令层（Instruction Layer）

**作用**：回答"怎么做这个任务"

这就是 SKILL.md 文件的主体，包含完整的 SOP（标准操作流程）。

**价值**：**流程标准化**。AI 不需要"猜测"怎么做，每一步都有明确指导。 就比如 之前我开发生成ppt的skill 和 直接叫ai 从资源文件里面拿生成ppt的模版文件react 项目
### 第三层：资源层（Resource Layer）

**作用**：回答"用什么工具完成"

资源文件存储在 skill 文件夹中，可以包含：

- **代码示例**：`examples/translation.js`
    
- **配置模板**：`templates/config.json`
    
- **测试用例**：`tests/translation.test.js`
    
- **文档引用**：`docs/api.md`
    


**资源何时加载？**

只有当 AI 真正需要时才加载。比如：

**价值**：**按需提供上下文**。避免一次性加载所有资源，节省 Token。

**没有三层结构的话**：

- 要么把所有信息塞进一个 Prompt（浪费 Token）
    
- 要么分多次手动提供（效率低下）
    

---

## 第4页：渐进式披露

### 类比理解

渐进式披露就像：

**📚 买书**

传统方式：把整本书的内容印在封面上（显然不可能）

渐进式方式：

1. 先看目录和简介（元数据）
    
2. 判断感兴趣，再买全书（加载完整内容）
    
3. 阅读时按章节看，不需要一次性读完
    

现在讲 Skills 的**杀手锏特性**：渐进式披露（Progressive Disclosure）。

这是让 Skills 高效的核心机制。

### 什么是渐进式披露？

**传统 Prompt 方式**：

用户: 帮我生成一个 React PPT  
​  
    
​  
AI 思考过程:  
​  
1. 收到完整 Prompt（可能包含 5000 行文档）  
​  
2. 阅读所有内容（消耗大量 Token）  
​  
3. 开始执行...

**问题**：不管 AI 用不用得上，所有内容一次性发过去。

**Skills 渐进式方式**：

用户: 帮我生成一个 React PPT  
​  
    
​  
系统: 检测到 ppt-generator skill  
[发送元数据: 50 tokens]    
​  
AI: 看了元数据，判断"我需要这个 skill"  
请求: "加载完整 SKILL.md"  
​  
系统: [发送 SKILL.md: 500 tokens]  
​  
AI: 开始执行，执行到"选择模板"步骤  
​  
请求: "加载 templates/react.jsx"  
​  
系统: [发送模板文件: 200 tokens]  
​  
AI: 继续执行...


### 为什么渐进式披露重要？

**场景 1：多个 Skills 竞争**

用户说："优化这段代码的性能"

系统可能检测到 3 个相关 skills：

- `performance-optimizer`（通用性能优化）
    
- `database-tuner`（内存优化）
    
- `cache-strategist`（算法复杂度优化）
    

**传统方式**：3 个 skill 的全部内容都发给 AI = 15000 tokens

**渐进式方式**：

1. 只发送 3 个 skill 的元数据 = 150 tokens
    
2. AI 看了元数据，判断"这是数据库查询问题"
    
3. 只加载 `database-tuner` 的完整内容 = 500 tokens
    
4. **总计：650 tokens，节省 95%**
    

**场景 2：大型 Skill**

假设有个 `fullstack-developer` skill，包含：

- 前端开发指南（2000 tokens）
    
- 后端开发指南（2000 tokens）
    
- DevOps 指南（2000 tokens）
    
- 测试指南（1000 tokens）
    

**总计：7000 tokens**

但用户只需要"部署一个后端 API"：

**传统方式**：加载全部 7000 tokens

**渐进式方式**：

1. 元数据：50 tokens
    
2. AI 判断"需要后端 + DevOps"
    
3. 只加载相关部分：4000 tokens
    
4. **节省：43%**


### 价值总结

**对用户**：

- ✅ 更快的响应速度（只加载需要的）
    
- ✅ 更低的成本（省 token = 省钱）
    
- ✅ 更好的体验（AI 不会被无关信息干扰）
    

---

## 第5页：安装方式

理解了原理，现在看实际应用：**如何在不同平台使用 Skills**。


---

## 第6页：Claude Code 安装详解

以 **Claude Code** 为例，详细讲解三种安装方式。

### 方式一：/plugin 命令（最简单）

**优点**：

- ✅ 零配置，图形界面
    
- ✅ 自动处理依赖
    
- ✅ 可以查看 skill 详情和评分
    

**缺点**：

- ❌ 只能安装 Marketplace 里的 skill
    
- ❌ 无法安装自定义 skill
    

**适用场景**：新手、快速试用

### 方式二：直接下载（灵活）

**步骤**：

# 1. 从 GitHub 下载 skill  
​  
git clone https://github.com/username/my-skill.git  
​  
    
​  
# 2. 复制到 Claude Code skills 目录  
​  
cp -r my-skill ~/.claude/skills/  
​
    
​  
# 3. 重启 Claude Code

**Skills 目录结构**：

~/.claude/skills/  
​  
├── blog-translator/  
​  
│ ├── SKILL.md  
​  
│ ├── examples/  
​  
│ └── tests/  
​  
├── ppt-generator/  
​  
│ ├── SKILL.md  
​  
│ └── templates/  
​  
└── my-custom-skill/  
​  
└── SKILL.md

**优点**：

- ✅ 可以安装任何 skill（包括自己开发的）
    
- ✅ 完全控制
    

**缺点**：

- ❌ 需要手动管理更新
    
- ❌ 需要了解文件系统
    


### 方式三：npx skills（推荐）

**这是我最推荐的方式**，因为它提供了专业的 CLI 工具。

**安装**：

# npx 会自动下载最新版本  
npx skills --help
**核心命令**：
# 查看所有可用 skill   
npx skills list  
# 搜索 skill  
npx skills search "blog" 
# 安装 skill  
npx skills install blog-translator  
# 查看已安装的 skill  
npx skills list --installed  
    
​  # 更新 skill  
​  
npx skills update blog-translator  
​ 

**优点**：

- ✅ 集中管理所有 skill
    
- ✅ 自动更新机制
    
- ✅ 版本控制
    
- ✅ 可以搜索和发现
    

**缺点**：

- ❌ 需要熟悉命令行
    

**适用场景**：日常开发、专业用户

# 1. `npx skills` 安装的技能
**属于「系统级本地 Agent 技能」**

- 生效范围：
    
    - ✅ Claude Code 桌面编辑器
        
    - ✅ `claude` 命令行（CLI）
        
    - ✅ 未来其他支持 Agent Protocol 的本地 AI 工具
        
- 特点：**跨工具、跨编辑器、全局生效**

# 2. Claude Code 里 `/plugin` 安装的技能

**属于「Claude Code 编辑器专属插件」**

- 生效范围：
    
    - ✅ **只在 Claude Code 内部生效**
        
    - ❌ 命令行 `claude` 里看不到
        
    - ❌ 其他编辑器 / AI 工具里看不到
        
- 特点：**编辑器绑定，不通用**
    

---

# 一句话终极结论

- **`npx skills` 装的：本地 AI 全家通用**
    
- **`/plugin` 装的：只给 Claude Code 自己用**
    

所以你想一套技能到处用，就用 `npx skills`；

只想在 Claude Code 编辑器里用，就用 `/plugin`。

### 实战演示：安装 slides-generator

让我演示如何安装我开发的 slides-generator skill：


# 第 9 页演讲稿：Skill 的五种设计模式

  

前面我们讲了 Skills 是什么、怎么装、跟其他概念怎么区分。但有一个问题一直没正面回答：  

Skill 的内部逻辑到底该怎么设计？

这个问题很重要，因为规范只告诉你怎么打包——SKILL.md 放这里，references 放那里——但它没告诉你，里面的内容该怎么组织。

这就像有人给了你一个标准的文件夹模板，但没告诉你这个文件夹里到底该写什么。

Google Cloud Tech 最近发了一篇研究，作者调研了 Anthropic、Vercel、Google 内部的各种 Skill，总结出了五种反复出现的设计模式。这一页就把这五种模式讲清楚。
  

## 第一种：Tool Wrapper，工具包装器


这个最简单，也最常用。它的核心思路是：与其把某个库的 API 文档硬编码到系统提示词里，不如打成一个 Skill。Agent 只在真正需要的时候才加载。

比如 `api-expert` 这个 Skill，它封装了 FastAPI 的最佳实践。平时 Agent 不会主动去读它，只有当你开始写 FastAPI 相关代码、或者提交了一段 API 代码需要审阅的时候，它才会被触发，加载 `conventions.md` 里面的编码规范。

这就好比一本工具书，平时放书架上不占桌面，需要翻的时候才拿下来。
  

## 第二种：Generator，生成器 

如果你发现 Agent 每次生成的文档结构都不一样——一会儿有目录，一会儿没目录，一会儿标题格式变了——那 Generator 就是解决这个问题的。


它用两样东西保证输出一致性：`assets/` 里放输出模板，`references/` 里放风格指南。Skill 本身就像一个项目经理，告诉 Agent 先加载模板，再读风格指南，问用户要缺失的变量，最后按模板填充。

比如 `slides-generator` 这个 Skill，它加载 React PPT 模板和配色方案，问你主题、页数、受众，然后产出一份结构完全一致的幻灯片项目。  

没有 Generator 的时候，Agent 生成文档就像手写作文，每次格式随缘。有了 Generator，就变成填表，该有的部分一个不少。

---

  

## 第三种：Reviewer，审阅者


这个模式的核心洞察是：检查什么和怎么检查，应该分开。

不要把所有代码异味都写在一个超长的提示词里，而是把评分标准存成一份独立的 `review-checklist.md`。Agent 审阅代码的时候加载这个清单，逐条打分，按 error、warning、info 三个级别分组输出
这样做最大的好处是：换一份清单，同一个 Skill 就变成完全不同的东西。

比如 `code-reviewer` 这个 Skill，把 Python 风格检查清单换成 OWASP 安全检查清单，它立刻从一个代码质量审计工具变成安全漏洞扫描器，底层的 Skill 基础设施完全不用改。


## 第四种：Inversion，反转模式
  

这个模式特别有意思，因为它颠覆了 Agent 和用户之间的角色关系。

正常情况是用户说、Agent 做。但 Inversion 让 Agent 变成采访者——先问你，听完再动手
比如 `project-planner` 这个 Skill，它会分阶段提问：

- 阶段一问问题：解决什么问题、用户是谁、预期规模

- 阶段二问约束：部署环境、技术栈、不可协商的要求

- 全部回答完之后，才合成最终的项目计划

关键是，它有明确的关卡指令："在完成所有阶段之前，不要开始构建或设计。
这就像去医院看病，你不想医生还没听完症状就开药吧？先把病史问清楚了，再对症下药。



## 第五种：Pipeline，流水线

最后一种模式，适合那种"绝对不能跳步"的场景。

Pipeline 用严格的顺序步骤和强制检查点，确保 Agent 不会偷懒。每一步都有明确的门控条件，上一步没通过确认，就不许进下一步

比如 `doc-pipeline` 这个 Skill，生成 API 文档分四步：  

1. 解析代码，盘点所有公共函数

2. 生成 docstring，每条都要等用户确认

3. 确认通过后，组装成完整文档

4. 最后做质量检查
注意第二步里那个"等用户确认"。Agent 被明确禁止在没有用户批准的情况下就往下跑。这就是 Pipeline 的精髓——不是 Agent 想怎么来就怎么来，而是必须按规矩走完全程。

  

---

  

## 总结：模式可组合

  

最后说一点，这五种模式不是互斥的。

  

它们可以组合。Pipeline 的最后一步可以是一个 Reviewer 来检查自己的工作。Generator 可以在最前面先用 Inversion 把需要的变量收集齐。得益于渐进式披露，Agent 只在运行时为它实际用到的模式消耗 token。

  

所以别再把所有逻辑塞进一个又长又脆弱的系统提示词了。拆开，用对模式，构建真正靠谱的 Agent。

## 第10页：Skills vs MCP vs SubAgent
### 类比总结

用软件架构类比：

| AI 概念 | 软件概念 | 职责 |

|---------|---------|------|

| **MCP** | 数据访问层（DAL） | 统一数据访问 |

| **SubAgent** | 调度器 / Orchestrator | 任务分解和调度 |

| **Skills** | 业务逻辑层 / Service Layer | 业务流程和规则 |

现在讲最后，也是最容易混淆的一组对比：Skills、MCP、SubAgent。

### 三者的定位

首先明确：这三者解决**完全不同的问题**。

| 技术 | 解决的问题 | 技术层级 |

|------|-----------|---------|

| **MCP** | 数据访问 | 数据层 |

| **SubAgent** | 任务分解 | 调度层 |

| **Skills** | 流程执行 | 执行层 |
### 三层协作

**完整的 Agent 系统**：

┌─────────────────────────────────────┐  
​  
│ 用户请求 │  
​  
│ "构建一个完整的 Web 应用" │  
​  
└──────────────┬──────────────────────┘  
​  
│  
​  
↓  
​  
┌─────────────────────────────────────┐  
​  
│ SubAgent（任务分解层） │  
​  
│ 分解为: 数据库 + 后端 + 前端 │  
​  
└──────────────┬──────────────────────┘  
​  
│  
​  
┌──────┴──────┐  
​  
↓ ↓  
​  
┌──────────────┐ ┌──────────────┐  
​  
│ 后端 Agent │ │ 前端 Agent │  
​  
└──────┬───────┘ └──────┬───────┘  
​  
│ │  
​  
↓ ↓  
​  
┌──────────────┐ ┌──────────────┐  
​  
│ MCP（数据层） │ │ Skills │  
​  
│ - 读取数据库 │ │ - 如何构建 │  
​  
│ - 调用 API │ │ - 最佳实践 │  
​  
└──────────────┘ └──────────────┘

**完整流程示例**：

用户: "构建一个电商网站"  
​  
    
​  
SubAgent 分解:  
​  
- DatabaseAgent: 设计数据库  
​  
- BackendAgent: 构建 API  
​  
- FrontendAgent: 构建界面  
​  
- TestAgent: 编写测试  
​  
    
​  
DatabaseAgent 执行:  
​  
1. 通过 MCP 读取现有数据  
​  
2. 使用 database-designer Skill 设计表结构  
​  
3. 通过 MCP 执行 SQL 创建表  
​  
    
​  
BackendAgent 执行:  
​  
4. 使用 rest-api-generator Skill  
​  
5. 通过 MCP 读取数据库 schema  
​  
6. 生成 API 代码  
​  
    
​  
FrontendAgent 执行:  
​  
7. 使用 react-app-generator Skill  
​  
8. 通过 MCP 调用 Backend API  
​  
9. 生成前端代码



### 实际使用建议

**1. 需要访问数据？用 MCP**

# 通过 MCP 读取数据库  
​  
data = await mcp_client.read("postgresql://db/users")

**2. 需要分解任务？用 SubAgent**

# 分解为多个子任务  
​  
subagents = agent.create_subagents([  
​  
DatabaseDesigner(),  
​  
BackendDeveloper()  
​  
])


    
---

## 第11页：MCP 图解 - m×n 问题

现在用图详细说明 MCP 解决的问题。

### 问题的本质：连接器爆炸

**场景设定**：

你有：

- 3 个 AI 模型（Claude、GPT-4、Gemini）
    
- 4 个数据源（PostgreSQL、Redis、S3、GitHub）
    

**传统方式**：每个模型都要为每个数据源写连接器

需要的连接器数量 = 模型数 × 数据源数  
​  
= 3 × 4  
​  
= 12 个连接器

**具体实现**：

Claude:  
​  
├─ postgresql_connector.py  
​  
├─ redis_connector.py  
​  
├─ s3_connector.py  
​  
└─ github_connector.py  
​  
    
​  
GPT-4:  
​  
├─ postgresql_connector.py  
​  
├─ redis_connector.py  
​  
├─ s3_connector.py  
​  
└─ github_connector.py  
​  
    
​  
Gemini:  
​  
├─ postgresql_connector.py  
​  
├─ redis_connector.py  
​  
├─ s3_connector.py  
​  
└─ github_connector.py  
​  
  
**问题**：

- 💰 **开发成本高**：每个连接器都要开发和维护
    
- 🐛 **维护困难**：数据源 API 变更，要更新多个连接器
    
- 📈 **扩展性差**：新增模型或数据源，连接器数激增
    

**规模增长**：

如果模型数增加到 5 个，数据源增加到 10 个：

连接器数 = 5 × 10 = 50 个！

这就是 **m×n 问题**。

### MCP 的解决方案：协议统一

**MCP 方式**：模型和数据源之间用统一协议

需要的组件 = MCP Server 数 + MCP Client 数  
​  
= 数据源数 + 模型数  
​  
= 4 + 3  
​  
= 7 个组件

**具体实现**：

MCP Servers (数据源侧):  
​  
├─ postgresql-mcp-server  
​  
├─ redis-mcp-server  
​  
├─ s3-mcp-server  
​  
└─ github-mcp-server  
​  
    
​  
MCP Clients (模型侧):  
​  
├─ claude-mcp-client  
​  
├─ gpt4-mcp-client  
​  
└─ gemini-mcp-client  
​  
    
​  
总计: 7 个组件

**优势**：

- ✅ **开发成本低**：只需要 7 个组件，不是 12 个
    
- ✅ **维护简单**：数据源变更，只更新对应的 Server
    
- ✅ **扩展性好**：新增模型或数据源，只增加 1 个组件
    

**规模增长**：

如果模型数增加到 5 个，数据源增加到 10 个：

组件数 = 10 + 5 = 15 个（不是 50 个！）  
​  
    
​  
节省比例 = (50 - 15) / 50 = 70%

