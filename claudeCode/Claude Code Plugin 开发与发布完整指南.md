# Claude Code Plugin 开发与发布完整指南

## 🚀 快速开始：5 分钟发布您的第一个 Plugin

本节将帮助您在 5 分钟内创建并发布一个 Claude Code Plugin（综合功能包），让用户可以通过简单的命令安装使用。

### Plugin 与其他组件的区别

在开始之前，了解 Plugin 与其他组件的区别：

| 组件 | 安装方式 | 内容 | 用途 |
|-----|---------|------|------|
| **Skill** | npm install | 单个提示词模板 | 特定任务自动化 |
| **MCP Server** | claude mcp add | 单个外部工具集成 | 连接外部服务 |
| **Plugin** | /plugin menu | **综合功能包** | **多功能组合** |

**Plugin 可以包含**：
- ✅ Skills（最多 5 个）
- ✅ 斜杠命令（最多 10 个）
- ✅ MCP 服务器（最多 3 个）
- ✅ SubAgent 定义（最多 2 个）
- ✅ Hooks（各种钩子）

### 用户安装方式

用户可以通过以下方式安装您的 Plugin：

```bash
# 浏览可用插件
/plugin menu

# 添加市场
/plugin marketplace add user/repo

# 安装插件
claude plugin install <plugin-name>

# 或在 Claude Code 中
/plugin install <plugin-name>
```

### 完整发布流程（5 分钟）

#### 步骤 1：创建 Plugin 项目结构

```bash
# 创建项目目录
mkdir claude-code-plugins
cd claude-code-plugins

# 创建插件目录
mkdir my-awesome-plugin
cd my-awesome-plugin
```

#### 步骤 2：创建项目结构

```
my-awesome-plugin/
├── plugin.json           # Plugin 配置文件（必需）
├── README.md             # 使用说明（必需）
├── skills/               # Skills 目录
│   ├── skill1.md
│   └── skill2.md
├── commands/             # 斜杠命令
│   └── my-command.md
├── mcp/                  # MCP 服务器配置
│   └── server.json
└── hooks/                # Hooks 配置
    └── hooks.json
```

#### 步骤 3：配置 plugin.json

**这是 Plugin 的核心配置文件**：

```json
{
  "name": "my-awesome-plugin",
  "version": "1.0.0",
  "description": "我的超棒插件 - 提供全栈开发辅助功能",
  "author": "Your Name <you@example.com>",
  "license": "MIT",
  "repository": {
    "type": "git",
    "url": "https://github.com/yourusername/claude-code-plugins"
  },
  "components": {
    "skills": [
      "skills/*.md"
    ],
    "commands": [
      "commands/*.md"
    ],
    "mcpServers": [
      "mcp/*.json"
    ],
    "subAgents": [],
    "hooks": "hooks/hooks.json"
  },
  "keywords": [
    "fullstack",
    "development",
    "productivity"
  ]
}
```

**关键字段说明**：
- `name`：插件名称（必填，唯一标识）
- `version`：版本号（必填，遵循语义化版本）
- `description`：插件描述（必填）
- `components`：组件列表（必填）
  - `skills`：Skill 文件路径（最多 5 个）
  - `commands`：斜杠命令文件（最多 10 个）
  - `mcpServers`：MCP 服务器配置（最多 3 个）
  - `subAgents`：SubAgent 定义（最多 2 个）
  - `hooks`：Hooks 配置文件路径

#### 步骤 4：创建示例 Skill

创建 `skills/code-review.md`：

```markdown
---
name: review
description: 执行全面的代码审查
author: Your Name
version: 1.0.0
---

# 代码审查

请执行以下审查步骤：

## 1. 安全性检查
- 检查 SQL 注入风险
- 检查 XSS 漏洞
- 验证输入验证

## 2. 代码质量
- 代码可读性
- 命名规范
- 代码重复

## 3. 性能考虑
- 算法效率
- 资源使用
- 缓存策略

请提供具体的改进建议。
```

#### 步骤 5：创建示例 MCP 配置

创建 `mcp/github.json`：

```json
{
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-github"],
  "env": {
    "GITHUB_TOKEN": "${GITHUB_TOKEN}"
  }
}
```

#### 步骤 6：创建 README.md

