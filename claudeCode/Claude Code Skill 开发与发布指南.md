# Claude Code Skill 开发与发布指南

## 🚀 快速发布：让用户可以通过命令直接安装您的 Skill

本节介绍如何将 Skill 发布到 npm，让其他用户可以通过简单的命令安装使用。

### 完整发布流程（5 分钟）

#### 步骤 1：创建 npm 包项目

```bash
# 创建项目目录
mkdir claude-skill-my-skill
cd claude-skill-my-skill

# 初始化 npm 项目
npm init -y
```

#### 步骤 2：创建项目结构

```
claude-skill-my-skill/
├── package.json           # npm 包配置
├── README.md              # 使用说明
└── skills/                # Skill 文件目录
    └── my-skill.md        # 您的 Skill 文件
```

#### 步骤 3：配置 package.json

**关键配置字段说明**：

```json
{
  "name": "claude-skill-my-skill",
  "version": "1.0.0",
  "description": "My awesome Claude Code skill for automation",
  "keywords": [
    "claude-code",
    "claude-skill",
    "automation",
    "developer-tools"
  ],
  "author": "Your Name <you@example.com>",
  "license": "MIT",
  "repository": {
    "type": "git",
    "url": "https://github.com/yourusername/claude-skill-my-skill.git"
  },
  "claude": {
    "skills": [
      "skills/my-skill.md"
    ]
  },
  "files": [
    "skills"
  ]
}
```

**必填字段说明**：
- `name`：包名，建议使用 `claude-skill-` 前缀
- `claude.skills`：**最重要**，指定 Skill 文件路径
- `files`：指定要包含在 npm 包中的文件

#### 步骤 4：创建 Skill 文件

创建 `skills/my-skill.md`：

```markdown
---
name: my-skill
description: 简短描述这个技能的功能
author: Your Name <you@example.com>
version: 1.0.0
---

# 我的技能

这里是技能的具体内容...
```

#### 步骤 5：发布到 npm

```bash
# 登录 npm（首次需要）
npm login

# 发布包
npm publish

# 如果是公共包（推荐）
npm publish --access public
```

#### 步骤 6：用户安装使用

**用户只需要运行以下命令**：

```bash
# 全局安装 Skill
npm install -g claude-skill-my-skill

# 在 Claude Code 中直接使用
/my-skill
```

就这么简单！用户无需手动配置任何文件。

---

### 📦 多个 Skill 的 npm 包

如果您想在同一个 npm 包中包含多个 Skill：

**项目结构**：
```
claude-skills-myteam/
├── package.json
├── README.md
└── skills/
    ├── code-review.md
    ├── deploy.md
    └── test-generator.md
```

**package.json 配置**：
```json
{
  "name": "claude-skills-myteam",
  "claude": {
    "skills": [
      "skills/code-review.md",
      "skills/deploy.md",
      "skills/test-generator.md"
    ]
  },
  "files": ["skills"]
}
```

**用户安装后可以使用所有 Skill**：
```bash
npm install -g claude-skills-myteam

# 在 Claude Code 中使用
/code-review
/deploy environment=production
/test-generator
```

---

### 🎯 发布检查清单

发布前请确认：

- [ ] **包名唯一**：在 npm 搜索确认没有重名
- [ ] **Skill 文件格式正确**：包含 YAML frontmatter
- [ ] **描述清晰**：description 和 keywords 准确描述功能
- [ ] **README 完整**：包含使用示例和截图
- [ ] **License 指定**：推荐使用 MIT
- [ ] **仓库链接**：关联 GitHub 仓库
- [ ] **本地测试**：本地模拟安装测试

---

### 🔍 自动安装原理

当用户运行 `npm install -g` 后，Claude Code 会自动：

1. 读取全局安装的 npm 包
2. 检查 `package.json` 中的 `claude.skills` 字段
3. 自动将 Skill 文件链接到 Claude Code 的技能库
4. 用户可以直接使用 `/skill-name` 调用

