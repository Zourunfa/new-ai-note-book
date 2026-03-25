# Claude Code 插件使用指南

## 什么是 Claude Code 插件

Claude Code 插件（也称为 MCP - Model Context Protocol 服务器）是一种扩展机制，允许 Claude Code 与外部工具、API 和服务集成。通过插件，您可以：

- 连接外部数据源（数据库、API、文件系统）
- 使用第三方服务（GitHub、Jira、Slack 等）
- 执行特定领域的操作（部署、监控、测试等）
- 自定义 Claude Code 的行为

## 插件系统架构

Claude Code 使用 **MCP (Model Context Protocol)** 作为插件通信协议：

```
┌─────────────┐         MCP Protocol         ┌──────────────┐
│ Claude Code │ ◄─────────────────────────► │ MCP 插件服务器 │
└─────────────┘                              └──────────────┘
                                                        │
                                                        ▼
                                                    外部服务/资源
```

## 插件配置文件

### 配置文件位置

Claude Code 的插件配置存储在：
- **全局配置**：`~/.config/claude-code/settings.json`
- **项目配置**：`<项目目录>/.claude/settings.local.json`

### 配置文件结构

```json
{
  "mcpServers": {
    "插件名称": {
      "command": "启动命令",
      "args": ["参数1", "参数2"],
      "env": {
        "环境变量": "值"
      }
    }
  }
}
```

## 内置插件详解

### 1. 4.5v-mcp (图像分析插件)

**功能**：使用 AI 视觉模型分析远程图像

**配置示例**：
```json
{
  "mcpServers": {
    "4_5v_mcp": {
      "command": "npx",
      "args": ["-y", "@4.5v/mcp"]
    }
  }
}
```

**使用方法**：
```bash
# 让 Claude 分析远程图片
"请分析这张图片的设计风格：https://example.com/image.png"
```

**参数说明**：
- `imageSource`：远程图片 URL（支持 PNG、JPG、JPEG）
- `prompt`：分析提示词

**应用场景**：
- UI/UX 设计分析
- 前端代码还原（识别网页截图生成代码）
- 图表数据提取
- 图片内容理解和描述

### 2. web-reader (网页阅读插件)

**功能**：获取并转换网页内容为 AI 友好的格式

**配置示例**：
```json
{
  "mcpServers": {
    "web_reader": {
      "command": "npx",
      "args": ["-y", "@executeautomation/web-reader-mcp"]
    }
  }
}
```

**使用方法**：
```bash
"请阅读这个网页并总结主要内容：https://example.com/article"
```

**参数说明**：
- `url`：目标网页地址
- `timeout`：请求超时时间（秒），默认 20
- `return_format`：返回格式（markdown 或 text），默认 markdown
- `retain_images`：是否保留图片，默认 true
- `no_cache`：禁用缓存，默认 false
- `with_images_summary`：包含图片摘要，默认 false
- `with_links_summary`：包含链接摘要，默认 false

**应用场景**：
- 技术文档阅读和总结
- 博客文章内容提取
- API 文档分析
- 新闻资讯摘要

## 安装和配置插件

### 方法一：使用 update-config 技能（推荐）

```bash
# 自动配置插件
/update-config 添加 4.5v-mcp 插件

# 设置环境变量
/update-config set API_KEY=your_key
```

### 方法二：手动编辑配置文件

```bash
# 编辑全局配置
nano ~/.config/claude-code/settings.json

# 或编辑项目配置
nano .claude/settings.local.json
```

### 方法三：使用 CLAUDE.md 文件

在项目根目录创建 `CLAUDE.md`：

```markdown
# Claude Code 配置

## MCP 服务器

```json
{
  "mcpServers": {
    "my-plugin": {
      "command": "node",
      "args": ["path/to/plugin.js"]
    }
  }
}
```

## 常用第三方插件

### GitHub 插件

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "your_github_token"
      }
    }
  }
}
```

**功能**：
- 查看 issue 和 PR
- 创建和管理 PR
- 获取仓库信息
- 自动化 GitHub 工作流

### 数据库插件

```json
{
  "mcpServers": {
    "postgres": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-postgres"],
      "env": {
        "POSTGRES_CONNECTION_STRING": "postgresql://user:pass@localhost:5432/db"
      }
    }
  }
}
```

**功能**：
- 查询数据库
- 分析表结构
- 生成 SQL 语句
- 数据可视化建议

### 文件系统插件

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "/allowed/path"]
    }
  }
}
```

**功能**：
- 访问指定目录的文件
- 批量文件操作
- 文件内容搜索

### Slack 插件

```json
{
  "mcpServers": {
    "slack": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-slack"],
      "env": {
        "SLACK_TOKEN": "xoxb-your-token",
        "SLACK_CHANNELS": "general,random"
      }
    }
  }
}
```

**功能**：
- 发送消息到 Slack
- 读取频道历史
- 创建和管理频道

## 开发自定义插件

### 插件开发基础

MCP 插件可以是任何能够通过 STDIN/STDOUT 通信的程序。最简单的实现方式是使用 Node.js：

### 基础模板（TypeScript）

```typescript
#!/usr/bin/env node