```markdown
# My Awesome Plugin

全栈开发辅助插件，提供代码审查、GitHub 集成等功能。

## 安装

```bash
claude plugin install my-awesome-plugin
```

## 功能

- 代码审查
- GitHub 集成
- 自动化部署

## 使用

安装后，可以直接使用：

```bash
/review
```

## 配置

需要设置以下环境变量：

- `GITHUB_TOKEN`: GitHub 个人访问令牌

## 作者

Your Name

## 许可证

MIT
```

#### 步骤 7：发布到 GitHub Marketplace

```bash
# 初始化 Git 仓库
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit"

# 添加远程仓库
git remote add origin https://github.com/yourusername/claude-code-plugins.git

# 推送到 GitHub
git push -u origin main

# 创建版本标签
git tag v1.0.0
git push --tags
```

#### 步骤 8：用户安装使用

**用户只需要运行以下命令**：

```bash
# 添加市场
/plugin marketplace add yourusername/claude-code-plugins

# 浏览可用插件
/plugin menu

# 安装插件
claude plugin install my-awesome-plugin

# 在 Claude Code 中使用
/review
```

就这么简单！用户无需手动配置任何文件。

---

## 📚 Plugin 基础知识

### 什么是 Plugin

**Plugin（插件）** 是 Claude Code 的综合功能包，它可以将多个相关功能组合成一个可分发的单元。与 Skill 和 MCP 不同，Plugin 是更高级别的抽象，可以包含多种类型的组件。

### Plugin 的适用场景

**适合创建 Plugin 的场景**：
- 🎯 提供完整的解决方案（如"全栈开发工具包"）
- 🎯 打包团队的最佳实践集合
- 🎯 集成多个相关的工具和服务
- 🎯 为特定技术栈提供全面支持

**不适合创建 Plugin 的场景**：
- ❌ 单一功能的简单任务（使用 Skill）
- ❌ 只需要一个外部工具集成（使用 MCP）
- ❌ 临时的、一次性的脚本

### Plugin 的组成

一个 Plugin 可以包含以下组件：

#### 1. Skills（最多 5 个）

Skill 是可重用的提示词模板，用于标准化工作流程。

**示例**：
```json
{
  "components": {
    "skills": [
      "skills/code-review.md",
      "skills/deploy.md",
      "skills/test.md"
    ]
  }
}
```

#### 2. 斜杠命令（最多 10 个）

斜杠命令是快速执行的快捷指令。

**示例**：
```json
{
  "components": {
    "commands": [
      "commands/deploy.md",
      "commands/status.md"
    ]
  }
}
```

#### 3. MCP 服务器（最多 3 个）

MCP 服务器提供外部工具集成能力。

**示例**：
```json
{
  "components": {
    "mcpServers": [
      "mcp/github.json",
      "mcp/database.json"
    ]
  }
}
```

#### 4. SubAgent（最多 2 个）

SubAgent 是专门的子代理，用于处理特定领域的任务。

**示例**：
```json
{
  "components": {
    "subAgents": [
      {
        "name": "security-auditor",
        "description": "专门的安全审计代理",
        "instructions": "专注于安全性检查..."
      }
    ]
  }
}
```

#### 5. Hooks

Hooks 是生命周期钩子，用于自动化任务。

**示例**：
```json
{
  "components": {
    "hooks": "hooks/hooks.json"
  }
}
```

### Plugin 文件结构

```
my-plugin/
├── plugin.json              # Plugin 配置文件（必需）
├── README.md                # 使用说明（必需）
├── LICENSE                  # 许可证（推荐）
├── skills/                  # Skills 目录（可选）
│   ├── skill1.md
│   ├── skill2.md
│   └── skill3.md
├── commands/                # 斜杠命令（可选）
│   ├── command1.md
│   ├── command2.md
│   └── command3.md
├── mcp/                     # MCP 服务器配置（可选）
│   ├── server1.json
│   └── server2.json
├── agents/                  # SubAgent 定义（可选）
│   └── agent1.json
└── hooks/                   # Hooks 配置（可选）
    └── hooks.json
```

### plugin.json 配置详解

#### 基本配置

```json
{
  "name": "my-plugin",
  "version": "1.0.0",
  "description": "插件描述",
  "author": "作者信息",
  "license": "MIT",
  "repository": {
    "type": "git",
    "url": "https://github.com/user/repo"
  }
}
```

**必填字段**：
- `name`：插件名称（小写、连字符分隔）
- `version`：版本号（语义化版本）
- `description`：插件描述
- `components`：组件配置

