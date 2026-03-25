# Claude Code 经典 MCP 介绍与教学

## 目录
- [什么是 MCP](#什么是-mcp)
- [MCP 的核心价值](#mcp-的核心价值)
- [经典 MCP 服务器介绍](#经典-mcp-服务器介绍)
- [如何安装和配置 MCP](#如何安装和配置-mcp)
- [实战案例](#实战案例)
- [最佳实践](#最佳实践)

---

## 什么是 MCP

**MCP (Model Context Protocol)** 是一个开放协议，由 Anthropic 开发，用于连接 AI 助手与外部数据源和工具。它让 Claude 能够访问和操作本地文件系统、数据库、API 等资源。

### MCP 的核心概念

```
┌─────────────┐         ┌─────────────┐         ┌─────────────┐
│   Claude    │ ←────→  │  MCP Host   │ ←────→  │ MCP Servers │
│   Client    │         │  (Claude    │         │ (各种工具)   │
│             │         │   Code)     │         │             │
└─────────────┘         └─────────────┘         └─────────────┘
```

---

## MCP 的核心价值

1. **标准化接口** - 统一的协议让各种工具都能无缝接入
2. **安全性** - 明确的权限控制，保护本地资源
3. **可扩展性** - 轻松添加新的数据源和工具
4. **开源生态** - 活跃的社区贡献各种 MCP 服务器

---

## 经典 MCP 服务器介绍

### 1. Filesystem MCP 🔥

**用途**: 直接访问和管理文件系统

**功能**:
- 读写文件
- 创建/删除目录
- 文件搜索
- 权限管理

**安装配置**:
```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-filesystem",
        "/允许访问的/目录路径"
      ]
    }
  }
}
```

**使用示例**:
```bash
# 让 Claude 读取本地项目文件
"帮我分析这个项目的代码结构"

# 让 Claude 创建新文件
"创建一个 config.yaml 文件"
```

---

### 2. GitHub MCP ⭐

**用途**: 集成 GitHub 操作

**功能**:
- 查看仓库、Issues、PRs
- 创建和管理 Issues
- 代码审查
- 自动化工作流

**安装配置**:
```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "你的 GitHub Token"
      }
    }
  }
}
```

**使用示例**:
```bash
# 查看仓库信息
"显示我的仓库列表"

# 分析 PR
"分析这个 PR 的改动"

# 创建 Issue
"根据这个错误创建一个 GitHub Issue"
```

---

### 3. Database MCP 💾

**用途**: 查询和管理数据库

**支持**: PostgreSQL, MySQL, SQLite 等

**安装配置**:
```json
{
  "mcpServers": {
    "postgres": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-postgres"],
      "env": {
        "DATABASE_URL": "postgresql://..."
      }
    }
  }
}
```

**使用示例**:
```bash
# 查询数据
"查询上个月的销售数据"

# 分析表结构
"分析数据库的表结构和关系"

# 生成报告
"生成用户增长报告"
```

---

### 4. Web Search MCP 🌐

**用途**: 实时网络搜索

**功能**:
- 获取最新信息
- 搜索技术文档
- 研究主题

**安装配置**:
```json
{
  "mcpServers": {
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-brave-search"],
      "env": {
        "BRAVE_API_KEY": "你的 Brave API Key"
      }
    }
  }
}
```

---

### 5. Puppeteer MCP 🎭

**用途**: 浏览器自动化

**功能**:
- 网页截图
- 自动化测试
- 爬取数据
- 生成 PDF

**安装配置**:
```json
{
  "mcpServers": {
    "puppeteer": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-puppeteer"]
    }
  }
}
```

**使用示例**:
```bash
# 截图
"对 example.com 截图"

# 测试
"测试登录功能是否正常"
```

---

### 6. Google Drive MCP 📄

**用途**: 访问 Google Drive 文件

**功能**:
- 读取文档
- 搜索文件
- 下载/上传

**安装配置**:
```json
{
  "mcpServers": {
    "google-drive": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-google-drive"],
      "env": {
        "GOOGLE_TOKEN": "你的 Google OAuth Token"
      }
    }
  }
}
```

---

### 7. Slack MCP 💬

**用途**: 集成 Slack 消息

**功能**:
- 发送消息
- 读取频道历史
- 管理通知

**安装配置**:
```json
{
  "mcpServers": {
    "slack": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-slack"],
      "env": {
        "SLACK_TOKEN": "xoxb-你的-token"
      }
    }
  }
}
```

---

### 8. Memory MCP 🧠

**用途**: 持久化记忆存储

**功能**:
- 保存重要信息
- 跨会话记忆
- 知识库管理

**安装配置**:
```json
{
  "mcpServers": {
    "memory": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-memory"]
    }
  }
}
```

---

### 9. Fetch MCP 📡

**用途**: HTTP 请求工具

**功能**:
- 调用 REST API
- 获取网页内容
- 测试接口

**安装配置**:
```json
{
  "mcpServers": {
    "fetch": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-fetch"]
    }
  }
}
```

---

### 10. AWS MCP ☁️

**用途**: AWS 服务集成

**功能**:
- EC2 管理
- S3 操作
- Lambda 函数

**安装配置**:
```json
{
  "mcpServers": {
    "aws": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-aws"],
      "env": {
        "AWS_ACCESS_KEY_ID": "你的密钥",
        "AWS_SECRET_ACCESS_KEY": "你的秘钥",
        "AWS_REGION": "us-east-1"
      }
    }
  }
}
```

---

## 如何安装和配置 MCP

### 步骤 1: 找到配置文件

配置文件位置：
- **macOS**: `~/Library/Application Support/Claude/claude_desktop_config.json`
- **Windows**: `%APPDATA%\Claude\claude_desktop_config.json`
- **Linux**: `~/.config/Claude/claude_desktop_config.json`

### 步骤 2: 编辑配置文件

```bash
# 打开配置文件
code ~/Library/Application\ Support/Claude/claude_desktop_config.json
```

### 步骤 3: 添加 MCP 服务器

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "/Users/你的用户名/Documents"]
    },
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "ghp_xxxxx"
      }
    }
  }
}
```

### 步骤 4: 重启 Claude Code

配置完成后，重启 Claude Code 使配置生效。

---

## 实战案例

### 案例 1: 智能代码审查工作流

**场景**: 自动审查 PR 并生成报告

**使用的 MCP**: GitHub + Filesystem

```bash
# 在 Claude Code 中
"帮我审查 GitHub 上我的仓库中最新的 3 个 PR，
分析代码改动，并生成一个审查报告保存到本地"
```

**工作原理**:
1. GitHub MCP 获取 PR 信息
2. Filesystem MCP 读取代码
3. Claude 分析代码质量
4. 生成报告并保存

---

### 案例 2: 自动化数据分析

**场景**: 定期分析数据库并生成报告

**使用的 MCP**: Database + Slack

```bash
"从数据库查询上周的用户活跃数据，
生成可视化图表，并发送到 Slack #analytics 频道"
```

---

### 案例 3: 智能研究助手

**场景**: 研究某个技术主题

**使用的 MCP**: Web Search + Google Drive + Memory

```bash
"研究 Claude 3.5 Sonnet 的最新特性，
搜索相关文章，保存关键信息到 Google Drive，
并总结成笔记"
```

---

## 最佳实践

### 1. 安全性 🔒

- ✅ 使用环境变量存储敏感信息
- ✅ 限制文件系统访问范围
- ✅ 使用最小权限原则
- ❌ 不要在配置文件中硬编码密钥

### 2. 性能优化 ⚡

- ✅ 只启用需要的 MCP 服务器
- ✅ 定期清理 MCP 缓存
- ✅ 使用本地 MCP 服务器减少延迟

### 3. 调试技巧 🐛

```bash
# 查看 MCP 日志
tail -f ~/Library/Logs/Claude/claude_desktop_main.log