**无需手动配置！**

---

### 📝 完整示例：创建一个代码格式化 Skill

让我带您完整创建一个可发布的 Skill：

**1. 创建项目**：
```bash
mkdir claude-skill-formatter
cd claude-skill-formatter
npm init -y
```

**2. 编辑 package.json**：
```json
{
  "name": "claude-skill-formatter",
  "version": "1.0.0",
  "description": "Auto-format code using project's linting configuration",
  "keywords": ["claude-code", "formatter", "linting"],
  "author": "Your Name",
  "license": "MIT",
  "claude": {
    "skills": ["skills/format.md"]
  },
  "files": ["skills"],
  "repository": {
    "type": "git",
    "url": "https://github.com/yourusername/claude-skill-formatter.git"
  }
}
```

**3. 创建 skills 目录和文件**：
```bash
mkdir skills
```

创建 `skills/format.md`：
```markdown
---
name: format
description: 自动格式化代码项目
author: Your Name
version: 1.0.0
parameters:
  - name: check-only
    type: boolean
    default: false
    description: 仅检查不修复
---

# 代码格式化

请执行以下操作：

{{#if check-only}}
## 仅检查格式
运行以下命令检查代码格式：
```bash
npm run format:check
```

如果发现问题，请列出需要修复的文件。
{{else}}
## 格式化代码
1. 运行格式化命令：
   ```bash
   npm run format
   ```

2. 格式化后检查结果：
   ```bash
   npm run format:check
   ```

3. 如果格式化失败，请手动修复剩余问题
{{/if}}
```

**4. 创建 README.md**：
```markdown
# Claude Code Formatter Skill

自动格式化代码项目的 Claude Code 技能。

## 安装

```bash
npm install -g claude-skill-formatter
```

## 使用

在 Claude Code 中：

```
/format              # 格式化代码
/format check-only   # 仅检查格式
```

## 功能特性

- 自动检测项目配置（Prettier/ESLint）
- 支持检查和修复两种模式
- 适用于 JavaScript/TypeScript 项目

## 开发

```bash
# 本地测试
npm link

# 发布
npm publish --access public
```
```

**5. 发布**：
```bash
# 登录 npm
npm login

# 发布
npm publish --access public
```

**6. 用户使用**：
```bash
# 安装
npm install -g claude-skill-formatter

# 在 Claude Code 中
/format
```

---

## 📚 什么是 Claude Code Skill

**Skill（技能）** 是 Claude Code 的可重用提示词模板和工作流程。通过创建自定义 Skill，您可以将复杂的任务、最佳实践和团队标准封装成易于使用的命令。

### Skill vs 插件（Plugin）

| 特性 | Skill | 插件（Plugin/MCP） |
|-----|-------|------------------|
| **本质** | 提示词模板 | 独立的服务进程 |
| **能力** | 组织和优化提示词 | 扩展系统功能 |
| **开发难度** | 简单 | 中等 |
| **外部依赖** | 无 | 需要运行时环境 |
| **适用场景** | 工作流自动化、团队规范 | API 集成、数据处理 |
| **安装方式** | npm/copy 文件 | settings.json 配置 |

### Skill 的基本结构

#### Skill 文件位置

**全局 Skills**（所有项目可用）：
```
~/.config/claude-code/skills/              # 全局 Skills
├── my-skill.md                            # 单文件 Skill
└── my-complex-skill/                      # 多文件 Skill
    ├── skill.md                           # 主文件
    ├── examples/                          # 示例
    └── templates/                         # 模板
```

**项目级 Skills**（仅当前项目）：
```
<Project>/.claude/skills/                  # 项目级 Skills
└── project-skill.md
```

**npm 安装的 Skills**（自动链接）：
```
~/.npm/global/lib/node_modules/claude-skill-*/
└── skills/
    └── *.md
```

#### Skill 元数据

每个 Skill 必须包含元数据块（YAML frontmatter）：