**推荐字段**：
- `author`：作者信息
- `license`：许可证（推荐 MIT）
- `repository`：仓库地址
- `keywords`：关键词（用于搜索）

#### 组件配置

```json
{
  "components": {
    "skills": [
      "skills/*.md",
      "skills/extra/*.md"
    ],
    "commands": [
      "commands/*.md"
    ],
    "mcpServers": [
      "mcp/github.json",
      "mcp/database.json"
    ],
    "subAgents": [
      {
        "name": "my-agent",
        "description": "代理描述",
        "instructions": "代理指令"
      }
    ],
    "hooks": "hooks/hooks.json"
  }
}
```

**组件限制**：
- Skills：最多 5 个
- 斜杠命令：最多 10 个
- MCP 服务器：最多 3 个
- SubAgent：最多 2 个
- Hooks：无限制

#### 高级配置

```json
{
  "name": "my-plugin",
  "version": "1.0.0",
  "description": "插件描述",
  "dependencies": {
    "claude-code": ">=1.0.0"
  },
  "engines": {
    "claude-code": ">=1.0.0"
  },
  "keywords": [
    "development",
    "productivity"
  ],
  "homepage": "https://github.com/user/repo#readme",
  "bugs": {
    "url": "https://github.com/user/repo/issues"
  },
  "config": {
    "environmentVariables": [
      "GITHUB_TOKEN",
      "API_KEY"
    ],
    "permissions": [
      "bash",
      "filesystem"
    ]
  }
}
```

---

## 🛠️ 开发详细教程

### 创建 Plugin 项目

#### 步骤 1：项目初始化

```bash
# 创建插件仓库
mkdir claude-code-plugins
cd claude-code-plugins

# 创建插件目录
mkdir my-plugin
cd my-plugin

# 初始化 Git
git init

# 创建基本目录结构
mkdir -p skills commands mcp agents hooks
touch plugin.json README.md
```

#### 步骤 2：配置 plugin.json

创建 `plugin.json`：

```json
{
  "name": "fullstack-devkit",
  "version": "1.0.0",
  "description": "全栈开发工具包 - 包含代码审查、测试生成、部署自动化等功能",
  "author": "Your Name <you@example.com>",
  "license": "MIT",
  "repository": {
    "type": "git",
    "url": "https://github.com/yourusername/claude-code-plugins"
  },
  "components": {
    "skills": [
      "skills/review.md",
      "skills/test.md",
      "skills/deploy.md"
    ],
    "commands": [
      "commands/status.md",
      "commands/clean.md"
    ],
    "mcpServers": [
      "mcp/github.json",
      "mcp/database.json"
    ],
    "subAgents": [
      {
        "name": "performance-optimizer",
        "description": "性能优化专家代理",
        "instructions": "专注于代码性能分析和优化建议"
      }
    ],
    "hooks": "hooks/hooks.json"
  },
  "keywords": [
    "fullstack",
    "development",
    "testing",
    "deployment",
    "productivity"
  ],
  "config": {
    "environmentVariables": [
      "GITHUB_TOKEN",
      "DATABASE_URL"
    ],
    "permissions": [
      "bash",
      "filesystem",
      "network"
    ]
  }
}
```

### 在 Plugin 中创建 Skills

#### Skill 文件结构

创建 `skills/review.md`：

```markdown
---
name: review
description: 执行全面的代码审查，检查安全性、性能和可维护性
author: Your Name
version: 1.0.0
parameters:
  - name: scope
    description: 审查范围
    enum: [current, project, full]
    default: current
  - name: focus
    description: 审查重点
    enum: [security, performance, quality, all]
    default: all
---

# 代码审查任务

你是一位经验丰富的代码审查员。请执行以下审查步骤：

{{#if focus == "security" || focus == "all"}}
## 1. 安全性检查
- 检查 SQL 注入风险
- 检查 XSS 漏洞
- 验证输入验证
- 检查敏感信息泄露
{{/if}}

{{#if focus == "performance" || focus == "all"}}
## 2. 性能考虑
- 算法效率
- 资源使用
- 缓存策略
- 数据库查询优化
{{/if}}

{{#if focus == "quality" || focus == "all"}}
## 3. 代码质量
- 代码可读性
- 命名规范
- 代码重复
- 复杂度分析
{{/if}}

## 审查范围

{{#if scope == "current"}}
当前文件的代码
{{else if scope == "project"}}
整个项目的代码
{{else}}
完整的代码库，包括依赖项
{{/if}}

请提供具体的改进建议，并按优先级排序。
```

