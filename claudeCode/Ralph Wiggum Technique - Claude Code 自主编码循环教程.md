

  

> "一个 bash 循环 + 一个提示文件 = 让 AI 干一整晚的活"

  

## 目录

  

1. [这是什么？](#1-这是什么)

2. [为什么有效？](#2-为什么有效)

3. [环境准备](#3-环境准备)

4. [方法一：纯 Bash 手搓（原版）](#4-方法一纯-bash-手搓原版)

5. [方法二：使用 Ralph Wiggum 插件](#5-方法二使用-ralph-wiggum-插件)

6. [配置 Guardrails（护栏）](#6-配置-guardrails护栏)

7. [实战示例](#7-实战示例)

8. [成本与注意事项](#8-成本与注意事项)

9. [常见问题](#9-常见问题)

  

---

  

## 1. 这是什么？

  

**Ralph Wiggum Technique**（也叫 Ralph Loop）由 Geoffrey Huntley 在 2025 年 7 月提出，得名于《辛普森一家》里那个傻傻但很执着的角色 Ralph Wiggum。

  

核心思想极其简单：

  

```bash

while :; do cat PROMPT.md | claude; done

```

  

就这一行。一个 `while` 死循环，反复把你的需求喂给 Claude Code，让它自主完成任务。

  

**它不是一个产品，而是一个模式（Pattern）。**

  

### 三个关键文件

  

| 文件 | 作用 |

|------|------|

| `PROMPT.md` | 任务描述，告诉 Claude 要做什么 |

| `ralph.sh` | Bash 循环脚本 |

| `CLAUDE.md` | 项目级指令，作为护栏防止 Claude 乱来 |

  

---

  

## 2. 为什么有效？

  

传统用法是你坐在电脑前，跟 Claude Code 一问一答。问题是：

  

- **上下文会腐烂**：聊太久，Claude 开始忘事、跑偏

- **你得盯着**：没法真正离开键盘

- **错误会累积**：一个错误不修，后面全歪了

  

Ralph Loop 的解决方案：

  

1. **每次循环都是全新会话** —— 不存在上下文腐烂

2. **失败记录为护栏** —— 犯过的错不会重犯

3. **自主迭代直到完成** —— 你可以去睡觉了

  

---

  

## 3. 环境准备

  

### 前提条件

  

```bash

# 1. 确保 Claude Code 已安装

claude --version

  

# 2. 确保已登录

claude login

  

# 3. 准备一个 Git 项目（Ralph Loop 需要在 Git 仓库中工作）

cd your-project

git init # 如果还不是 Git 仓库

```

  

### 推荐：使用 Anthropic API Key

  

使用 API Key 模式比订阅模式更适合长时间运行的 Ralph Loop：

  

```bash

export ANTHROPIC_API_KEY="your-api-key-here"

```

  

---

  

## 4. 方法一：纯 Bash 手搓（原版）

  

这是 Geoffrey Huntley 最初提出的方式，也是最透明的。

  

### Step 1: 创建 PROMPT.md

  

在项目根目录创建 `PROMPT.md`：

  

```markdown

# 任务：实现用户认证模块

  

## 目标

- 实现登录、注册、退出功能

- 使用 JWT token 认证

- 添加表单验证

- 编写单元测试

  

## 验收标准

- 所有测试通过

- 代码通过 ESLint 检查

- 无 TypeScript 类型错误

  

## 完成信号

当你完成所有任务后，请输出 "RALPH_COMPLETE" 以退出循环。

```

  

### Step 2: 创建循环脚本 ralph.sh

  

```bash

#!/bin/bash

  

# Ralph Wiggum Loop - 基础版

# 每次迭代启动一个全新的 Claude Code 会话

  

ITERATION=0

  

while true; do

ITERATION=$((ITERATION + 1))

echo "===== Ralph Loop 迭代 #$ITERATION ====="

echo "开始时间: $(date)"

  

# 运行 Claude Code，传入 PROMPT.md 的内容

# --print 模式：非交互式，适合自动化

# --allowedTools：限制可用工具，防止意外操作

claude --print "$(cat PROMPT.md)" \

--allowedTools "Edit,Write,Read,Bash(git *),Bash(npm test*),Bash(npm run lint*)" \

2>&1 | tee "ralph-log-$(date +%Y%m%d-%H%M%S).txt"

  

EXIT_CODE=${PIPESTATUS[0]}

echo "迭代 #$ITERATION 结束，退出码: $EXIT_CODE"

  

# 检查日志中是否包含完成信号

if grep -q "RALPH_COMPLETE" "ralph-log-"*.txt 2>/dev/null; then

echo "检测到完成信号！Ralph Loop 结束。"

break

fi

  

# 可选：每次迭代之间等待几秒，避免 API 限流

sleep 5

  

echo ""

done

  

echo "总共迭代了 $ITERATION 次。"

```

  

### Step 3: 运行

  

```bash

chmod +x ralph.sh

./ralph.sh

```

  

然后你就可以去干别的了。回来检查日志看结果。

  

### 进阶版：带失败护栏的脚本

  

```bash

#!/bin/bash

  

# Ralph Wiggum Loop - 进阶版（带护栏记录）

# 将每次失败记录到 CLAUDE.md 中，作为下一轮的"教训"

  

ITERATION=0

LOG_DIR="./ralph-logs"

mkdir -p "$LOG_DIR"

  

while true; do

ITERATION=$((ITERATION + 1))

LOG_FILE="$LOG_DIR/iteration-$ITERATION-$(date +%H%M%S).log"

echo "===== 迭代 #$ITERATION | $(date) ====="

  

# 运行 Claude

claude --print "$(cat PROMPT.md)" \

2>&1 | tee "$LOG_FILE"

  

# 检查是否完成

if grep -q "RALPH_COMPLETE" "$LOG_FILE"; then

echo "任务完成！"

break

fi

  

# 检查是否有测试失败，将失败信息追加到 CLAUDE.md 作为护栏

if grep -q "FAIL\|Error\|error" "$LOG_FILE"; then

echo "" >> CLAUDE.md

echo "## 护栏（Ralph 自动记录 - 迭代 #$ITERATION）" >> CLAUDE.md

echo "以下错误已在迭代 #$ITERATION 中出现，请勿重复犯同样的错误：" >> CLAUDE.md

grep -A 3 "FAIL\|Error\|error" "$LOG_FILE" | head -20 >> CLAUDE.md

echo "（护栏已更新）"

fi

  

sleep 3

done

  

echo "完成！共迭代 $ITERATION 次。"

```

  

---

  

## 5. 方法二：使用 Ralph Wiggum 插件

  

社区维护了一个官方插件，提供了更完善的封装。

  

### 安装

  

```bash

# 在 Claude Code 中安装插件

# 方式一：使用内置命令

claude plugin install ralph-wiggum

  

# 方式二：通过 slash command

# 在 Claude Code 会话中输入：

/plugin install ralph-loop@claude-plugins-official

```

  

### 使用

  

```bash

# 在 Claude Code 会话中启动 Ralph Loop

/ralph-loop

  

# 或者指定任务文件

/ralph-loop --prompt PROMPT.md

```

  

### 插件 vs 手搓的选择

  

| 维度 | 手搓 Bash | 官方插件 |

|------|-----------|----------|

| 透明度 | 完全透明，你知道每一行在干嘛 | 封装了一层，需要信任插件 |

| 灵活性 | 随便改 | 按插件约定来 |

| 上手难度 | 需要写脚本 | 一行命令 |

| 适合场景 | 想完全控制 | 想快速开始 |

  

---

  

## 6. 配置 Guardrails（护栏）

  

Ralph Loop 能跑起来只是第一步。**关键是让每一轮迭代比上一轮更聪明。**

  

护栏机制：每次失败后，把教训写入 `CLAUDE.md`，下一轮 Claude 会自动读取并避免重蹈覆辙。

  

### CLAUDE.md 示例

  

```markdown

# 项目指南

  

## 项目结构

- src/ - 源代码

- tests/ - 测试文件

- docs/ - 文档

  

## 编码规范

- 使用 TypeScript strict 模式

- 所有函数必须有类型注解

- 使用 ESLint + Prettier

  

## 护栏（自动生成 - 勿手动删除此区域）

<!-- RALPH_GUARDRAILS_START -->

### 迭代 #2 的教训

- 不要使用 `any` 类型

- 测试文件必须在 tests/ 目录下

- npm test 之前先运行 npm run build

  

### 迭代 #3 的教训

- 数据库连接字符串从环境变量读取，不要硬编码

- 不要删除现有的迁移文件

<!-- RALPH_GUARDRAILS_END -->

```

  

### 使用 settings.json 做硬性护栏

  

`CLAUDE.md` 是建议性的（Claude 可能不遵守）。要强制执行规则，用 `settings.json` 的 hooks：

  

```json

{

"hooks": {

"PostToolUse": [

{

"matcher": "Edit|Write",

"command": "bash -c 'grep -l \"console\\.log\" \"$CLAUDE_FILE_PATH\" && echo \"ERROR: 不允许残留 console.log\" && exit 1 || exit 0'"

}

]

}

}

```

  

这个 hook 会在每次文件编辑后检查是否有 `console.log`，有的话直接拒绝。

  

---

  

## 7. 实战示例

  

### 示例 1：给 Next.js 项目添加评论功能

  

**PROMPT.md:**

  

```markdown

# 任务：为博客添加评论功能

  

## 背景

这是一个 Next.js App Router 项目，使用 Prisma + PostgreSQL。

  

## 具体要求

1. 创建 Comment 数据模型（Prisma schema）

2. 实现评论 API Routes（POST /api/comments, GET /api/comments?postId=xxx）

3. 创建评论组件（CommentSection.tsx）

4. 支持嵌套回复（最多 2 层）

5. 添加 XSS 防护（使用 DOMPurify）

6. 编写集成测试

  

## 约束

- 不要修改现有的 Post 模型

- 不要安装新的 UI 库，使用项目已有的 Tailwind CSS

- API 必须做 rate limiting

  

## 验证方式

1. 运行 npm run build 确保编译通过

2. 运行 npm test 确保测试通过

3. 运行 npm run lint 确保无 lint 错误

  

## 完成信号

全部通过后输出 RALPH_COMPLETE

```

  

**运行：**

  

```bash

# 在项目根目录

chmod +x ralph.sh

./ralph.sh

  

# 去睡觉，明早回来看结果

```

  

### 示例 2：Bug 修复循环

  

```markdown

# 任务：修复测试套件中的所有失败测试

  

## 当前状态

运行 npm test，有 12 个测试失败。

  

## 指令

1. 运行 npm test 查看失败列表

2. 逐个修复失败的测试

3. 每修复一个就运行一次测试确认

4. 不要修改测试本身来"通过"——修复的是源代码

5. 全部通过后运行 npm run build 确认编译正常

  

## 禁止事项

- 不要跳过测试（no .skip）

- 不要删除测试

- 不要降低覆盖率要求

  

完成后输出 RALPH_COMPLETE

```

  

---

  

## 8. 成本与注意事项

  

### 成本估算

  

| 模式 | 大约成本 |

|------|----------|

| API Key（Sonnet） | ~$10/小时 |

| API Key（Opus） | ~$30-50/小时 |

| Max 订阅 | 包含在内，但有速率限制 |

  

### 注意事项

  

**一定要做的：**

- 在 **Git 仓库**中运行，随时可以 `git diff` 检查改动

- 每次迭代前 `git commit`，方便回滚

- 用 `--allowedTools` 限制工具范围，防止意外删除/推送

- 设置合理的 `PROMPT.md`，目标越明确效果越好

  

**绝对不要做的：**

- 不要在没有 Git 的项目里跑 Ralph Loop

- 不要让 Ralph 有 `git push` 权限

- 不要在生产环境数据库上直接跑

- 不要给模糊的任务描述（"改进代码"这种不行）

  

### 监控技巧

  

```bash

# 实时查看 Ralph 日志

tail -f ralph-logs/*.log

  

# 统计迭代次数

ls ralph-logs/*.log | wc -l

  

# 查看每次迭代改了哪些文件

for f in ralph-logs/*.log; do

echo "--- $(basename $f) ---"

grep "Edit\|Write" "$f" | head -5

done

```

  

---

  

## 9. 常见问题

  

### Q: Ralph Loop 和直接用 Claude Code 有什么区别？

  

普通用法是你坐在电脑前交互式使用。Ralph Loop 是无人值守的自动循环——每次迭代都是全新会话，不会因为上下文过长而退化。

  

### Q: 每次循环都是新会话，那之前的进度不会丢吗？

  

不会。代码改动保存在文件系统里（Git 可追踪），护栏写在 CLAUDE.md 里。每一轮新会话会读取最新的代码和 CLAUDE.md，相当于带着记忆重新开始。

  

### Q: 要跑多久？

  

取决于任务复杂度。简单的 bug 修复可能 2-3 轮（几分钟），完整功能开发可能 10-30 轮（几小时）。

  

### Q: 会不会陷入死循环？

  

有可能。建议：

- 在 PROMPT.md 中设定完成信号（如 `RALPH_COMPLETE`）

- 脚本中加最大迭代次数限制

- 定期检查日志

  

### Q: 能同时跑多个 Ralph Loop 吗？

  

可以，但每个应该在**不同的 Git 分支**上，避免文件冲突。

  

---

  

## 参考资源

  

- [Geoffrey Huntley 的原始演示](https://www.youtube.com/watch?v=6w65b8HWU8g)

- [Ralph Loop Setup Plugin (GitHub)](https://github.com/MarioGiancini/ralph-loop-setup)

- [Ralph Wiggum: The Dumbest Smart Way to Run Coding Agents](https://sidbharath.com/blog/ralph-wiggum-claude-code/)

- [Easy-Vibe 教程：如何让 Claude Code 长时间工作](https://datawhalechina.github.io/easy-vibe/zh-cn/stage-3/core-skills/long-running-tasks/)

- [Steve Kinney: Entering the Mind of Ralph Wiggum](https://stevekinney.com/writing/the-ralph-loop)