```markdown
---
name: deploy
description: 自动化部署应用到生产环境
author: Your Name <you@example.com>
version: 1.0.0
parameters:
  - name: environment
    description: 部署环境（staging/production）
    required: true
    default: staging
  - name: branch
    description: 要部署的分支
    required: false
---

这里是 Skill 的具体内容...
```

**元数据字段说明**：
- `name`：Skill 名称，用于调用（必填）
- `description`：简短描述（必填）
- `author`：作者信息
- `version`：版本号
- `parameters`：参数列表
  - `name`：参数名
  - `description`：参数描述
  - `required`：是否必填
  - `default`：默认值
  - `type`：参数类型（string/boolean/number/array）
  - `enum`：枚举值

---

## 创建您的第一个 Skill

### 步骤 1：确定 Skill 用途

一个好的 Skill 应该：
- ✅ 解决重复性任务
- ✅ 封装团队最佳实践
- ✅ 有明确的输入输出
- ✅ 名称简洁易懂

**示例用例**：
- 代码审查流程
- 部署流程
- 测试生成
- 文档生成
- 代码重构模式

### 步骤 2：创建 Skill 文件

#### 示例：简单的代码审查 Skill

创建文件 `~/.config/claude-code/skills/code-review.md`：

```markdown
---
name: review
description: 执行全面的代码审查，检查安全性、性能和可维护性
author: Your Team
version: 1.0.0
parameters:
  - name: scope
    description: 审查范围（当前文件/整个项目）
    required: false
    default: current
---

# 代码审查任务

你是一位经验丰富的代码审查员。请执行以下审查步骤：

## 1. 安全性检查
- 检查 SQL 注入风险
- 检查 XSS 漏洞
- 验证输入验证
- 检查敏感信息泄露

## 2. 代码质量
- 代码可读性
- 命名规范
- 代码重复
- 复杂度分析

## 3. 性能考虑
- 算法效率
- 资源使用
- 缓存策略
- 数据库查询优化

## 4. 最佳实践
- 错误处理
- 日志记录
- 测试覆盖
- 文档完整性

请提供具体的改进建议，并按优先级排序。
```

### 步骤 3：测试 Skill

```bash
# 在 Claude Code 中测试
/review

# 带参数测试
/review scope=project
```

---

## 高级 Skill 开发

### 多文件 Skill 结构

对于复杂的 Skill，可以使用目录结构：

```
~/.config/claude-code/skills/full-stack-test/
├── skill.md                    # 主文件（包含元数据）
├── prompt.md                   # 主提示词
├── examples/
│   ├── frontend-test.md        # 前端测试示例
│   └── backend-test.md         # 后端测试示例
└── templates/
    ├── test-file.template.js   # 测试文件模板
    └── config.template.json    # 配置模板
```

**主文件 (skill.md)**：
```markdown
---
name: fullstack-test
description: 为全栈项目生成完整的测试套件
version: 1.0.0
---

{{include:prompt.md}}
```

**提示词文件 (prompt.md)**：
```markdown
# 全栈测试生成

你是一位全栈测试专家。根据项目类型生成相应的测试...

## 前端测试
{{include:examples/frontend-test.md}}

## 后端测试
{{include:examples/backend-test.md}}

## 使用模板
测试文件应基于以下模板：
{{include:templates/test-file.template.js}}
```

### 条件逻辑

使用参数实现条件逻辑：

```markdown
---
name: deploy
description: 部署应用到指定环境
parameters:
  - name: environment
    description: 部署环境
    required: true
    default: staging
  - name: skip-tests
    description: 是否跳过测试
    type: boolean
    default: false
---

# 部署流程

{{#if skip-tests}}
⚠️ 警告：测试将被跳过
{{/if}}

{{#if environment == "production"}}
## 生产环境部署清单
- [ ] 运行完整测试套件
- [ ] 备份数据库
- [ ] 通知团队
- [ ] 执行蓝绿部署
{{else}}
## {{environment}} 环境部署
- [ ] 运行必要测试
- [ ] 部署到 {{environment}}
- [ ] 验证部署
{{/if}}
```