创建 `skills/test.md`：

```markdown
---
name: test
description: 为代码生成全面的测试用例
author: Your Name
version: 1.0.0
parameters:
  - name: framework
    description: 测试框架
    enum: [jest, pytest, junit]
    default: jest
  - name: coverage
    type: boolean
    description: 是否生成覆盖率报告
    default: true
---

# 测试生成

为代码生成测试用例，使用 {{framework}} 框架。

## 测试类型

1. **单元测试**：测试独立函数和类
2. **集成测试**：测试模块间的交互
3. **边界测试**：测试边界条件
4. **异常测试**：测试错误处理

{{#if coverage}}
## 覆盖率要求

- 语句覆盖率：> 80%
- 分支覆盖率：> 75%
- 函数覆盖率：> 90%
{{/if}}

请生成完整的测试代码。
```

### 创建斜杠命令

#### 命令文件结构

创建 `commands/status.md`：

```markdown
---
name: status
description: 显示项目状态和统计信息
---

# 项目状态

请收集并显示以下信息：

## 代码统计
- 文件数量
- 代码行数
- 测试覆盖率

## Git 状态
- 当前分支
- 最近提交
- 未暂存的更改

## 依赖状态
- 过期的包
- 安全漏洞

## 任务状态
- 待办事项
- 进行中的任务
- 已完成的任务
```

创建 `commands/clean.md`：

```markdown
---
name: clean
description: 清理项目中的临时文件和缓存
---

# 清理项目

执行以下清理操作：

1. **删除临时文件**
   - node_modules/.cache
   - .next/cache
   - dist/
   - build/

2. **清理日志**
   - *.log
   - npm-debug.log*

3. **清理测试**
   - coverage/
   - .nyc_output/

请确认后执行清理操作。
```

### 集成 MCP 服务器

#### MCP 配置文件

创建 `mcp/github.json`：

```json
{
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-github"],
  "env": {
    "GITHUB_TOKEN": "${GITHUB_TOKEN}"
  }
}
```

创建 `mcp/database.json`：

```json
{
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-postgres"],
  "env": {
    "POSTGRES_CONNECTION_STRING": "${DATABASE_URL}"
  }
}
```

**环境变量说明**：
- `${GITHUB_TOKEN}`：GitHub 个人访问令牌
- `${DATABASE_URL}`：数据库连接字符串

用户需要在安装插件后配置这些环境变量。

### 配置 SubAgent

#### SubAgent 定义

在 `plugin.json` 中定义 SubAgent：

```json
{
  "components": {
    "subAgents": [
      {
        "name": "security-auditor",
        "description": "专业的安全审计代理",
        "instructions": "你是一位安全专家，专注于发现代码中的安全漏洞和风险。请检查：1. SQL 注入 2. XSS 攻击 3. CSRF 保护 4. 敏感数据泄露 5. 认证和授权问题",
        "tools": ["read", "grep", "bash"],
        "model": "sonnet"
      },
      {
        "name": "performance-optimizer",
        "description": "性能优化专家代理",
        "instructions": "你是一位性能优化专家，专注于分析代码性能并提供优化建议。请关注：1. 算法复杂度 2. 内存使用 3. 数据库查询 4. 缓存策略 5. 并发处理",
        "tools": ["read", "grep", "bash"],
        "model": "sonnet"
      }
    ]
  }
}
```

### 配置 Hooks

#### Hooks 配置文件

创建 `hooks/hooks.json`：

```json
{
  "beforeTool": {
    "bash": [
      {
        "description": "确认执行危险命令",
        "pattern": "rm -rf|sudo|chmod 777",
        "prompt": "即将执行潜在危险命令：{command}\n是否继续？"
      }
    ]
  },
  "afterTool": {
    "edit": [
      {
        "description": "编辑后格式化代码",
        "pattern": "*.{js,ts,jsx,tsx}",
        "command": "npx prettier --write {file}"
      }
    ]
  },
  "onUserMessage": [
    {
      "description": "记录用户请求",
      "command": "echo \"[{timestamp}] {message}\" >> .claude/conversation.log"
    }
  ],
  "onSessionStart": [
    {
      "description": "会话开始时检查更新",
      "command": "git fetch --quiet"
    }
  ],
  "onSessionEnd": [
    {
      "description": "会话结束时清理临时文件",
      "command": "rm -rf /tmp/claude-temp/*"
    }
  ]
}
```