# 测试 MCP 连接
"测试所有 MCP 服务器连接状态"
```

### 4. 组合使用

多个 MCP 可以协同工作：

```bash
# Web Search + Filesystem + Memory
"搜索 React 19 的新特性，保存关键信息到记忆中，
并创建一个学习笔记文件"
```

---

## 进阶技巧

### 自定义 MCP 服务器

你也可以创建自己的 MCP 服务器：

```typescript
import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';

const server = new Server({
  name: "my-custom-mcp",
  version: "1.0.0"
});

// 添加自定义工具
server.setRequestHandler(CallToolRequestSchema, async (request) => {
  if (request.params.name === "my-tool") {
    return {
      content: [{
        type: "text",
        text: "自定义工具的响应"
      }]
    };
  }
});

const transport = new StdioServerTransport();
await server.connect(transport);
```

---

## 常见问题 FAQ

### Q: MCP 会影响性能吗？
A: 会有一定影响，建议只启用需要的 MCP 服务器。

### Q: 如何查看可用的 MCP 工具？
A: 在 Claude Code 中输入 `/mcp list` 查看已安装的 MCP。

### Q: MCP 数据安全吗？
A: MCP 使用本地通信，数据不会发送到第三方服务器（除了你配置的服务）。

### Q: 可以同时使用多个相同类型的 MCP 吗？
A: 可以，通过不同的名称区分即可。

---

## 资源链接

- [MCP 官方文档](https://modelcontextprotocol.io)
- [MCP 服务器列表](https://github.com/modelcontextprotocol/servers)
- [Claude Code 文档](https://claude.ai/claude-code)
- [MCP SDK](https://github.com/modelcontextprotocol/typescript-sdk)

---

## 结语

MCP 极大地扩展了 Claude Code 的能力边界，让 AI 助手真正成为你的全能编程伙伴。从简单的文件操作到复杂的自动化工作流，MCP 都能胜任。

**建议学习路径**:
1. 从 Filesystem MCP 开始（最常用）
2. 尝试 GitHub MCP（提升开发效率）
3. 探索其他领域的 MCP（数据库、网页等）
4. 学习组合使用多个 MCP
5. 开发自己的 MCP 服务器

祝你使用愉快！🚀
