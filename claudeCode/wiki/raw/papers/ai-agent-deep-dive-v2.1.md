Xiao Tan AI
Xiao Tan AI
Claude Code
源码架构深度解析V2.1
从4756 个文件里读懂Agent 系统工程
Xiao Tan
X (Twitter):
x.com/tvytlx
公众号:
Xiao Tan AI
小红书:
tvytlx
抖音:
tvytlx
邮箱:
tvytlx@gmail.com
April 4, 2026
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
Contents
1
全局视角：CLI 工具vs Agent Operating System
5
1.1
你在看什么. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
5
1.2
代码库规模. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
5
1.3
入口层暴露的设计意图. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
6
1.4
命令系统不是装饰品. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
6
2
引擎：主循环与Prompt 编排
6
2.1
一个请求怎么跑起来的. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
6
2.2
query.ts：1729 行的状态机. . . . . . . . . . . . . . . . . . . . . . . . . . . . .
7
2.3
Streaming Tool Execution：边收边跑
. . . . . . . . . . . . . . . . . . . . . .
8
2.4
Prompt 组装：一台精密的拼装机器
. . . . . . . . . . . . . . . . . . . . . . .
8
2.5
Prompt Cache 经济学. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
9
2.6
行为规范：怎么让AI 工程师不乱来
. . . . . . . . . . . . . . . . . . . . . . .
9
3
工具系统：42 个工具和一条治理流水线
10
3.1
Tool 接口设计. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
10
3.2
42 个工具的分类. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
10
3.3
工具执行Pipeline
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
11
4
多Agent 体系：分工和调度
12
4.1
为什么需要多个Agent . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
12
4.2
Explore Agent：裁剪出来的只读专家. . . . . . . . . . . . . . . . . . . . . . .
12
4.3
Verification Agent：整个系统里最狠的prompt
. . . . . . . . . . . . . . . . .
13
4.4
AgentTool.tsx：调度总控
. . . . . . . . . . . . . . . . . . . . . . . . . . . . .
13
4.5
Fork path 的cache 优化. . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
14
4.6
runAgent.ts：子Agent 的完整运行时
. . . . . . . . . . . . . . . . . . . . . .
14
4.7
任务系统
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
15
5
安全层：权限、Hook 和三层防护网
15
5.1
权限系统概览. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
15
5.2
Hook 系统：不只是事件钩子
. . . . . . . . . . . . . . . . . . . . . . . . . . .
15
5.3
resolveHookPermissionDecision：安全的关键粘合层. . . . . . . . . . . . . . .
16
5.4
三层防护网. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
16
6
生态：Skill、Plugin、MCP
17
6.1
Skill：带元数据的workflow package . . . . . . . . . . . . . . . . . . . . . . .
17
6.2
Plugin：模型行为层面的扩展. . . . . . . . . . . . . . . . . . . . . . . . . . .
17
2
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
6.3
MCP：工具桥+ 行为说明注入. . . . . . . . . . . . . . . . . . . . . . . . . .
17
6.4
生态的关键：模型“感知到” 自己的能力. . . . . . . . . . . . . . . . . . . .
18
7
上下文经济学：Token 就是预算
18
7.1
四道压缩机制. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
18
7.2
Reactive Compact：API 413 的兜底. . . . . . . . . . . . . . . . . . . . . . .
18
7.3
Token Budget . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
18
7.4
其他上下文优化. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
18
8
记忆系统：跨会话的知识持久化
19
8.1
记忆该存什么. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
19
8.2
两条流水线：增量写入+ 周期整理. . . . . . . . . . . . . . . . . . . . . . . .
19
8.3
召回：用便宜模型做筛选
. . . . . . . . . . . . . . . . . . . . . . . . . . . . .
20
8.4
新鲜度：把时间问题变成数据问题
. . . . . . . . . . . . . . . . . . . . . . . .
20
8.5
Session Memory 复用为Compact 数据源
. . . . . . . . . . . . . . . . . . . .
20
8.6
安全：记忆路径不可信. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
20
9
产品化：从prototype 到product
20
9.1
生命周期管理. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
20
9.2
Bridge 系统. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
21
9.3
State 管理. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
21
9.4
UI 层
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
21
9.5
Telemetry . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
21
10 从源码里提炼出的设计原则
21
10.1 原则1：不信任模型的自觉性. . . . . . . . . . . . . . . . . . . . . . . . . . .
21
10.2 原则2：把角色拆开
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
22
10.3 原则3：工具调用要有治理
. . . . . . . . . . . . . . . . . . . . . . . . . . . .
22
10.4 原则4：上下文是预算. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
22
10.5 原则5：安全层要互不绕过
. . . . . . . . . . . . . . . . . . . . . . . . . . . .
22
10.6 原则6：生态的关键是模型感知. . . . . . . . . . . . . . . . . . . . . . . . . .
22
10.7 原则7：产品化在于处理第二天. . . . . . . . . . . . . . . . . . . . . . . . . .
22
11 附录：核心文件索引
22
11.1 入口与主循环. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
23
11.2 Prompt 系统
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
23
11.3 工具执行
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
23
11.4 Agent 系统
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
23
11.5 权限与安全. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
23
11.6 生态扩展
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
24
3
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
11.7 上下文管理. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
24
11.8 记忆系统
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
24
4
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
1
全局视角：CLI 工具vs Agent Operating System
1.1
你在看什么
这份报告的素材，来自Claude Code 的npm 包。包里有一个cli.js.map 文件，里面的
sourcesContent 字段存着完整的TypeScript 源码。把它提取出来，你会得到将近4756 个
文件。
这个数字本身就说明了很多。市面上大部分开源coding agent，你打开src/ 目录，会看到
一个main 文件、一个prompt 文件、几个tool 文件、一个utils。Claude Code 的src/
顶层有超过50 个模块目录。
1.2
代码库规模
先看几个数字，有个直观感受：
模块
文件数
utils/
564
components/
389
commands/
207
tools/
184
services/
130
hooks/
104
ink/ (TUI 框架)
96
bridge/ (远程/IDE 集成)
31
skills/
20
tasks/
12
关键文件的行数也很有说服力：
文件
行数
main.tsx
4,683
toolExecution.ts
1,745
query.ts (主循环)
1,729
AgentTool.tsx
1,397
QueryEngine.ts
1,295
runAgent.ts
973
prompts.ts
914
Tool.ts (工具基类)
792
5
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
1.3
入口层暴露的设计意图
Claude Code 有多个入口：cli.tsx、init.ts、mcp.ts、sdk/。同一个agent 运行时，能服
务CLI 终端、MCP 协议、SDK 调用、IDE 插件。这就是平台化设计。
cli.tsx 本身值得看一眼。它不是简单地加载main.tsx 然后跑。它有一套fast-path 分发
逻辑：
• --version：零模块加载，直接打印版本号退出
• remote-control：走bridge 模式，不进主REPL
• daemon：走长驻进程模式
• ps / logs / attach / kill：走后台会话管理
• --worktree --tmux：直接exec 进tmux，不加载完整CLI
只有没命中任何fast-path 的时候，才会加载main.tsx。而且所有import 都是dynamic
import，按需加载。
为什么这很重要
这不是过度设计。当你的CLI 工具每天被上百万次调用的时候，--version 的响应速
度直接影响用户体验和CI 流水线性能。把“不需要加载整个运行时” 的场景全部用
fast-path 拦截，是产品化思维的体现。
1.4
命令系统不是装饰品
src/commands/ 下有101 个命令。从/mcp、/memory、/permissions、/hooks、/plugin、
/skills、/tasks、/plan、/review、/agents，到/compact、/doctor、/bridge、/teleport。
这些命令不只是快捷操作。命令系统统一加载plugin commands、skill commands、bundled
skills、动态skills。所以命令系统本身就是用户跟系统运行时交互的控制面，也是生态的入
口。
2
引擎：主循环与Prompt 编排
这一节是整份报告的地基。Claude Code 的一切能力，最终都要通过主循环跑出来，通过
prompt 告诉模型该做什么。
2.1
一个请求怎么跑起来的
从cli.tsx 到最终模型响应，链路大概是这样：
1. cli.tsx 分发到main.tsx
6
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
2. main.tsx 初始化状态、注册工具、构造ToolUseContext
3. 用户输入进入query() 函数
4. query() 进入queryLoop()，这是一个while(true) 主循环
5. 每次迭代：压缩上下文→组装system prompt →调用模型API →处理工具调用→
继续或退出
2.2
query.ts：1729 行的状态机
query.ts 是整个系统的心脏。它是一个async generator，内部是while(true) 循环，通过
state 对象在迭代之间传递状态。
每次循环迭代做的事情，按顺序来：
1. 上下文预处理：snip compact →micro compact →context collapse →auto compact。
四道压缩机制依次执行，目的是在有限的上下文窗口里装最有用的信息。
2. Token 预算检查：如果auto compact 关了，检查是否快撞到硬限制。
3. 调用模型API：把消息、system prompt、工具定义发给模型。
4. 流式处理响应：模型的输出是流式的，边收边处理。如果有tool_use block，可以立刻
开始执行工具（streaming tool execution）。
5. 错误恢复：prompt 太长？试context collapse drain，再试reactive compact。输出token
超限？注入恢复消息让模型继续。模型降级？切fallback model。
6. Stop hooks：模型停止输出后，运行stop hooks，决定要不要让模型继续。
7. Token budget：如果有token 预算，检查是否该继续。
8. 工具执行：批量执行所有工具调用，通过runTools() 或StreamingToolExecutor。
9. 附件注入：工具执行完后，注入memory attachments、skill discovery、queued commands。
10. 下一轮：把结果组装成新的消息列表，回到循环开头。
为什么query.ts 用状态机取代了递归
早期版本的query 是递归调用自身。但递归在长会话里会爆栈。现在改成了
while(true) + state 对象的设计，每次continue 就是一个state transition。代码
里有9 个不同的continue 点，每个对应一种“为什么要再跑一轮” 的原因：下一轮工
具调用（next_turn）、reactive compact 重试、max output tokens 恢复、stop hook 阻
断、token budget 继续，等等。
7
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
2.3
Streaming Tool Execution：边收边跑
传统做法是等模型完整输出，收齐所有tool_use block，再一起执行。Claude Code 做了一
个优化：StreamingToolExecutor。模型还在输出的时候，已经完成的tool_use block 就开
始执行了。
这对用户体验的影响很大。一次turn 里如果有5 个工具调用，传统做法要等模型输出完
（可能5-30 秒），然后串行或并行执行工具。streaming 模式下，第一个工具在模型还在生成
第二个tool_use 的时候就已经跑完了。
2.4
Prompt 组装：一台精密的拼装机器
prompts.ts 里的getSystemPrompt() 返回的是一个字符串数组，每个元素对应一个section。
整个prompt 分成两大块：
静态部分（可缓存）：
• 身份定位（getSimpleIntroSection）
• 系统运行规范（getSimpleSystemSection）
• 做任务的行为规范（getSimpleDoingTasksSection）
• 风险动作规范（getActionsSection）
• 工具使用语法（getUsingYourToolsSection）
• 语气风格（getSimpleToneAndStyleSection）
• 输出效率（getOutputEfficiencySection）
动态部分（按会话状态注入）：
• Session guidance（当前启用了哪些工具，影响行为指引）
• Memory（CLAUDE.md 内容）
• 环境信息（OS、shell、cwd、模型名称）
• 语言偏好、输出风格
• MCP server instructions
• Function result clearing 说明
• Token budget 说明
中间用一个SYSTEM_PROMPT_DYNAMIC_BOUNDARY 标记隔开。
8
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
2.5
Prompt Cache 经济学
SYSTEM_PROMPT_DYNAMIC_BOUNDARY 这个标记的存在，说明Anthropic 在管理system prompt
的时候已经在考虑成本了。
原理是这样的：API 层可以对system prompt 做前缀缓存。如果两次请求的system prompt
前缀完全一样（字节级一致），第二次就可以跳过对前缀部分的处理。所以把不变的内容放
前面，会变的放后面，缓存命中率就上去了。
源码注释里写得很直白：不要随意修改boundary 之前的内容，否则会破坏缓存。
Prompt Section Registry
动态部分的section 不是每次都重新计算的。systemPromptSections.ts 里有一个
section registry，用systemPromptSection() 创建的section 会被缓存，直到/clear
或/compact。只有用DANGEROUS_uncachedSystemPromptSection() 创建的才会每次
重算。MCP instructions 就是用的DANGEROUS 版本，因为MCP server 可能在两个
turn 之间连接或断开。
2.6
行为规范：怎么让AI 工程师不乱来
getSimpleDoingTasksSection() 这个函数可能是整个prompt 里最有价值的部分。它做的
事情就是告诉模型：什么该做，什么不该做。
看看它具体写了什么：
• 不要加用户没要求的功能
• 不要过度抽象，三行重复代码好过一个不成熟的抽象
• 不要给你没改的代码加注释和文档字符串
• 不要做不必要的错误处理和兜底逻辑
• 不要设计面向未来的抽象
• 先读代码再改代码
• 不要轻易建新文件
• 不要给时间估计
• 方法失败了先诊断，不要盲目重试，也不要一次失败就放弃
• 结果要如实汇报，没跑过的不要说跑过了
用过其他coding agent 的人应该都遇到过这些问题：你让它改个bug，它顺手重构了半个文
件；你让它加一个功能，它加了三层抽象和五个你没要的错误处理。
这些问题的根源在于模型的行为没有被约束。Claude Code 的做法是把行为规范写成制度，
9
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
不依赖模型临场发挥。
3
工具系统：42 个工具和一条治理流水线
3.1
Tool 接口设计
Tool.ts 定义了一个工具接口。这不是一个简单的“函数名+ 输入+ 输出”的结构。一个
完整的Tool 有这些关键方法：
• call()：执行工具
• inputSchema：Zod schema，做输入校验
• validateInput()：更精细的输入校验
• checkPermissions()：工具级别的权限检查
• preparePermissionMatcher()：为Hook 模式匹配做预处理
• isReadOnly()：是否只读
• isDestructive()：是否有破坏性
• isConcurrencySafe()：是否可以并发执行
• prompt()：动态生成这个工具的prompt 描述
• backfillObservableInput()：在SDK stream 和transcript 里补充可观测字段
• toAutoClassifierInput()：给安全分类器的紧凑表示
还有6 个以上的render 方法，分别处理工具调用的展示、进度、结果、错误、拒绝、分组
等UI 场景。
buildTool() 是工厂函数，提供fail-closed 的默认值。比如isConcurrencySafe 默认false
（假设不安全），isReadOnly 默认false（假设会写），checkPermissions 默认allow（交给通
用权限系统处理）。
fail-closed 默认值
这个选择很有意思。新写一个工具的时候，如果忘了声明并发安全性，系统会默认它不
安全，串行执行。忘了声明只读，系统会默认它会写，走更严格的权限检查。这种“忘
了就严格”的设计，避免了一个很常见的问题：某个工具忘了配置，结果在没有权限检
查的情况下执行了危险操作。
3.2
42 个工具的分类
源码里一共有42 个工具目录，36 个有独立的prompt.ts。按功能大致可以分成这几类：
10
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
文件操作：FileRead、FileEdit、FileWrite、GlobTool、GrepTool、NotebookEdit
Shell 执行：BashTool、PowerShellTool
Agent 调度：AgentTool、TaskCreate/Get/List/Stop/Update/Output
MCP 集成：MCPTool、ListMcpResources、ReadMcpResource、McpAuth
Web 能力：WebSearch、WebFetch
用户交互：AskUserQuestion、SendMessage
模式切换：EnterPlanMode、ExitPlanMode、EnterWorktree、ExitWorktree
其他：SkillTool、SleepTool、TodoWrite、Config、ToolSearch、Brief、ScheduleCron、Re-
moteTrigger
每个工具都有自己的prompt.ts，定义了这个工具在system prompt 里的描述。这些描述会
通过prompt() 方法动态生成，根据当前可用的工具集和权限模式调整内容。
3.3
工具执行Pipeline
当模型决定调用一个工具的时候，toolExecution.ts 里有一条完整的执行流水线。不是
“模型说调就调” 。
1. 找工具：通过名字或别名（alias）找到对应的Tool 对象
2. 解析MCP 元数据：如果是MCP 工具，提取server 信息
3. Zod schema 校验：用输入schema 做第一道校验，挡住乱传参数
4. validateInput()：工具自己的细粒度校验
5. Speculative classifier：如果是BashTool，启动一个预测性分类器，在权限决策之前
就开始分析命令的风险等级
6. PreToolUse hooks：运行所有注册的pre-hook
7. 解析Hook 权限结果：Hook 可能返回allow、ask、deny，也可能修改输入
8. 走权限决策：综合Hook 结果、规则配置、用户交互，做出最终允许/拒绝决策
9. 修正输入：如果权限决策或Hook 修改了输入，用修改后的版本
10. 执行tool.call()：真正跑工具
11. 记录analytics / tracing / OTel：遥测和可观测性
12. PostToolUse hooks：成功后的post-hook
13. 处理结果：结构化输出、tool_result block 构建
14. PostToolUseFailure hooks：如果失败了，跑失败hook
11
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
Speculative Classifier
BashTool 有一个独特的设计：在正式权限检查之前，系统会启动一个speculative
classifier 来预判命令的风险。这个分类器可以在Hook 执行的同时并行运行，不阻塞主
流程。等到需要做权限决策的时候，分类结果可能已经出来了。这种“提前开始异步计
算” 的做法，减少了用户等待权限弹窗的时间。
4
多Agent 体系：分工和调度
4.1
为什么需要多个Agent
Claude Code 至少有6 个内建Agent：
• General Purpose Agent：通用任务执行
• Explore Agent：纯只读的代码探索
• Plan Agent：纯规划，不执行
• Verification Agent：对抗性验证
• Claude Code Guide Agent：使用指导
• Statusline Setup Agent：状态栏配置
这个设计选择的出发点很朴素：让一个Agent 同时研究、规划、实现、验证，每件事都做不
扎实。
4.2
Explore Agent：裁剪出来的只读专家
Explore Agent 的prompt 非常严格。它被明确禁止：
• 创建新文件（任何形式）
• 修改已有文件
• 删除文件
• 用重定向写文件
• 运行任何改变系统状态的命令
它能用的工具只有Glob、Grep、FileRead，Bash 也只允许ls、git status、git log 这些
读操作。
为什么要这么极端？因为探索阶段如果不小心改了东西，后面实现阶段就会出问题。把权限
彻底隔离，是一种朴素但有效的安全设计。
12
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
它还有一个性能优化：外部用户默认用Haiku 模型（更快更便宜），内部用户继承主模型。
探索不需要最强的推理能力，速度更重要。
4.3
Verification Agent：整个系统里最狠的prompt
Verification Agent 的prompt 写了130 行，可能是整个源码里最精心设计的一段文本。
它的核心方向就一件事：“想办法搞坏它” （try to break it）。
prompt 开头就点出两种常见的验证失败模式：
1. Verification avoidance：只看代码，不跑检查，写个PASS 就走了
2. 被前80% 迷惑：UI 看着不错，测试也过了，就忽略剩下20% 的问题
然后它强制要求一系列验证动作。根据变更类型有不同策略：前端改动要启动dev server 然
后用浏览器自动化去点；后端改动要curl 实测；CLI 改动要看stdout/stderr/exit code；数
据库迁移要测up/down 还要测已有数据。
更狠的是，它列出了验证者常见的逃避借口，然后要求“识别你自己的合理化倾向” ：
• “代码看起来是对的” →看是不是验证。跑一下。
• “实现者的测试已经通过了” →实现者也是LLM。独立验证。
• “大概没问题” →大概不是验证。跑一下。
• “这个太费时间了” →不是你说了算的。
每个检查项必须包含实际执行的命令和观察到的输出。最后给出VERDICT: PASS、FAIL
或PARTIAL。
实现者和验证者分离
这种设计在传统软件工程里是常识：写代码的人不应该是验收代码的人。但在AI Agent
系统里，大部分产品还没做到这一步。Claude Code 把它做成了一个独立角色，有自己
的system prompt、工具集（不能edit/write）和评判标准。写代码的Agent 可能会倾
向于觉得自己写得没问题，但验证Agent 没有这个偏见，它的工作就是找问题。
4.4
AgentTool.tsx：调度总控
AgentTool.tsx 有1397 行，是整个多Agent 系统的调度中心。它要处理的分支非常多：
• 判断是fork、built-in agent、multi-agent teammate 还是remote
• 解析输入参数：description、prompt、subagent_type、model、run_in_background、
isolation、cwd
• 根据权限规则过滤可用的agent
13
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
• 检查MCP 依赖
• 构造system prompt 和prompt messages
• 处理worktree 隔离
• 注册前台/后台任务
• 调用runAgent()
4.5
Fork path 的cache 优化
fork 和normal path 的区分是一个很精妙的设计。
当你fork 一个子任务时，它会继承主线程的system prompt、完整对话上下文、工具集，
尽量保持字节级一致。为什么？为了让API 请求的前缀一样，从而复用主线程的prompt
cache。
源码注释里写得很直白：fork 不应该换模型，因为换模型会改变system prompt 里的模型描
述字段，破坏cache 前缀匹配。
普通人做子Agent 调度，想的是“子任务能跑起来就行” 。Claude Code 想的是“子任务
能跑起来，而且尽量复用主线程的缓存” 。
4.6
runAgent.ts：子Agent 的完整运行时
runAgent.ts 有973 行，负责子Agent 的完整生命周期。它做的事情包括：
• 初始化agent 专属的MCP servers（可以从frontmatter 定义）
• 克隆file state cache
• 获取user/system context
• 对只读agent 做内容瘦身
• 构造agent 专属的权限模式
• 组装工具池
• 注册frontmatter hooks
• 预加载skills
• 执行SubagentStart hooks
• 调用query() 进入主循环
• 记录transcript
• 清理MCP 连接、hooks、perfetto tracing、todos、shell tasks 等
这里有一个细节：agent 可以自带MCP servers。通过frontmatter 配置，一个agent 可以连
14
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
接自己专属的外部工具。这让插件agent 有了非常强的扩展能力。
4.7
任务系统
tasks/ 目录下有5 种任务类型：
• DreamTask：自主后台任务
• LocalAgentTask：本地agent 任务（前台/后台/异步）
• RemoteAgentTask：远程agent 任务
• InProcessTeammateTask：进程内teammate
• LocalShellTask：shell 任务
后台agent 有独立的abort controller，可以在后台持续运行，完成后通过notification 回到
主线程。前台agent 可以在执行过程中被转成后台。这些都是产品化的生命周期管理。
5
安全层：权限、Hook 和三层防护网
5.1
权限系统概览
utils/permissions/ 下有27 个文件，管理一套完整的权限模型：
• PermissionMode：default、plan、auto 等模式
• PermissionRule：规则定义（allow/deny/ask）
• PermissionResult：决策结果
• bashClassifier：Bash 命令风险分类
• yoloClassifier：auto 模式下的分类器
• dangerousPatterns：危险命令模式匹配
• shellRuleMatching：Shell 命令的规则匹配
• pathValidation：文件路径校验
5.2
Hook 系统：不只是事件钩子
Hook 系统是整个安全层里最有表达力的部分。它支持三个时点：
• PreToolUse：工具执行前
• PostToolUse：工具执行成功后
• PostToolUseFailure：工具执行失败后
15
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
Pre-hook 能做的事情远不止“记日志” ：
• 返回permissionBehavior（allow / ask / deny）
• 返回updatedInput（修改工具输入）
• 返回blockingError（直接阻断）
• 返回preventContinuation（阻止后续流程）
• 返回additionalContexts（补充上下文信息）
Post-hook 也能修改MCP 工具的输出、追加消息、注入上下文。
5.3
resolveHookPermissionDecision：安全的关键粘合层
toolHooks.ts 里的resolveHookPermissionDecision() 函数定义了一个关键规则：
Hook 说allow，不一定绕过settings 里的deny/ask 规则。
具体逻辑：
• Hook allow + 工具要求用户交互+ Hook 没提供updatedInput →仍然走canUseTool
• Hook allow + settings 里有deny 规则→deny 规则生效
• Hook allow + settings 里有ask 规则→仍要弹窗
• Hook deny →直接生效
• Hook ask →作为forceDecision 传给权限弹窗
强大但受控
这个设计非常成熟。Hook 有足够的表达力来做运行时策略调整，但它不能绕开核心
安全模型。这意味着即使某个Hook 写了bug 或者被恶意利用，它也不能让一个被
settings deny 掉的操作悄悄通过。“强大但受控” 是工程成熟度的标志。
5.4
三层防护网
把权限系统、Hook 系统和工具执行pipeline 放在一起看，Claude Code 有三层防护：
1. Speculative Classifier（提前预判）：BashTool 的风险分类器，在Hook 执行的同时
并行运行
2. Hook Policy Layer（策略层）：PreToolUse hooks 可以做权限决策、修改输入、阻断
流程
3. Permission Decision（权限决策）：综合规则配置和用户交互的最终决策
这三层互相配合但互不绕过。Speculative classifier 的结果只是辅助信息，不能绕过Hook；
Hook 的allow 不能绕过settings deny。每层都有自己的职责边界。
16
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
6
生态：Skill、Plugin、MCP
6.1
Skill：带元数据的workflow package
skills/ 目录下有17 个bundled skills，包括verify、commit、loop、simplify、stuck、
debug 等。
Skill 的形态是带frontmatter metadata 的markdown 文件。它可以声明allowed-tools、
model、effort hints，可以按需注入当前上下文。
系统要求模型在任务匹配到某个skill 时必须调用Skill tool 执行，不能只是提到这个skill
而不执行。
6.2
Plugin：模型行为层面的扩展
utils/plugins/ 有42 个文件，涵盖从加载到验证到市场管理的完整链条。Plugin 能提供
的能力包括：
• markdown commands 和SKILL.md 目录
• hooks（Pre/PostToolUse）
• output styles
• MCP server 配置
• 模型和effort hints
• 运行时变量替换（${CLAUDE_PLUGIN_ROOT} 等）
• 自动更新、版本管理、blocklist
Plugin 不是普通的CLI 插件。它能影响模型的行为：改变prompt、增加工具、修改权限规
则。
6.3
MCP：工具桥+ 行为说明注入
MCP 不只提供新工具。从prompts.ts 可以看到，当MCP server 连接上来的时候，如果
server 提供了instructions，这些instructions 会被拼进system prompt。
也就是说，一个MCP server 能同时给模型两样东西：
1. 新工具（通过MCP 协议注册）
2. 怎么用这些工具的说明（通过instructions 注入prompt）
这让MCP 的价值远高于一个简单的工具注册表。模型不只知道“有这个工具” ，还知道
“什么时候该用、怎么用” 。
17
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
6.4
生态的关键：模型“感知到” 自己的能力
很多平台也有插件系统、也有工具市场，但模型本身不知道这些东西存在。就像你给一个人
配了一整套工具箱，但他不知道箱子里有什么。
Claude Code 通过skills 列表、agent 列表、MCP instructions、session-specific guidance、
command integration 这些通道，让模型感知到自己当前有哪些扩展能力。这才是生态真正
发挥作用的前提。
7
上下文经济学：Token 就是预算
7.1
四道压缩机制
query.ts 里，每次调用模型之前，消息列表会经过四道处理：
1. Snip Compact：把历史消息中过长的部分裁剪掉
2. Micro Compact：更细粒度的压缩，基于tool_use_id 做缓存编辑
3. Context Collapse：把不活跃的上下文区域折叠成摘要
4. Auto Compact：当总token 数接近阈值时，触发全量压缩
这四道不是互斥的，它们可以叠加执行。优先级是：先做轻量的（snip、micro compact），再
做重量的（context collapse、auto compact）。如果轻量压缩把token 数压到阈值以下了，重
量压缩就不需要跑。
7.2
Reactive Compact：API 413 的兜底
如果四道压缩都没能把token 数压下来，API 返回了413（prompt too long），还有一个
reactive compact 机制。它会在收到413 之后立刻触发一次紧急压缩，然后重试。
但这个机制有防循环设计：hasAttemptedReactiveCompact 标记确保每个turn 只尝试一
次。
7.3
Token Budget
query/tokenBudget.ts 实现了token 预算系统。当用户指定一个token 目标（比如“+500k”
），系统会追踪每个turn 的输出token，在接近目标时注入nudge message 让模型继续工作。
这对长任务很有用。以前模型可能自己觉得“差不多了”就停了，现在有了明确的预算概念。
7.4
其他上下文优化
• Skill 按需注入：匹配到了才注入，启动时不会全部塞进去
18
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
• MCP instructions 按连接状态注入：没连上的server 的说明不占空间
• Memory prefetch：在模型流式输出的同时，预取可能相关的memory 内容
• Skill discovery prefetch：同上，预取可能相关的skill
• Tool result budget：单个工具结果太大时，持久化到磁盘，只保留摘要在上下文里
8
记忆系统：跨会话的知识持久化
用户在设置里能看到两个开关：Auto-memory（记忆的读写）和Auto-dream（记忆的定
期整理）。它们背后是两条独立的后台流水线，一条负责写入，一条负责整理。
8.1
记忆该存什么
记忆被约束为4 种类型：user（用户画像）、feedback（行为反馈）、project（项目上
下文）、reference（外部系统指针）。每条记忆是一个带frontmatter 的.md 文件，存在
~/.claude/projects/<project>/memory/ 下。
比类型更重要的是什么不该存：代码模式、架构、文件结构、git 历史。这些信息可以从当
前代码库推导出来，存进记忆只会制造冗余和过时风险。用户要求存一份PR 列表怎么办？
prompt 会引导模型追问“里面有什么意外的或反直觉的” ，只保留那部分。
这个设计选择背后的思路是：记忆应该只存不可推导的知识。能从代码grep 到的、能从git
log 看到的，都不值得占记忆空间。
8.2
两条流水线：增量写入+ 周期整理
extractMemories（增量写入）在每次模型给出最终回复后触发，作为forked sub-agent 后
台运行。它分析当前对话，把值得持久化的信息写入记忆文件。写操作被限制在记忆目录内，
硬上限5 个turn。如果主agent 已经直接写了记忆（用户说了“记住这个”），后台提取自
动跳过，互不干扰。
autoDream（周期整理）每24 小时触发一次（需要累积至少5 个新会话）。它做的事情
更重：回顾多个会话的transcript，把新信号合并到已有主题文件里，清理过时内容，维护
MEMORY.md 索引。
增量写入和全局整理为什么要分开
分开之后，增量写入可以很轻（2-4 turn，只看当前对话），全局整理可以做得更深（读
transcript、交叉验证、去重合并）。合成一个流程的话，要么每次对话后做太多事（慢），
要么周期性整理时漏掉当前对话的信息（不完整）。
19
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
8.3
召回：用便宜模型做筛选
记忆多了之后，不可能全部塞进上下文。召回流程用了双模型架构：先扫描所有记忆文件的
frontmatter，生成一份manifest 清单（文件名+ description + type + 时间戳），然后用一
个更便宜的Sonnet 模型挑最多5 条相关记忆。主模型只看到被选中的那几条。
选择器有一个细节值得注意：如果最近在用某个工具，会跳过这个工具的使用文档类记忆
（已经在用了，不需要教程），但保留关于这个工具的warnings 和known issues（正在用的时
候才最需要知道坑在哪）。
8.4
新鲜度：把时间问题变成数据问题
模型在推理“这个日期距离现在多久” 这件事上表现不好。但如果你直接说“47 days ago”
，它能正确判断信息可能过时了。所以系统把时间戳转成自然语言格式，注入每条被召回的
记忆旁边。
配合一套验证协议：记忆里提到某个函数存在，推荐给用户之前先grep 确认。记忆里说某
个文件在某个路径，先检查文件还在不在。大部分系统处理过时信息的方式是在prompt 里
加一句“注意可能过时” 。但模型很擅长忽视这种泛泛的提醒。Claude Code 的做法是在数
据层面给出具体时间，在protocol 层面给出可执行的验证步骤，而不只是一个抽象的警告。
8.5
Session Memory 复用为Compact 数据源
Session Memory 在后台持续维护一份会话总结。这份总结有一个很聪明的双重用途：它既
是会话内的知识提取，也直接作为compact 的数据源。
传统的auto compact 需要额外调一次API 让模型总结历史对话。Session Memory 换了思
路：总结已经在后台增量维护好了，compact 触发的时候直接用，省掉了总结的API 调用。
8.6
安全：记忆路径不可信
记忆目录的路径配置有一个安全细节：projectSettings（仓库里提交的.claude/settings.json）
被明确排除在配置来源之外。原因是一个恶意仓库可以设置autoMemoryDirectory 指向敏
感目录，利用文件系统的write 白名单获得静默写入权限。只有用户本地设置和策略设置这
些受信任来源可以配置记忆路径。
9
产品化：从prototype 到product
9.1
生命周期管理
runAgent.ts 里有很多不起眼但说明问题的函数调用：
• recordSidechainTranscript()：记录子agent 对话
20
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
• writeAgentMetadata()：写元数据
• registerPerfettoAgent()：性能追踪
• cleanupAgentTracking()：清理跟踪状态
• killShellTasksForAgent()：清理shell 进程
• 清理session hooks、克隆的文件状态、todos entry
大部分Agent 系统在第一天跑得挺好。问题出在第二天。任务中断了怎么续？脏状态怎么
清？子Agent 的shell 进程没杀掉怎么办？MCP 连接泄漏了怎么办？
Claude Code 对这些都有明确的处理。
9.2
Bridge 系统
bridge/ 有31 个文件，实现了远程控制和IDE 集成。让Claude Code 可以在不同环境之
间桥接：本地CLI 控制远程容器，IDE 插件连接Claude Code 运行时，等等。
9.3
State 管理
state/AppState.tsx 和store.ts 管理全局应用状态。权限模式、MCP 连接、工具配置、
effort 设置，所有运行时状态都在这里统一管理。
9.4
UI 层
components/（389 文件）和ink/（96 文件）实现了终端UI。Claude Code 用React + Ink
构建了一个完整的TUI 应用，有权限弹窗、进度条、diff 显示、agent 状态面板。
9.5
Telemetry
services/analytics/、utils/telemetry/ 覆盖了Datadog、Perfetto tracing、OTel 事件。
cost tracker 追踪API 调用成本，rate limit 管理做进了运行时。
10
从源码里提炼出的设计原则
把前面所有模块看完之后，可以归纳出这些设计原则。每一条都有对应的源码实现做支撑。
10.1
原则1：不信任模型的自觉性
好行为要写成制度。你希望模型先读代码再改代码，就写进prompt。你希望模型不要乱加
功能，就写进prompt。你希望模型遇到风险操作停下来，就在runtime 层加权限检查。
不要指望一个LLM 每次都“想到” 该怎么做。制度化的行为比临场发挥稳定得多。
21
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
对应源码：getSimpleDoingTasksSection()、getActionsSection()
10.2
原则2：把角色拆开
至少把“做事的人” 和“验收的人” 分开。哪怕用同一个模型，职责拆开也会有明显改善。
因为同一个Agent 既实现又验证，天然倾向于觉得自己做得没问题。
对应源码：Verification Agent、Explore Agent、Plan Agent
10.3
原则3：工具调用要有治理
模型说要调工具，中间还要过输入校验、权限检查、风险预判。执行完了还有后处理和失败
处理。这层治理决定了系统在异常情况下的表现。
对应源码：toolExecution.ts 的14 步pipeline
10.4
原则4：上下文是预算
每个token 都有成本，每条信息都占空间。能缓存的要缓存，能按需加载的不要一开始就塞
进去，能压缩的要压缩。
对应源码：SYSTEM_PROMPT_DYNAMIC_BOUNDARY、fork cache optimization、四道压缩机制
10.5
原则5：安全层要互不绕过
三层防护（classifier、hook、permission）可以互相配合，但任何一层不能绕过另一层。Hook
的allow 不能绕过settings 的deny。这样即使某一层出了问题，整体安全性不会崩塌。
对应源码：resolveHookPermissionDecision()
10.6
原则6：生态的关键是模型感知
你给系统接了十个插件，但模型不知道什么时候该用哪个，那这十个插件就等于不存在。扩
展机制的最后一步，是让模型看到自己的能力清单。
对应源码：MCP instructions injection、skill discovery、session-specific guidance
10.7
原则7：产品化在于处理第二天
第一天跑起来不难。难的是任务中断怎么续、脏状态怎么清、进程泄漏怎么办、session 怎么
恢复。这些问题不解决，产品就只能是Demo。
对应源码：runAgent.ts 的cleanup chain、transcript recording、task lifecycle
11
附录：核心文件索引
22
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
11.1
入口与主循环
• src/entrypoints/cli.tsx —CLI 入口，fast-path 分发
• src/main.tsx —主应用，状态初始化，4683 行
• src/query.ts —主循环状态机，1729 行
• src/QueryEngine.ts —查询引擎，1295 行
• src/Tool.ts —工具基类定义，792 行
11.2
Prompt 系统
• src/constants/prompts.ts —System prompt 组装，914 行
• src/constants/systemPromptSections.ts —Section 缓存机制
• src/tools/*/prompt.ts —36 个工具的独立prompt
11.3
工具执行
• src/services/tools/toolExecution.ts —执行pipeline，1745 行
• src/services/tools/toolHooks.ts —Hook 系统，650 行
• src/services/tools/toolOrchestration.ts —工具编排
• src/services/tools/StreamingToolExecutor.ts —流式执行器
11.4
Agent 系统
• src/tools/AgentTool/AgentTool.tsx —调度总控，1397 行
• src/tools/AgentTool/runAgent.ts —子agent 运行时，973 行
• src/tools/AgentTool/forkSubagent.ts —fork 机制
• src/tools/AgentTool/built-in/verificationAgent.ts
• src/tools/AgentTool/built-in/exploreAgent.ts
• src/tools/AgentTool/built-in/planAgent.ts
11.5
权限与安全
• src/utils/permissions/ —27 个文件
• src/utils/permissions/bashClassifier.ts
• src/utils/permissions/dangerousPatterns.ts
23
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
11.6
生态扩展
• src/skills/ —Skill 系统，含17 个bundled skills
• src/utils/plugins/ —Plugin 系统，42 个文件
• src/services/mcp/ —MCP 集成，23 个文件
11.7
上下文管理
• src/services/compact/ —压缩系统，11 个文件
• src/services/compact/sessionMemoryCompact.ts —Session Memory 驱动的com-
pact
• src/query/tokenBudget.ts —Token 预算
11.8
记忆系统
• src/memdir/memdir.ts —记忆系统主入口，prompt 构建
• src/memdir/memoryTypes.ts —四种记忆类型定义+ 行为规范
• src/memdir/memoryScan.ts —记忆文件扫描与manifest 生成
• src/memdir/memoryAge.ts —新鲜度计算与staleness 标注
• src/memdir/findRelevantMemories.ts —双模型记忆召回
• src/memdir/paths.ts —记忆路径解析与安全校验
• src/services/SessionMemory/sessionMemory.ts —Session Memory 后台提取
• src/services/SessionMemory/sessionMemoryUtils.ts —阈值管理与状态追踪
• src/services/extractMemories/extractMemories.ts —后台记忆提取agent，616 行
• src/services/autoDream/autoDream.ts —后台记忆整理（dream）
• src/services/autoDream/consolidationPrompt.ts —四阶段整理prompt
• src/services/autoDream/consolidationLock.ts —整理锁与时间戳管理
• src/services/autoDream/config.ts —autoDreamEnabled 开关逻辑
• src/tools/AgentTool/agentMemory.ts —Agent 专属记忆（三种scope）
• src/tools/AgentTool/agentMemorySnapshot.ts —团队记忆快照同步
• src/utils/memoryFileDetection.ts —记忆路径安全检测，290 行
24
Xiao Tan AI
Xiao Tan AI
Claude Code 源码架构深度解析
Xiao Tan AI
本报告禁止用于任何商业用途及非法使用。转载请注明来源并附带链接。
25