**Hooks 类型**：
- `beforeTool`：工具执行前触发
- `afterTool`：工具执行后触发
- `onUserMessage`：用户发送消息时触发
- `onSessionStart`：会话开始时触发
- `onSessionEnd`：会话结束时触发

---

## 📦 完整示例：全栈开发助手 Plugin

让我们创建一个完整的"全栈开发助手"Plugin：

### 项目结构

```
fullstack-devkit/
├── plugin.json
├── README.md
├── LICENSE
├── skills/
│   ├── review.md
│   ├── test.md
│   └── deploy.md
├── commands/
│   ├── status.md
│   └── clean.md
├── mcp/
│   ├── github.json
│   └── database.json
└── hooks/
    └── hooks.json
```

### plugin.json

```json
{
  "name": "fullstack-devkit",
  "version": "1.0.0",
  "description": "全栈开发助手 - 提供代码审查、测试生成、部署自动化等功能",
  "author": "Your Name <you@example.com>",
  "license": "MIT",
  "repository": {
    "type": "git",
    "url": "https://github.com/yourusername/claude-code-plugins"
  },
  "homepage": "https://github.com/yourusername/claude-code-plugins/tree/main/fullstack-devkit",
  "components": {
    "skills": [
      "skills/review.md",
      "skills/test.md",
      "skills/deploy.md"
    ],
    "commands": [
      "commands/status.md",
      "commands/clean.md"
    ],
    "mcpServers": [
      "mcp/github.json",
      "mcp/database.json"
    ],
    "subAgents": [
      {
        "name": "performance-optimizer",
        "description": "性能优化专家代理",
        "instructions": "专注于代码性能分析和优化建议",
        "tools": ["read", "grep", "bash"],
        "model": "sonnet"
      }
    ],
    "hooks": "hooks/hooks.json"
  },
  "keywords": [
    "fullstack",
    "development",
    "testing",
    "deployment",
    "productivity",
    "code-review"
  ],
  "config": {
    "environmentVariables": [
      "GITHUB_TOKEN",
      "DATABASE_URL"
    ],
    "permissions": [
      "bash",
      "filesystem",
      "network"
    ]
  }
}
```

### skills/review.md

```markdown
---
name: review
description: 执行全面的代码审查
author: Your Name
version: 1.0.0
parameters:
  - name: scope
    enum: [current, project, full]
    default: current
  - name: focus
    enum: [security, performance, quality, all]
    default: all
---

# 全栈代码审查

## 安全性检查
- SQL 注入风险
- XSS 漏洞
- CSRF 保护
- 认证和授权
- 敏感数据保护

## 性能分析
- 数据库查询优化
- 缓存策略
- 算法复杂度
- 资源使用

## 代码质量
- 代码可读性
- 命名规范
- 代码重复
- 设计模式

请提供详细的改进建议。
```

### skills/test.md

```markdown
---
name: test
description: 生成全面的测试用例
author: Your Name
version: 1.0.0
parameters:
  - name: framework
    enum: [jest, pytest, junit]
    default: jest
  - name: coverage
    type: boolean
    default: true
---

# 测试生成

为代码生成测试，使用 {{framework}} 框架。

## 测试类型
1. 单元测试
2. 集成测试
3. 边界测试
4. 异常测试

{{#if coverage}}
## 覆盖率要求
- 语句覆盖率：> 80%
- 分支覆盖率：> 75%
- 函数覆盖率：> 90%
{{/if}}

请生成完整的测试代码和配置文件。
```

### skills/deploy.md

```markdown
---
name: deploy
description: 自动化部署流程
author: Your Name
version: 1.0.0
parameters:
  - name: environment
    enum: [staging, production]
    required: true
  - name: skip-tests
    type: boolean
    default: false
---

# 部署到 {{environment}}

## 部署前检查
- [ ] 代码已通过测试
- [ ] 环境变量已配置
- [ ] 数据库迁移已准备
- [ ] 回滚计划已制定

{{#if skip-tests}}
⚠️ 警告：测试将被跳过
{{/if}}

## 部署步骤
1. 运行测试
2. 构建应用
3. 部署到 {{environment}}
4. 运行迁移
5. 验证部署

请执行部署流程。
```

