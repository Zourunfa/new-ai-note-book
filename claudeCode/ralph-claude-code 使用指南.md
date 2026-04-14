# ralph-claude-code 使用指南

> 基于原版 Ralph Loop 模式的生产级自主编码编排工具
> 项目地址：[frankbria/ralph-claude-code](https://github.com/frankbria/ralph-claude-code)
> 版本：v0.11.5 | 协议：MIT | 语言：纯 Bash（零运行时依赖）

---

## 目录

1. [这是什么？](#1-这是什么)
2. [与原版 Ralph Loop 的关系](#2-与原版-ralph-loop-的关系)
3. [安装](#3-安装)
4. [项目初始化](#4-项目初始化)
5. [核心文件结构](#5-核心文件结构)
6. [运行自主循环](#6-运行自主循环)
7. [CLI 命令一览](#7-cli-命令一览)
8. [核心机制详解](#8-核心机制详解)
9. [配置项](#9-配置项)
10. [监控与日志](#10-监控与日志)
11. [常见问题](#11-常见问题)

---

## 1. 这是什么？

**ralph-claude-code** 是对 Geoffrey Huntley 提出的 "Ralph Wiggum Technique" 的工程化实现。原版是一行 bash 循环，而本项目将其升级为带有**熔断器、速率限制、会话连续性、结构化状态协议**的完整自主编码编排工具。

核心理念不变：让 Claude Code 在无人值守的情况下自主迭代完成任务。但加入了大量安全机制，防止死循环、API 超支和停滞不前。

---

## 2. 与原版 Ralph Loop 的关系

| 维度 | 原版 Ralph Loop | ralph-claude-code |
|------|----------------|-------------------|
| 本质 | 一行 bash 模式 | 完整 CLI 工具链 |
| 退出判断 | 文本匹配 `RALPH_COMPLETE` | 双条件退出门 + 熔断器 |
| 会话管理 | 每次全新会话 | 支持 `--resume` 会话连续 |
| 停滞检测 | 无 | 熔断器三状态机 + 自动恢复 |
| 速率控制 | `sleep 5` | API 调用次数 + token 预算双限制 |
| 输出解析 | `grep` 文本 | JSON/文本智能解析 |
| 进度追踪 | 手动看日志 | Git 集成自动检测文件变更 |

详细对比见 [[claudeCode/Ralph Wiggum Technique - Claude Code 自主编码循环教程.md]]

---

## 3. 安装

### 前提条件

- macOS 或 Linux
- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) 已安装并登录
- Git（项目必须在 Git 仓库中运行）

### 安装方式

```bash
# 克隆仓库
git clone https://github.com/frankbria/ralph-claude-code.git
cd ralph-claude-code

# 运行安装脚本（会将命令安装到 ~/.local/bin/）
./install.sh
```

安装完成后，以下全局命令可用：

```
ralph, ralph-monitor, ralph-setup, ralph-enable,
ralph-enable-ci, ralph-import, ralph-migrate
```

### 验证安装

```bash
ralph --help
```

---

## 4. 项目初始化

### 方式一：从零创建新项目

```bash
ralph-setup
```

交互式向导，引导你创建一个带 Ralph 结构的新项目。

### 方式二：给已有项目启用 Ralph

```bash
cd your-existing-project
ralph-enable
```

交互式向导会：
1. **自动检测项目类型**（TypeScript、Python、Rust、Go）和框架
2. **生成 `.ralph/` 目录结构**
3. **创建配置文件 `.ralphrc`**
4. **引导你编写 PROMPT.md**

### 方式三：CI/自动化场景

```bash
ralph-enable-ci --project-type typescript
```

非交互式，适合在 CI 管道中使用。

### 方式四：从需求文档导入

```bash
ralph-import --from-prd ./docs/PRD.md
ralph-import --from-github-issues owner/repo
```

将 PRD、GitHub Issues 等外部来源转为 Ralph 任务格式。

---

## 5. 核心文件结构

启用 Ralph 后，项目会生成以下结构：

```
your-project/
├── .ralph/
│   ├── PROMPT.md        # 主开发指令（告诉 Claude 要做什么）
│   ├── fix_plan.md      # 优先级任务清单（带 checkbox，Claude 逐项完成）
│   ├── AGENT.md         # 构建/测试/lint 命令（自动维护）
│   ├── specs/           # 详细规格文档
│   │   └── stdlib/      # 可复用的模式模板
│   ├── examples/        # 示例文件
│   ├── logs/            # 运行日志（每次迭代一个文件）
│   └── docs/generated/  # 自动生成的文档
├── .ralphrc             # 项目级配置（工具权限、限制参数）
└── src/                 # 你的源代码
```

### 关键文件说明

| 文件 | 你需要编辑？ | 说明 |
|------|-------------|------|
| `PROMPT.md` | ✅ 是 | 任务描述，目标越明确效果越好 |
| `fix_plan.md` | ⚠️ 可选 | 分阶段的任务清单，可手动或自动生成 |
| `AGENT.md` | ❌ 自动 | 记录构建/测试命令，Ralph 自动维护 |
| `.ralphrc` | ⚠️ 可选 | 项目配置，有合理默认值 |

### PROMPT.md 编写要点

```markdown
# 任务：实现用户认证模块

## 目标
- 实现登录、注册、退出功能
- 使用 JWT token 认证
- 编写单元测试

## 约束
- 使用 TypeScript strict 模式
- 不要修改现有的 User 模型
- API 必须做 rate limiting

## 验证方式
1. npm run build 编译通过
2. npm test 全部通过
3. npm run lint 无错误

## 完成信号
全部完成后输出 RALPH_COMPLETE
```

**编写原则：**
- 目标具体、可验证（有明确的测试/构建命令）
- 列出禁止事项（Claude 容易过度发挥）
- 设定完成条件（让 Ralph 知道何时停止）

---

## 6. 运行自主循环

### 基本用法

```bash
# 在项目根目录运行
ralph
```

Ralph 会开始自主循环：读取 PROMPT.md → 调用 Claude Code → 分析输出 → 决定继续/停止。

### 常用参数

```bash
# 实时查看 Claude 的输出（写入 .ralph/live.log）
ralph --live

# 指定最大迭代次数
ralph --max-iterations 20

# 指定提示文件
ralph --prompt .ralph/PROMPT.md

# 非交互模式（遇到 API 限额自动等待，不退出）
ralph --unattended
```

### 运行流程

```
┌─────────────────────────────────────────────┐
│              Ralph 主循环                     │
│                                              │
│  1. 读取 PROMPT.md + fix_plan.md             │
│  2. 调用 claude CLI（带 --resume 会话复用）    │
│  3. Claude 执行任务，输出 RALPH_STATUS 块     │
│  4. 响应分析器解析输出                        │
│  5. 检查退出条件（双条件门）                   │
│  6. 更新熔断器状态                            │
│  7. 检查速率限制                              │
│  8. 决策：继续 / 暂停 / 退出                  │
└─────────────────────────────────────────────┘
```

### 停止循环

- **正常停止**：Claude 完成 all 任务，输出 `EXIT_SIGNAL: true` + 完成指标 ≥ 2
- **熔断停止**：连续多轮无进展，熔断器自动打开
- **手动停止**：`Ctrl+C` 发送 SIGINT
- **限额停止**：达到速率限制上限

---

## 7. CLI 命令一览

| 命令 | 用途 |
|------|------|
| `ralph` | 启动主循环 |
| `ralph --live` | 主循环 + 实时日志流 |
| `ralph --unattended` | 无人值守模式（API 限额自动等待） |
| `ralph --max-iterations N` | 限制最大迭代次数 |
| `ralph-monitor` | tmux 实时监控面板 |
| `ralph-setup` | 创建新 Ralph 项目 |
| `ralph-enable` | 给已有项目启用 Ralph（交互式） |
| `ralph-enable-ci` | 给已有项目启用 Ralph（非交互式） |
| `ralph-import` | 从 PRD/GitHub Issues 导入任务 |
| `ralph-migrate` | 从旧版扁平结构迁移到 `.ralph/` |

---

## 8. 核心机制详解

### 8.1 双条件退出门

这是防止**过早退出**的关键机制。退出需要同时满足：

1. **完成指标 ≥ 2**：来自多个独立信号的确认（如测试通过 + 构建成功 + 无 lint 错误）
2. **Claude 显式输出 `EXIT_SIGNAL: true`**：Claude 主动声明任务完成

只有两个条件都满足，循环才会停止。防止 Claude 说"阶段完成"但实际还有遗漏的情况。

### 8.2 熔断器（Circuit Breaker）

```
CLOSED (正常) ──3轮无进展/5轮同错──→ OPEN (停止)
     ↑                                  │
     │                          冷却期 (30min)
     │                                  ↓
     └──── 成功 ────── HALF_OPEN (试探)
                            │
                        失败 → OPEN
```

- **触发条件**：3轮循环无文件变更，或5轮循环遇到相同错误
- **自动恢复**：OPEN → 冷却30分钟 → HALF_OPEN → 给一次机会
- **持久化**：状态保存到 JSON 文件，重启不丢失

### 8.3 会话连续性

原版 Ralph Loop 每次循环都是全新会话，Claude 需要重新理解整个项目。

新版通过 `--resume session_id` 实现会话连续：
- Claude 记得上一轮做了什么
- 24小时内可复用（可配置）
- 在熔断器触发、任务完成、或 `Ctrl+C` 时自动重置会话

### 8.4 结构化状态协议

Claude 每次响应的末尾需要输出结构化状态块：

```
---RALPH_STATUS---
STATUS: in_progress
EXIT_SIGNAL: false
WORK_TYPE: implementation
FILES_MODIFIED: src/auth.ts, tests/auth.test.ts
RECOMMENDATION: Continue with rate limiting
---END_RALPH_STATUS---
```

Ralph 的响应分析器会解析这些字段，用于：
- 判断进度（是否有文件修改）
- 决定是否退出（EXIT_SIGNAL）
- 更新任务列表（WORK_TYPE）
- 过滤误报错误（两阶段过滤）

### 8.5 API 限额处理

Anthropic 对 API 有 5 小时用量窗口限制。三层检测机制：

1. **超时守卫**：检测长时间无响应
2. **JSON 结构检测**：解析 `rate_limit_event` 字段
3. **文本回退**：兜底的文本模式匹配

在 `--unattended` 模式下，遇到限额**自动等待**而不是崩溃退出。

---

## 9. 配置项

### .ralphrc 配置文件

```json
{
  "max_api_calls_per_hour": 100,
  "max_token_budget_per_hour": null,
  "circuit_breaker_cooldown_minutes": 30,
  "circuit_breaker_stagnation_threshold": 3,
  "circuit_breaker_error_threshold": 5,
  "session_expiry_hours": 24,
  "allowed_tools": [
    "Edit", "Write", "Read",
    "Bash(git *)", "Bash(npm test*)", "Bash(npm run *)"
  ]
}
```

### 关键配置说明

| 配置项 | 默认值 | 说明 |
|--------|--------|------|
| `max_api_calls_per_hour` | 100 | 每小时最大 API 调用次数 |
| `max_token_budget_per_hour` | null（不限） | 每小时 token 预算上限 |
| `circuit_breaker_cooldown_minutes` | 30 | 熔断器冷却时间 |
| `circuit_breaker_stagnation_threshold` | 3 | 连续几轮无进展触发熔断 |
| `circuit_breaker_error_threshold` | 5 | 连续几轮相同错误触发熔断 |
| `session_expiry_hours` | 24 | 会话过期时间 |
| `allowed_tools` | 基础工具集 | Claude 可使用的工具白名单 |

---

## 10. 监控与日志

### 实时监控

```bash
# 方式一：tmux 监控面板
ralph-monitor

# 方式二：实时日志流
ralph --live
tail -f .ralph/live.log

# 方式三：查看历史日志
ls .ralph/logs/
cat .ralph/logs/iteration-*.log
```

### Git 集成追踪

Ralph 自动通过 git 检测每次迭代的文件变更：

```bash
# 查看所有迭代改了哪些文件
for f in .ralph/logs/*.log; do
  echo "--- $(basename $f) ---"
  grep "FILES_MODIFIED" "$f"
done

# 直接用 git 看整体变更
git log --oneline --since="8 hours ago"
git diff HEAD~10
```

### 日志分析

```bash
# 查看熔断器状态
cat .ralph/circuit_breaker_state.json

# 查看当前会话信息
cat .ralph/session.json

# 统计总迭代次数
ls .ralph/logs/*.log | wc -l
```

---

## 11. 常见问题

### Q: 必须在 Git 仓库中运行吗？

**是的。** Ralph 依赖 git 来追踪文件变更和进度。没有 git，熔断器和进度检测无法正常工作。

### Q: 和原版 Ralph Loop 可以混用吗？

不建议。两者使用不同的退出机制和文件结构。如果你已经在用原版 bash 脚本，先用 `ralph-migrate` 迁移。

### Q: 能同时跑多个 Ralph 实例吗？

可以，但每个必须在**不同的 Git 分支**上，避免文件冲突。

### Q: 遇到 API 限额怎么办？

使用 `--unattended` 模式，Ralph 会自动等待限额重置后继续。否则会退出并保留状态。

### Q: 熔断器打开了怎么恢复？

- **自动恢复**：等待冷却期（默认30分钟），Ralph 会自动进入 HALF_OPEN 试探
- **手动恢复**：删除 `.ralph/circuit_breaker_state.json`，重新启动

### Q: 成本如何控制？

1. 设置 `max_api_calls_per_hour` 限制调用频率
2. 设置 `max_token_budget_per_hour` 限制 token 消耗
3. 用 `--max-iterations` 限制最大迭代次数
4. 熔断器会在停滞时自动暂停，避免无意义消耗

### Q: 与 Claude Code 插件版的 ralph-loop 是什么关系？

两者是不同的实现。`ralph-claude-code` 是独立的 Bash 工具链，功能更完整；插件版（`/ralph-loop`）是轻量级集成，直接在 Claude Code 会话中使用。

---

## 参考资源

- [GitHub 仓库](https://github.com/frankbria/ralph-claude-code)
- [原版 Ralph Wiggum 概念教程](../claudeCode/Ralph%20Wiggum%20Technique%20-%20Claude%20Code%20自主编码循环教程.md)
- [Geoffrey Huntley 原始演示](https://www.youtube.com/watch?v=6w65b8HWU8g)