### 引用其他 Skill

Skill 可以组合使用：

```markdown
---
name: release
description: 完整的发布流程
---

# 发布流程

## 步骤 1：代码审查
{{skill:review}}

## 步骤 2：运行测试
{{skill:test scope=full}}

## 步骤 3：构建
执行生产构建...

## 步骤 4：部署
{{skill:deploy environment=production}}

## 步骤 5：发布通知
生成发布说明...
```

## Skill 参数详解

### 参数类型

```yaml
parameters:
  # 字符串参数
  - name: framework
    type: string
    description: 前端框架
    enum: [react, vue, angular]
    default: react

  # 数字参数
  - name: port
    type: number
    description: 端口号
    default: 3000

  # 布尔参数
  - name: verbose
    type: boolean
    description: 详细输出
    default: false

  # 数组参数
  - name: plugins
    type: array
    description: 启用的插件列表

  # 对象参数
  - name: config
    type: object
    description: 配置对象
```

### 参数验证

```markdown
---
name: create-component
description: 创建新的 UI 组件
parameters:
  - name: name
    required: true
    pattern: ^[A-Z][a-zA-Z]*$
    description: 组件名称（PascalCase）

  - name: type
    enum: [functional, class]
    default: functional

  - name: with-styles
    type: boolean
    default: true
---

{{#if name matches pattern}}
创建组件：{{name}}
{{else}}
❌ 错误：组件名称必须是 PascalCase 格式
{{/if}}
```

## 实用 Skill 示例库

### 1. 组件生成器