### commands/status.md

```markdown
---
name: status
description: 显示项目状态
---

# 项目状态

## 代码统计
- 文件数量
- 代码行数
- 测试覆盖率

## Git 状态
- 当前分支
- 最近提交
- 未暂存的更改

## 依赖状态
- 过期的包
- 安全漏洞

## CI/CD 状态
- 最近构建
- 部署状态
```

### commands/clean.md

```markdown
---
name: clean
description: 清理项目临时文件
---

# 清理项目

执行以下清理操作：

1. 删除临时文件
2. 清理缓存
3. 清理日志
4. 清理测试产物

请确认后执行。
```

### mcp/github.json

```json
{
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-github"],
  "env": {
    "GITHUB_TOKEN": "${GITHUB_TOKEN}"
  }
}
```

### mcp/database.json

```json
{
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-postgres"],
  "env": {
    "POSTGRES_CONNECTION_STRING": "${DATABASE_URL}"
  }
}
```

### hooks/hooks.json

```json
{
  "beforeTool": {
    "bash": [
      {
        "description": "确认危险命令",
        "pattern": "rm -rf|sudo|chmod 777",
        "prompt": "即将执行潜在危险命令：{command}\n是否继续？"
      }
    ]
  },
  "afterTool": {
    "edit": [
      {
        "description": "格式化代码",
        "pattern": "*.{js,ts,jsx,tsx}",
        "command": "npx prettier --write {file}"
      }
    ]
  }
}
```

### README.md

```markdown
# Fullstack DevKit

全栈开发助手 Plugin，提供代码审查、测试生成、部署自动化等功能。

## 功能特性

- 🔍 **代码审查**：全面的代码质量检查
- 🧪 **测试生成**：自动生成测试用例
- 🚀 **部署自动化**：一键部署到各种环境
- 📊 **项目状态**：实时项目状态监控
- 🧹 **项目清理**：快速清理临时文件
- 🔗 **GitHub 集成**：无缝集成 GitHub 功能
- 💾 **数据库支持**：内置数据库操作工具

## 安装

```bash
# 添加市场
/plugin marketplace add yourusername/claude-code-plugins

# 安装插件
claude plugin install fullstack-devkit
```

## 使用

### 代码审查

```bash
/review scope=project focus=all
```

### 生成测试

```bash
/test framework=jest coverage=true
```

### 部署应用

```bash
/deploy environment=staging
```

### 项目状态

```bash
/status
```

### 清理项目

```bash
/clean
```

## 配置

在安装前，请设置以下环境变量：

```bash
export GITHUB_TOKEN=your_github_token
export DATABASE_URL=your_database_url
```

## 技术栈

- 支持 JavaScript/TypeScript 项目
- 支持 Python 项目
- 支持 Java 项目
- 支持 Node.js、React、Vue 等框架

## 许可证

MIT License

## 作者

Your Name

## 贡献

欢迎提交 Issue 和 Pull Request！
```

---

## 🌐 发布到 Marketplace

### 准备发布

#### 1. 创建 GitHub 仓库

```bash
# 创建仓库
mkdir claude-code-plugins
cd claude-code-plugins

# 初始化 Git
git init

# 创建 README
echo "# Claude Code Plugins" > README.md

# 提交
git add .
git commit -m "Initial commit"

# 推送到 GitHub
gh repo create claude-code-plugins --public --source=.
git push -u origin main
```

#### 2. 组织插件目录

```
claude-code-plugins/
├── README.md                    # 市场主页
├── plugins/                     # 插件目录
│   ├── fullstack-devkit/        # 插件 1
│   │   ├── plugin.json
│   │   ├── README.md
│   │   └── ...
│   ├── frontend-tools/          # 插件 2
│   │   ├── plugin.json
│   │   ├── README.md
│   │   └── ...
│   └── backend-tools/           # 插件 3
│       ├── plugin.json
│       ├── README.md
│       └── ...
└── market.json                  # 市场配置
```

#### 3. 配置 market.json

创建 `market.json`：