import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';

const server = new Server({
  name: 'my-custom-plugin',
  version: '1.0.0'
});

// 注册工具
server.setRequestHandler('tools/list', async () => ({
  tools: [{
    name: 'my_tool',
    description: '工具描述',
    inputSchema: {
      type: 'object',
      properties: {
        parameter: {
          type: 'string',
          description: '参数描述'
        }
      },
      required: ['parameter']
    }
  }]
}));

// 处理工具调用
server.setRequestHandler('tools/call', async (request) => {
  if (request.params.name === 'my_tool') {
    // 执行工具逻辑
    return {
      content: [{
        type: 'text',
        text: '执行结果'
      }]
    };
  }
});

// 启动服务器
const transport = new StdioServerTransport();
await server.connect(transport);
```

### 发布插件

1. **发布到 npm**：
```bash
npm publish
```

2. **在配置中使用**：
```json
{
  "mcpServers": {
    "my-plugin": {
      "command": "npx",
      "args": ["-y", "your-plugin-name"]
    }
  }
}
```

## 插件使用技巧

### 1. 环境变量管理

**使用 `.env` 文件**（推荐用于本地开发）：
```bash
# 在项目根目录创建 .env
GITHUB_TOKEN=ghp_xxxxx
API_KEY=sk_xxxxx
```

**在 settings.json 中引用**：
```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "${GITHUB_TOKEN}"
      }
    }
  }
}
```

### 2. 插件调试

**查看插件日志**：
```bash
# 启动时启用详细日志
CLAUDE_CODE_DEBUG=1 claude-code
```

**测试插件连接**：
```bash
# 在 Claude Code 中测试
"测试 GitHub 插件是否正常工作"
```

### 3. 多插件协作

您可以在配置中同时启用多个插件：

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"]
    },
    "web_reader": {
      "command": "npx",
      "args": ["-y", "@executeautomation/web-reader-mcp"]
    },
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "/allowed/path"]
    }
  }
}
```

**使用场景示例**：
```bash
"从 GitHub 获取最新的 issue，然后用 web-reader 阅读相关文档，最后用 filesystem 在本地创建文件"
```

### 4. 权限管理

**最小权限原则**：
- 只授予插件必要的权限
- 使用只读令牌而不是完整权限
- 限制文件系统插件的访问路径

**示例**：
```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "/safe/directory/only"]
    }
  }
}
```

## 常见问题排查

### 问题 1：插件无法启动

**症状**：Claude Code 报错无法连接到插件

**解决方案**：
1. 检查插件命令是否正确
2. 确保 Node.js 版本兼容
3. 尝试手动运行插件命令测试
4. 查看错误日志获取详细信息

### 问题 2：插件执行超时

**症状**：插件操作长时间无响应

**解决方案**：
```json
{
  "mcpServers": {
    "my-plugin": {
      "command": "npx",
      "args": ["-y", "plugin-name"],
      "timeout": 60000  // 增加超时时间到 60 秒
    }
  }
}
```

### 问题 3：环境变量未生效

**解决方案**：
1. 确认环境变量在 `env` 字段中正确配置
2. 检查变量名拼写是否正确
3. 尝试使用绝对路径
4. 重启 Claude Code 使配置生效

### 问题 4：插件权限被拒绝

**解决方案**：
```json
{
  "permissions": {
    "allowBash": [
      {
        "prompt": "运行插件命令",
        "command": "npx *"
      }
    ]
  }
}
```

## 最佳实践

### 1. 配置管理

- **全局配置**：用于通用插件（如 GitHub、文件系统）
- **项目配置**：用于项目特定插件
- **环境隔离**：不同环境使用不同的配置文件

### 2. 安全性

- ✅ 使用环境变量存储敏感信息
- ✅ 定期更新插件到最新版本
- ✅ 使用只读令牌
- ❌ 不要在配置文件中硬编码密钥
- ❌ 不要在生产环境使用调试模式

### 3. 性能优化

- 只启用需要的插件
- 合理设置超时时间
- 使用缓存减少重复请求
- 监控插件性能

### 4. 团队协作

- 将项目配置纳入版本控制（`.claude/settings.local.json`）
- 在项目文档中说明需要的插件
- 提供插件安装脚本
- 使用 `CLAUDE.md` 说明项目特定的插件使用方法

## 插件资源

### 官方资源
- **MCP 协议规范**：https://modelcontextprotocol.io
- **Claude Code 文档**：https://github.com/anthropics/claude-code
- **插件示例**：https://github.com/modelcontextprotocol

### 社区插件
- **Awesome MCP Servers**：社区维护的插件列表
- **NPM 搜索**：搜索 `@modelcontextprotocol/server-`

### 开发资源
- **MCP SDK**：`npm install @modelcontextprotocol/sdk`
- **插件开发指南**：官方文档的详细说明
- **示例项目**：GitHub 上的示例代码

---

**提示**：插件系统是 Claude Code 最强大的功能之一，善用插件可以极大地扩展您的工作能力！