```markdown
---
name: component
description: 快速创建 React 组件及配套文件
author: Frontend Team
version: 2.0.0
parameters:
  - name: name
    required: true
    description: 组件名称（PascalCase）
  - name: path
    description: 组件目录路径
    default: src/components
  - name: with-tests
    type: boolean
    default: true
  - name: with-stories
    type: boolean
    default: false
  - name: styling
    enum: [css, css-modules, styled-components, tailwind]
    default: css
---

# 创建 React 组件

请为 `{{name}}` 组件创建以下文件结构：

```
{{path}}/{{name}}/
├── index.tsx              # 组件主文件
├── index.test.tsx         # 测试文件（{{#if with-tests}}已包含{{/if}})
├── index.stories.tsx      # Storybook 文件（{{#if with-stories}}已包含{{/if}})
└── styles.{{styling}}     # 样式文件
```

## 组件要求

1. **TypeScript**：使用严格的类型定义
2. **Props 接口**：命名为 `{{name}}Props`
3. **默认导出**：使用 `export default`
4. **文档注释**：包含 JSDoc 注释
5. **样式方案**：使用 {{styling}}

## 组件模板

```tsx
import React from 'react';
{{#if styling == 'css-modules'}}
import styles from './styles.{{styling}}';
{{/if}}

interface {{name}}Props {
  // TODO: 定义 props
}

/**
 * {{name}} 组件
 * TODO: 添加组件描述
 */
export const {{name}}: React.FC<{{name}}Props> = (props) => {
  return (
    <div className="{{#if styling == 'css-modules'}}styles.container{{else}}{{name}}{{/if}}">
      <!-- 组件内容 -->
    </div>
  );
};

export default {{name}};
```

请创建这些文件并确保它们通过 TypeScript 类型检查。
```

### 2. API 端点生成器

```markdown
---
name: api-endpoint
description: 创建 Express.js API 端点及配套文件
version: 1.0.0
parameters:
  - name: route
    required: true
    description: API 路由（如 /users/:id）
  - name: method
    enum: [GET, POST, PUT, PATCH, DELETE]
    default: GET
  - name: model
    description: 关联的数据模型
  - name: auth
    type: boolean
    default: true
    description: 是否需要认证
---

# 创建 API 端点

## 路由信息
- **方法**：{{method}}
- **路径**：{{route}}
- **认证**：{{#if auth}}需要{{else}}不需要{{/if}}

## 文件结构

```
src/api/{{method}}{{route}}/
├── index.ts           # 路由处理器
├── controller.ts      # 业务逻辑
├── validator.ts       # 请求验证
├── service.ts         # 数据访问层
└── index.test.ts      # 测试文件
```

## 实现要求

1. **输入验证**：使用验证中间件
2. **错误处理**：统一的错误处理
3. **状态码**：正确的 HTTP 状态码
4. **文档**：OpenAPI/Swagger 注释
5. **测试**：单元测试和集成测试
{{#if auth}}
6. **认证**：JWT 验证中间件
{{/if}}

## Swagger 文档模板

```typescript
/**
 * @openapi
 * {{route}}:
 *   {{method|toLowerCase}}:
 *     summary: {{#if model}}{{model}} {{/if}}端点
 *     {{#if auth}}security:
 *       - bearerAuth: []
 *     {{/if}}responses:
 *       200:
 *         description: 成功
 *       401:
 *         description: 未授权
 *       500:
 *         description: 服务器错误
 */
```

请创建完整的端点实现。
```

### 3. Git 工作流 Skill

```markdown
---
name: git-workflow
description: 规范的 Git 工作流助手
version: 1.0.0
parameters:
  - name: action
    enum: [start, finish, review, sync]
    required: true
    description: 工作流动作
  - name: branch-type
    enum: [feature, bugfix, hotfix, release]
    default: feature
    description: 分支类型
  - name: ticket
    description: 关联的工单号
---

# Git 工作流助手

{{#if action == "start"}}
## 开始新分支

请执行以下步骤：

1. **同步主分支**
   ```bash
   git checkout main
   git pull origin main
   ```

2. **创建新分支**
   ```bash
   git checkout -b {{branch-type}}/{{#if ticket}}{{ticket}}-{{/if}}{{ticket}}
   ```

3. **推送到远程**
   ```bash
   git push -u origin HEAD
   ```

分支命名规范：
- feature/描述性名称
- bugfix/TICKET-号-描述
- hotfix/TICKET-号-紧急修复
- release/版本号

{{/if}}

{{#if action == "finish"}}
## 完成功能开发

检查清单：

- [ ] 代码已通过本地测试
- [ ] 已添加/更新测试
- [ ] 代码已格式化
- [ ] 提交信息清晰
- [ ] 已更新相关文档

执行命令：
```bash
git add .
git commit -m "feat: 完成功能描述"
git push
```

{{/if}}

{{#if action == "review"}}
## 代码审查准备

1. **创建 Pull Request**
   ```bash
   gh pr create --title "简短标题" --body "详细描述"
   ```

2. **PR 模板**
   ```
   ## 变更类型
   - [ ] 新功能
   - [ ] Bug 修复
   - [ ] 重构
   - [ ] 文档更新

   ## 测试
   - [ ] 单元测试通过
   - [ ] 集成测试通过
   - [ ] 手动测试完成

   ## 工单关联
   关联工单：{{#if ticket}}#{{ticket}}{{/if}}
   ```

{{/if}}

{{#if action == "sync"}}
## 同步分支

```bash
# 获取最新变更
git fetch origin

# 变基到主分支
git rebase origin/main

# 解决冲突（如有）
# git mergetool

# 推送更新
git push --force-with-lease
```

{{/if}}
```

### 4. 文档生成器

```markdown
---
name: docs
description: 为代码生成专业文档
version: 1.0.0
parameters:
  - name: target
    enum: [readme, api, changelog, contributing]
    required: true
  - name: format
    enum: [markdown, html, rst]
    default: markdown
---

# 文档生成器

{{#if target == "readme"}}
## README.md 生成

请为当前项目生成完整的 README.md，包含：

1. **项目标题和徽章**
   - 项目名称
   - Build/CI 徽章
   - 版本徽章
   - License 徽章

2. **简介**
   - 项目概述
   - 主要特性
   - 使用场景

3. **快速开始**
   - 安装步骤
   - 配置说明
   - 示例代码

4. **文档目录**
   - API 文档链接
   - 贡献指南
   - 许可证信息

5. **支持与反馈**
   - 问题反馈
   - 贡献方式
   - 致谢

{{/if}}

{{#if target == "api"}}
## API 文档生成

请为项目生成 API 文档，包括：

1. **概述**
   - API 基础信息
   - 认证方式
   - 请求格式

2. **端点列表**
   - 每个端点的详细信息
   - 请求/响应示例
   - 错误代码说明

3. **数据模型**
   - 数据结构定义
   - 字段说明
   - 验证规则

{{/if}}

{{#if target == "changelog"}}
## 变更日志生成

根据 Git 提交历史生成 CHANGELOG.md：

格式遵循 [Keep a Changelog](https://keepachangelog.com/)：

```markdown
# Changelog

## [Unreleased]

### Added
- 新功能列表

### Changed
- 变更列表

### Deprecated
- 废弃功能

### Removed
- 移除功能

### Fixed
- 修复列表

### Security
- 安全修复
```

{{/if}}

{{#if target == "contributing"}}
## 贡献指南生成

创建 CONTRIBUTING.md，包含：

1. **如何贡献**
   - 报告 Bug
   - 提出功能建议
   - 提交 Pull Request

2. **开发流程**
   - 环境设置
   - 代码规范
   - 测试要求

3. **代码风格**
   - linting 规则
   - 格式化配置
   - 命名约定

4. **提交规范**
   - Commit 消息格式
   - PR 模板
   - 审查流程

{{/if}}
```

## 其他发布方式

### 方式 2：本地发布（团队内部）

**步骤**：

1. **创建团队共享仓库**
   ```bash
   mkdir team-skills
   cd team-skills
   git init
   ```

2. **添加 Skill 文件**
   ```
   team-skills/
   └── skills/
       ├── code-review.md
       ├── deploy.md
       └── test.md
   ```

3. **团队成员安装**
   ```bash
   # 克隆到本地
   git clone https://github.com/your-team/team-skills.git ~/.config/claude-code/skills/team

   # 或者符号链接
   ln -s /path/to/team-skills/skills/* ~/.config/claude-code/skills/
   ```

4. **更新技能**
   ```bash
   cd ~/.config/claude-code/skills/team
   git pull
   ```

### 方式 3：通过配置文件分发

**在项目根目录创建 `.claude/custom-skills.json`**：

```json
{
  "skills": {
    "team-review": {
      "source": "https://raw.githubusercontent.com/your-team/skills/main/code-review.md",
      "version": "1.0.0"
    },
    "deploy-prod": {
      "source": "./local-skills/deploy.md"
    }
  }
}
```

## Skill 最佳实践

### 1. 命名规范

- ✅ 使用简短、描述性的名称
- ✅ 使用小写和连字符：`code-review`、`deploy-staging`
- ✅ 避免冲突：使用前缀如 `team-`、`company-`
- ❌ 避免通用名称：`test`、`run`、`do`

### 2. 版本管理

使用语义化版本（Semantic Versioning）：

```yaml
---
version: 2.1.3
---
```

- **MAJOR**：不兼容的变更
- **MINOR**：向后兼容的功能
- **PATCH**：向后兼容的 bug 修复

### 3. 文档化

为 Skill 提供清晰的文档：

```markdown
---
name: my-skill
description: 一句话描述技能功能
longDescription: |
  详细描述技能的功能、使用场景和注意事项。

  ## 使用示例
   /my-skill param=value

  ## 输出
  描述技能生成的输出内容
---
```

### 4. 错误处理

```markdown
---
name: risky-operation
description: 执行有风险的操作
parameters:
  - name: confirm
    type: boolean
    required: true
---

{{#if !confirm}}
❌ 错误：必须确认才能执行此操作
请使用：/risky-operation confirm=true
{{/if}}
```

### 5. 测试 Skill

创建测试用例：

```markdown
---
name: test-my-skill
description: 测试 my-skill 的各种场景
---

# 测试场景

## 测试 1：基本功能
输入：/my-skill param=value
预期：...

## 测试 2：边界情况
输入：/my-skill param=
预期：错误提示

## 测试 3：参数验证
输入：/my-skill invalid-param
预期：参数错误提示
```

## Skill 生态系统

### 官方技能库

访问 [claude-code/skills](https://github.com/anthropics/claude-code/tree/main/skills) 获取官方技能。

### 社区技能

搜索 npm 获取社区技能：

```bash
npm search claude-skill
```

### 贡献您的 Skill

1. **在 GitHub 上分享**
   - 创建仓库
   - 添加 `claude-skill` topic
   - 编写清晰的 README

2. **发布到 npm**
   ```bash
   npm publish --access public
   ```

3. **提交到官方列表**
   - 向 Claude Code 仓库提交 PR
   - 包含技能描述和使用示例

## 进阶主题

### Skill 调试

**启用调试模式**：

```bash
# 设置环境变量
export CLAUDE_CODE_DEBUG=1

# 查看技能执行日志
claude-code --verbose
```

**在 Skill 中添加调试输出**：

```markdown
---
name: debug-me
---

<!-- DEBUG: 当前参数 {{param}} -->
<!-- DEBUG: 上下文：{{context}} -->
```

### Skill 性能优化

- **减少文件引用**：避免过多的 `{{include}}`
- **缓存结果**：对于计算密集型操作
- **条件执行**：只在需要时执行特定部分

### Skill 安全性

**验证用户输入**：

```markdown
---
name: safe-delete
parameters:
  - name: path
    required: true
    pattern: ^\/tmp\/
---

{{#if path matches "^/tmp/"}}
删除临时文件：{{path}}
{{else}}
❌ 安全警告：只能删除 /tmp/ 下的文件
{{/if}}
```

**避免危险操作**：

```markdown
---
name: safe-operation
description: 永远不要在 Skill 中硬编码密钥或执行不可逆操作
---

⚠️ 警告：此技能需要人工确认
- 不会自动删除文件
- 不会直接推送到生产环境
- 不会暴露敏感信息
```

## 常见问题

**Q: Skill 无法被识别？**

A: 检查以下几点：
1. 文件是否在正确的目录（`~/.config/claude-code/skills/` 或 `.claude/skills/`）
2. 文件是否包含有效的 YAML frontmatter
3. 文件扩展名是否为 `.md`

**Q: 参数没有传递？**

A: 确保：
1. 参数名称正确（区分大小写）
2. 参数在 `parameters` 列表中已定义
3. 使用正确的语法：`/skill name=value`

**Q: 如何更新已安装的 Skill？**

A:
```bash
# 如果是 git clone 安装的
cd ~/.config/claude-code/skills/skill-name
git pull

# 如果是 npm 安装的
npm update -g claude-skill-name
```

**Q: npm 发布后用户无法使用？**

A: 确保：
1. `package.json` 中包含 `claude.skills` 字段
2. `files` 字段包含 `skills` 目录
3. Skill 文件路径正确
4. 用户全局安装后重启 Claude Code

## 资源链接

- **Claude Code 官方文档**：https://github.com/anthropics/claude-code
- **MCP 协议规范**：https://modelcontextprotocol.io
- **社区论坛**：https://community.anthropic.com
- **Skill 示例**：https://github.com/topics/claude-skill
- **npm 发布文档**：https://docs.npmjs.com/cli/publish

---

**现在就开始创建您的第一个 npm Skill 包，让全世界的开发者都能使用！** 🚀
