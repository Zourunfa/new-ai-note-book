# Claude Code Skills 完整教学指南

## 目录
- [什么是 Skills](#什么是-skills)
- [Skills 的核心概念](#skills-的核心概念)
- [Skills 管理](#skills-管理)
- [Skills 使用方法](#skills-使用方法)
- [常用 Skills 介绍](#常用-skills-介绍)
- [最佳实践](#最佳实践)
- [常见问题解答](#常见问题解答)

---

## 什么是 Skills

### 定义
**Skills** 是 Claude Code 的可扩展功能模块，类似于代码编辑器的插件系统。它们是预定义的提示词和工作流，可以为特定任务提供专业的解决方案。

### 特点
- **可重用性**：一次创建，多次使用
- **专业化**：针对特定领域或任务优化
- **可分享**：可以发布和安装他人创建的 Skills
- **简化操作**：将复杂任务简化为单个命令

---

## Skills 的核心概念

### 1. Skill 类型
- **用户可调用 Skills（User-Invocable）**：通过斜杠命令直接调用
- **系统 Skills**：由 Claude Code 自动触发
- **组合 Skills**：可以调用其他工具和 Skills

### 2. Skill 构成
```yaml
name: skill-name          # Skill 唯一标识
description: 简短描述      # 功能说明
author: 作者信息           # 创建者
version: 版本号            # 版本管理
prompts:                  # 提示词模板
  - 触发条件和响应内容
```

### 3. 触发机制
- **显式触发**：用户通过 `/skillname` 调用
- **隐式触发**：系统根据上下文自动识别并触发
- **条件触发**：满足特定条件时自动执行

---

## Skills 管理

### 查看可用 Skills

#### 列出所有 Skills
```bash
# 查看所有已安装的 Skills
/skills

# 或者通过询问
"有哪些可用的 skills？"
"列出所有 skills"
```

#### 查看 Skill 详情
```bash
# 获取特定 Skill 的信息
"/skill 技能名称"

# 示例
"/commit"
"/review-pr 123"
```

### 安装新 Skills

#### 从官方源安装
```bash
# Claude Code 会自动从官方仓库搜索和安装
"找到并安装处理 PDF 的 skill"
"搜索 git 相关的 skills"
```

#### 手动安装 Skill 文件
1. 将 Skill 文件放置在正确的目录：
   - **全局**：`~/.claude/skills/`
   - **项目级**：`.claude/skills/`

2. Skill 文件示例：
```yaml
# .claude/skills/my-skill.md
---
name: my-custom-skill
description: 我的自定义技能
author: Your Name
version: 1.0.0
---

# 自定义 Skill

当用户请求 [特定功能] 时，执行以下操作：

1. 步骤一
2. 步骤二
3. 步骤三
```

### 创建自定义 Skills

#### 基本结构
```markdown
---
name: my-skill
description: 简短描述这个技能的作用
author: Your Name <email@example.com>
version: 1.0.0
---

# 技能标题

## 触发条件
当用户提到 "关键词" 或请求 [特定功能] 时触发此技能。

## 执行步骤
1. 分析用户请求
2. 执行相关操作
3. 返回结果
```

#### 高级示例：代码审查 Skill
```markdown
---
name: code-review
description: 执行全面的代码审查，检查安全性、性能和代码质量
author: DevTeam
version: 2.0.0
---

# 代码审查 Skill

## 触发条件
- 用户请求 "代码审查"
- 用户说 "review my code"
- 创建 Pull Request 时

## 审查清单
1. **安全性检查**
   - SQL 注入风险
   - XSS 漏洞
   - 认证/授权问题

2. **代码质量**
   - 命名规范
   - 代码重复
   - 复杂度分析

3. **性能考虑**
   - 算法效率
   - 资源使用
   - 缓存策略

## 输出格式
- 严重问题（阻塞）
- 改进建议（推荐）
- 最佳实践建议
```

### 更新和删除 Skills

#### 更新 Skill
```bash
# 重新安装最新版本
"更新 [skill-name] skill"

# 或手动编辑文件后重新加载
```

#### 删除 Skill
```bash
# 删除项目级 Skill
rm .claude/skills/skill-name.md

# 删除全局 Skill
rm ~/.claude/skills/skill-name.md
```

---

## Skills 使用方法

### 基本调用

#### 1. 斜杠命令
```bash
# 直接调用
/commit
/review-pr 123
/pdf analyze document.pdf

# 带参数调用
/skill-name arg1 arg2
```

#### 2. 自然语言触发
```bash
# 描述性请求
"帮我创建一个 commit"
"审查这个 pull request"
"分析这个 PDF 文件"
```

### 带参数的 Skills

#### 传递参数
```bash
# 单个参数
/commit -m "Fix authentication bug"

# 多个参数
/review-pr --pr-number 123 --strict-mode

# JSON 格式参数
/deploy '{"env":"production","version":"1.2.3"}'
```

### Skill 链式调用

#### 组合多个 Skills
```bash
# 顺序执行
/test && /commit -m "Add tests"

# 条件执行
/build || /notify-build-failure
```

---

## 常用 Skills 介绍

### 1. `/commit` - Git 提交
**功能**：自动生成规范的 Git 提交信息

**使用示例**：
```bash
/commit                    # 自动分析更改并生成提交信息
/commit -m "自定义信息"     # 使用自定义信息
/commit --amend           # 修改最后一次提交
```

**适用场景**：
- 日常代码提交
- 需要规范提交信息的团队
- 自动化提交工作流

### 2. `/review-pr` - Pull Request 审查
**功能**：全面审查 PR 的代码质量、安全性和最佳实践

**使用示例**：
```bash
/review-pr 123                    # 审查 PR #123
/review-pr 123 --strict           # 严格模式审查
/review-pr --focus security       # 专注安全性审查
```

**审查内容**：
- 代码质量
- 安全漏洞
- 性能问题
- 测试覆盖
- 文档完整性

### 3. `/pdf` - PDF 处理
**功能**：分析、提取和处理 PDF 文档内容

**使用示例**：
```bash
/pdf analyze document.pdf                    # 分析文档
/pdf extract tables report.pdf               # 提取表格
/pdf summarize research-paper.pdf             # 生成摘要
/pdf convert document.pdf --to markdown       # 转换格式
```

**使用场景**：
- 学术研究
- 文档分析
- 数据提取
- 格式转换

### 4. `/simplify` - 代码简化
**功能**：审查和优化代码质量

**使用示例**：
```bash
/simplify                              # 简化当前选中的代码
/simplify src/components/Button.tsx    # 简化指定文件
/simplify --aggressive                 # 激进简化模式
```

**优化内容**：
- 消除重复代码
- 改进可读性
- 提升性能
- 应用设计模式

### 5. `/loop` - 定时任务
**功能**：设置周期性执行的任务

**使用示例**：
```bash
/loop 5m /status                    # 每5分钟检查状态
/loop 1h /run-tests                 # 每小时运行测试
/loop stop                          # 停止循环
```

**使用场景**：
- 定期检查
- 持续监控
- 定时测试

### 6. 前端开发 Skills

#### `/frontend-design`
**功能**：创建高质量的前端界面

```bash
/frontend-design "创建一个登录页面"
/frontend-design --with-animation
```

#### `/slides-generator`
**功能**：生成演示文稿

```bash
/slides "项目进展报告"
/slides --theme dark --format pdf
```

### 7. 后端开发 Skills

#### `/claude-api`
**功能**：使用 Claude API 构建应用

```bash
/claude-api init
/claude-api add-endpoint /chat
```

### 8. Figma 相关 Skills

#### `/figma:implement-design`
**功能**：将 Figma 设计转换为代码

```bash
/figma:implement-design [figma-url]
/figma:implement-design --framework react
```

#### `/figma:code-connect-components`
**功能**：连接 Figma 组件到代码

```bash
/figma:code-connect [component-name]
```

---

## 最佳实践

### 1. Skills 选择原则

#### 选择合适的 Skill
- **明确需求**：清楚知道要解决什么问题
- **检查现有**：先查看是否已有合适的 Skill
- **考虑维护**：选择活跃维护的 Skills
- **查看评价**：参考其他用户的反馈

### 2. 自定义 Skills 开发原则

#### 命名规范
```yaml
# 好的命名
name: code-reviewer
name: test-generator

# 避免的命名
name: my-skill-1
name: temp-skill
```

#### 描述清晰
```yaml
# 好的描述
description: "审查 Python 代码的安全性和性能问题"

# 模糊的描述
description: "审查代码"
```

#### 版本管理
```yaml
# 遵循语义化版本
version: 1.0.0    # 初始版本
version: 1.1.0    # 新增功能
version: 1.1.1    # Bug 修复
version: 2.0.0    # 重大变更
```

### 3. 工作流集成

#### Git 工作流
```bash
# 开发前
/branch-feature new-feature

# 开发中
/test && /lint

# 提交时
/commit

# 创建 PR 后
/review-pr $PR_NUMBER
```

#### CI/CD 集成
```yaml
# .github/workflows/claude-skills.yml
name: Claude Skills
on: [pull_request]
jobs:
  review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Claude Code Review
        run: /review-pr ${{ github.event.pull_request.number }}
```

### 4. 性能优化

#### 缓存策略
```yaml
# 在 Skill 中使用缓存
---
name: cached-analysis
description: 带缓存的分析工具
cache:
  ttl: 3600  # 缓存1小时
---
```

#### 并行处理
```bash
# 并行执行多个 Skills
/test & /lint & /security-check
```

### 5. 错误处理

#### 优雅降级
```markdown
## 错误处理
如果主要工具失败：
1. 尝试备用方法
2. 提供清晰的错误信息
3. 建议可能的解决方案
```

---

## 常见问题解答

### Q1: Skill 没有被触发？
**解决方案**：
1. 检查 Skill 文件是否在正确位置
2. 验证 YAML 头部格式是否正确
3. 查看触发条件是否匹配
4. 重启 Claude Code

### Q2: 如何调试 Skill？
**调试步骤**：
```bash
# 1. 检查 Skill 语法
/validate-skill skill-name

# 2. 查看日志
/tail-logs --skill skill-name

# 3. 测试触发
/test-skill skill-name --dry-run
```

### Q3: Skills 可以调用其他 Skills 吗？
**答案**：可以
```markdown
## 示例：主 Skill 调用子 Skills

当用户请求 "完整分析" 时：
1. 执行 /security-scan
2. 执行 /performance-check
3. 执行 /code-quality-review
4. 汇总所有结果
```

### Q4: 如何分享自定义 Skills？
**方法**：
1. **GitHub 仓库**：创建公开仓库分享
2. **npm 包**：发布为 npm 包
3. **直接分享**：分享 .md 文件

### Q5: Skills 和 Plugins 有什么区别？
| 特性 | Skills | Plugins |
|------|--------|---------|
| 复杂度 | 简单提示词 | 完整功能模块 |
| 能力 | 文本处理 | 可执行任意代码 |
| 安装 | 复制文件 | 完整安装流程 |
| 权限 | 受限 | 系统级权限 |

### Q6: 如何更新 Skills？
```bash
# 更新所有官方 Skills
/update-skills --all

# 更新特定 Skill
/update-skill skill-name

# 查看过期 Skills
/list-skills --outdated
```

### Q7: Skill 执行超时怎么办？
**解决方案**：
```yaml
# 在 Skill 中设置超时
timeout: 300  # 5分钟超时

on_timeout:
  - 保存当前进度
  - 返回部分结果
  - 建议后续操作
```

---

## 高级用法

### 1. 条件 Skills
```markdown
---
name: conditional-skill
description: 根据条件执行不同操作
conditions:
  - if: file_exists("package.json")
    then: use_node_workflow()
  - if: file_exists("requirements.txt")
    then: use_python_workflow()
---
```

### 2. 交互式 Skills
```markdown
---
name: interactive-setup
description: 引导式项目配置
interactive: true
questions:
  - name: project_type
    prompt: "项目类型是什么？"
    options: [web, mobile, api]
  - name: use_typescript
    prompt: "使用 TypeScript？"
    type: boolean
---
```

### 3. 多语言 Skills
```markdown
---
name: multilingual-doc
description: 多语言文档生成
languages:
  - en: English
  - zh: 中文
  - ja: 日本語
---
```

---

## 资源和参考

### 官方资源
- [Claude Code 官方文档](https://docs.anthropic.com/claude-code)
- [Skills 开发指南](https://docs.anthropic.com/claude-code/skills)
- [社区 Skills 仓库](https://github.com/anthropics/claude-code-skills)

### 社区资源
- [Awesome Claude Code Skills](https://github.com/awesome-claude-code/skills)
- [Skills 模板集合](https://claude-code-templates.dev)
- [用户分享论坛](https://discuss.anthropic.com)

### 学习路径
1. **初级**：使用内置 Skills
2. **中级**：创建简单自定义 Skills
3. **高级**：开发复杂的交互式 Skills
4. **专家**：贡献 Skills 到社区

---

## 总结

Skills 是 Claude Code 强大的扩展机制，掌握 Skills 的使用可以显著提升开发效率：

### 核心要点
- ✅ **理解概念**：Skills 是可重用的专业功能模块
- ✅ **学会管理**：安装、创建、更新和删除 Skills
- ✅ **熟练使用**：通过命令和自然语言触发 Skills
- ✅ **遵循最佳实践**：规范化开发和维护 Skills
- ✅ **持续学习**：关注社区新 Skills 和最佳实践

### 下一步行动
1. 尝试使用内置的 `/commit` 和 `/review-pr` Skills
2. 创建一个简单的自定义 Skill
3. 探索社区 Skills，找到适合你的工具
4. 分享你的 Skills 到社区

---

*最后更新：2026-03-25*
*版本：1.0.0*