```json
{
  "name": "My Plugin Market",
  "description": "精选 Claude Code 插件集合",
  "version": "1.0.0",
  "plugins": [
    {
      "name": "fullstack-devkit",
      "path": "plugins/fullstack-devkit",
      "description": "全栈开发助手",
      "version": "1.0.0",
      "keywords": ["fullstack", "development"],
      "author": "Your Name"
    },
    {
      "name": "frontend-tools",
      "path": "plugins/frontend-tools",
      "description": "前端开发工具",
      "version": "1.0.0",
      "keywords": ["frontend", "react", "vue"],
      "author": "Your Name"
    }
  ]
}
```

### 发布流程

#### 步骤 1：版本管理

使用语义化版本（Semantic Versioning）：

```bash
# 主版本（不兼容的变更）
git tag v2.0.0

# 次版本（向后兼容的功能）
git tag v1.1.0

# 修订版本（向后兼容的 bug 修复）
git tag v1.0.1
```

#### 步骤 2：创建发布

```bash
# 推送标签
git push --tags

# 使用 GitHub CLI 创建发布
gh release create v1.0.0 \
  --title "Fullstack DevKit v1.0.0" \
  --notes "Initial release of fullstack development kit"
```

#### 步骤 3：更新市场

```bash
# 更新 market.json
git add market.json
git commit -m "Update market index"
git push
```

### 用户安装

用户可以通过以下方式安装您的插件：

```bash
# 添加市场
/plugin marketplace add yourusername/claude-code-plugins

# 浏览可用插件
/plugin menu

# 安装插件
claude plugin install fullstack-devkit

# 查看已安装的插件
claude plugin list

# 更新插件
claude plugin update fullstack-devkit

# 卸载插件
claude plugin uninstall fullstack-devkit
```

---

## 📋 最佳实践

### 1. 命名规范

#### Plugin 名称

- ✅ 使用小写和连字符：`fullstack-devkit`
- ✅ 描述性名称：`react-tools`、`python-helper`
- ✅ 避免冲突：使用前缀如 `company-`
- ❌ 避免通用名称：`tools`、`helper`

#### Skill 和命令名称

- ✅ 简短明了：`review`、`deploy`、`test`
- ✅ 动词开头：`format`、`clean`、`build`
- ❌ 避免缩写：`fmt`、`cln`、`bld`

### 2. 版本管理

使用语义化版本：

```json
{
  "version": "1.2.3"
}
```

- **MAJOR**（1）：不兼容的 API 变更
- **MINOR**（2）：向后兼容的功能新增
- **PATCH**（3）：向后兼容的 bug 修复

**版本示例**：
- `1.0.0`：初始稳定版本
- `1.1.0`：新增功能
- `1.1.1`：bug 修复
- `2.0.0`：重大变更

### 3. 文档要求

#### README.md 必须包含

1. **插件描述**：清晰说明插件功能
2. **安装说明**：如何安装插件
3. **使用示例**：具体的使用命令
4. **配置要求**：需要的环境变量和权限
5. **功能列表**：所有可用功能
6. **许可证信息**：使用的许可证

#### README.md 模板

```markdown
# Plugin Name

简短描述插件的功能。

## 功能特性

- 特性 1
- 特性 2
- 特性 3

## 安装

\`\`\`bash
claude plugin install plugin-name
\`\`\`

## 使用

\`\`\`bash
/command-name
\`\`\`

## 配置

需要以下环境变量：

- `ENV_VAR1`: 描述
- `ENV_VAR2`: 描述

## 许可证

MIT
```

### 4. 测试指南

#### 本地测试

```bash
# 1. 创建测试环境
mkdir test-env
cd test-env
git init

# 2. 添加插件
mkdir -p .claude/plugins
cp -r /path/to/plugin .claude/plugins/

# 3. 测试各个功能
# 测试 Skills
/skill-name

# 测试命令
/command-name

# 测试 MCP 集成
"使用 MCP 工具..."
```

#### 测试清单

- [ ] 所有 Skills 可以正常调用
- [ ] 所有命令可以正常执行
- [ ] MCP 服务器可以正常连接
- [ ] Hooks 可以正常触发
- [ ] SubAgent 可以正常工作
- [ ] 环境变量正确配置
- [ ] 权限正确设置

### 5. 安全考虑

#### 环境变量

```json
{
  "config": {
    "environmentVariables": [
      "GITHUB_TOKEN",
      "API_KEY"
    ]
  }
}
```

**安全建议**：
- ✅ 使用环境变量存储敏感信息
- ✅ 在文档中说明如何安全地设置环境变量
- ✅ 提供默认值或示例值
- ❌ 不要在配置文件中硬编码密钥

#### 权限管理

```json
{
  "config": {
    "permissions": [
      "bash",
      "filesystem",
      "network"
    ]
  }
}
```

**权限原则**：
- ✅ 只请求必要的权限
- ✅ 在文档中说明为什么需要这些权限
- ✅ 提供限制权限的选项
- ❌ 不要请求过度的权限

---

## 🚀 进阶主题

### 1. 企业市场

#### 私有市场设置

```bash
# 创建私有仓库
gh repo create company-plugins --private

# 配置企业市场
/plugin marketplace add company/company-plugins --private
```

#### 访问控制

```json
{
  "access": "private",
  "allowedUsers": [
    "user1@company.com",
    "user2@company.com"
  ],
  "allowedTeams": [
    "engineering",
    "devops"
  ]
}
```

### 2. 私有插件分发

#### 方法 1：私有仓库

```bash
# 添加私有市场
/plugin marketplace add company/private-plugins --token YOUR_TOKEN

# 安装私有插件
claude plugin install internal-tool
```

#### 方法 2：本地文件

```bash
# 从本地文件安装
claude plugin install /path/to/plugin

# 或从 URL 安装
claude plugin install https://internal.company.com/plugin.zip
```

### 3. 插件更新管理

#### 自动更新配置

```json
{
  "updates": {
    "autoCheck": true,
    "interval": "daily",
    "notify": true,
    "autoUpdate": false
  }
}
```

#### 更新策略

- **自动检查**：定期检查更新
- **通知用户**：有新版本时通知
- **手动更新**：用户确认后更新
- **自动更新**：自动安装补丁版本

### 4. 依赖管理

#### Plugin 依赖

```json
{
  "dependencies": {
    "claude-code": ">=1.0.0",
    "plugins": [
      "base-plugin>=1.0.0"
    ]
  },
  "peerDependencies": {
    "other-plugin": "2.x"
  }
}
```

#### 依赖解析

- 自动安装依赖的插件
- 检查版本兼容性
- 解决依赖冲突
- 提供错误信息

---

## 🔍 常见问题和资源

### 常见问题

#### Q1: Plugin 无法安装？

**解决方案**：
1. 检查 `plugin.json` 格式是否正确
2. 确认所有必需文件存在
3. 检查组件数量是否超过限制
4. 查看错误日志获取详细信息

#### Q2: Skills 无法调用？

**解决方案**：
1. 确认 Skill 文件路径正确
2. 检查 Skill 文件格式
3. 验证 YAML frontmatter
4. 重启 Claude Code

#### Q3: MCP 服务器连接失败？

**解决方案**：
1. 检查环境变量是否设置
2. 验证 MCP 配置格式
3. 测试 MCP 服务器是否可以独立运行
4. 查看网络连接

#### Q4: Hooks 不触发？

**解决方案**：
1. 确认 Hooks 配置路径正确
2. 检查 Hooks 语法
3. 验证事件名称
4. 启用调试模式

#### Q5: 如何更新已安装的 Plugin？

**解决方案**：
```bash
# 更新特定插件
claude plugin update plugin-name

# 更新所有插件
claude plugin update --all

# 查看待更新的插件
claude plugin list --outdated
```

### 资源链接

#### 官方文档

- **Claude Code 文档**：https://code.claude.com/docs/en/plugins
- **Plugins 参考**：https://code.claude.com/docs/en/plugins-reference
- **Plugin Markets**：https://code.claude.com/docs/en/plugin-marketplaces
- **GitHub 仓库**：https://github.com/anthropics/claude-code

#### 社区资源

- **社区论坛**：https://community.anthropic.com
- **Discord 社区**：Claude Code 官方 Discord
- **Reddit**：r/claudecode
- **Stack Overflow**：claude-code 标签

#### 开发工具

- **MCP SDK**：`@modelcontextprotocol/sdk`
- **Plugin 验证工具**：`claude-plugin-validator`
- **测试框架**：`jest`、`pytest`

#### 示例项目

- **官方插件示例**：https://github.com/anthropics/claude-code/tree/main/plugins
- **社区插件**：搜索 GitHub `claude-code-plugin` 标签
- **Awesome Claude Code**：社区维护的插件列表

---

**恭喜！您已经掌握了 Claude Code Plugin 的开发和发布。现在就开始创建您的第一个 Plugin，让全世界的开发者都能使用！** 🚀
