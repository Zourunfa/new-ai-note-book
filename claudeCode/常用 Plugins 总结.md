# 常用 Plugins 总结

本文档总结了 Claude Code 生态中最常用、最实用的 MCP（Model Context Protocol）Plugins，帮助你扩展 Claude Code 的功能。

## 🎯 什么是 MCP Plugins？

MCP (Model Context Protocol) 是 Claude Code 的插件系统，允许：
- 🔌 扩展 Claude 的能力
- 🌐 连接外部服务和 API
- 🛠️ 添加特定领域的工具
- 🤖 集成第三方 AI 服务

---

## 📊 最常用 MCP Plugins

### 1. Figma MCP Plugin ⭐⭐⭐⭐⭐

**功能：**
- 🎨 从 Figma 设计稿生成代码
- 🔗 建立 Figma 与代码组件的映射
- 📐 提取设计令牌和规范
- 🎯 1:1 视觉保真度实现

**适用场景：**
- 前端开发
- UI/UX 实现
- 设计系统开发
- 原型快速实现

**前置要求：**
- Figma API Token
- Figma 文件访问权限

**使用示例：**
```bash
/figma:implement-design https://figma.com/file/...
/figma:code-connect-components
/figma:create-design-system-rules
```

**配置方法：**
```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-figma"]
    }
  }
}
```

---

### 2. Web Reader MCP Plugin ⭐⭐⭐⭐⭐

**功能：**
- 🌐 获取和转换网页内容
- 📄 保留图片和链接
- 📝 Markdown 格式输出
- 🔍 缓存支持

**适用场景：**
- 文档研究
- 技术博客阅读
- 网站内容分析
- 竞品调研

**使用示例：**
```bash
# 基础使用
mcp__web_reader__webReader("https://example.com")

# 高级选项
mcp__web_reader__webReader(
  url="https://example.com",
  return_format="markdown",
  retain_images=true,
  with_images_summary=true
)
```

**配置方法：**
```json
{
  "mcpServers": {
    "web-reader": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-web-reader"]
    }
  }
}
```

**最佳实践：**
- 启用缓存以提高性能
- 使用 `with_links_summary` 获取链接概览
- 设置合理的超时时间（默认 20 秒）

---

### 3. Vision MCP Plugin (4.5v) ⭐⭐⭐⭐

**功能：**
- 👁️ AI 图像分析
- 🎨 视觉内容理解
- 📐 布局结构识别
- 🖼️ 图片转代码（前端）

**适用场景：**
- UI 复刻和重构
- 设计稿分析
- 图片内容提取
- 可访问性分析

**使用示例：**
```bash
# 前端代码复制
mcp__4_5v_mcp__analyze_image(
  imageSource="https://example.com/screenshot.png",
  prompt="Describe in detail the layout structure, color style, main components, and interactive elements of the website in this image to facilitate subsequent code generation by the model."
)

# 通用分析
mcp__4_5v_mcp__analyze_image(
  imageSource="https://example.com/image.png",
  prompt="Extract all text content from this image"
)
```

**配置方法：**
```json
{
  "mcpServers": {
    "4.5v-mcp": {
      "command": "npx",
      "args": ["-y", "4.5v-mcp"]
    }
  }
}
```

**提示词技巧：**
- **前端代码复制**：使用标准提示词模板
- **内容提取**：明确说明需要提取的内容类型
- **设计分析**：指定分析维度（颜色、布局、组件）

---

### 4. GitHub MCP Plugin ⭐⭐⭐⭐

**功能：**
- 📦 仓库管理
- 🔍 Issue 和 PR 操作
- 🌿 分支管理
- 🐛 问题追踪

**适用场景：**
- 开源项目维护
- CI/CD 集成
- 团队协作
- 代码审查自动化

**使用示例：**
```bash
# 通过 gh 命令（CLI 工具）
gh pr create --title "Fix bug" --body "Description"
gh issue list
gh repo view
```

**配置方法：**
```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"]
    }
  }
}
```

---

### 5. Database MCP Plugin ⭐⭐⭐⭐

**功能：**
- 🗄️ 多数据库支持（PostgreSQL, MySQL, SQLite）
- 📊 查询执行
- 📋 Schema 探索
- 🔍 数据分析

**适用场景：**
- 后端开发
- 数据分析
- 数据库迁移
- 报表生成

**配置方法：**
```json
{
  "mcpServers": {
    "postgres": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-postgres", "postgresql://user:pass@localhost:5432/db"]
    }
  }
}
```

**使用示例：**
```bash
# 查询数据库
SELECT * FROM users WHERE created_at > '2026-01-01';

# 探索 Schema
\dt
\d users
```

---

### 6. Filesystem MCP Plugin ⭐⭐⭐⭐

**功能：**
- 📁 文件系统操作
- 🔍 高级搜索
- 📝 批量文件处理
- 🔄 文件监控

**适用场景：**
- 项目重构
- 代码生成
- 批量处理
- 文件组织

**配置方法：**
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

---

### 7. Brave Search MCP Plugin ⭐⭐⭐

**功能：**
- 🔍 网络搜索
- 📚 实时信息获取
- 🌐 多语言支持
- ⚡ 快速结果

**适用场景：**
- 技术文档查找
- 问题调试
- 最新资讯
- 竞品分析

**配置方法：**
```json
{
  "mcpServers": {
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-brave-search"]
    }
  }
}
```

---

## 🛠️ 开发工具类 Plugins

### 8. Docker MCP Plugin ⭐⭐⭐

**功能：**
- 🐳 容器管理
- 📦 镜像操作
- 🌐 网络配置
- 📊 资源监控

**适用场景：**
- DevOps
- 容器化应用
- 微服务架构
- 本地开发环境

**配置方法：**
```json
{
  "mcpServers": {
    "docker": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-docker"]
    }
  }
}
```

---

### 9. Kubernetes MCP Plugin ⭐⭐⭐

**功能：**
- ☸️ 集群管理
- 🚀 Pod 操作
- 📊 资源监控
- 🔧 配置管理

**适用场景：**
- K8s 运维
- 云原生应用
- 大规模部署
- 服务网格

---

### 10. AWS MCP Plugin ⭐⭐⭐

**功能：**
- ☁️ AWS 服务集成
- 🗄️ S3 操作
- 🔄 Lambda 管理
- 📊 CloudWatch 监控

**适用场景：**
- 云基础设施
- Serverless 应用
- AWS 迁移
- 成本优化

---

## 🎨 设计与内容类 Plugins

### 11. Puppeteer MCP Plugin ⭐⭐⭐

**功能：**
- 🌐 网页自动化
- 📸 截图生成
- 🔍 内容抓取
- 🧪 E2E 测试

**适用场景：**
- 爬虫开发
- 自动化测试
- 内容监控
- 截图服务

---

### 12. Slack MCP Plugin ⭐⭐⭐

**功能：**
- 💬 消息发送
- 📢 通知集成
- 👥 团队协作
- 📊 数据同步

**适用场景：**
- 团队通知
- 部署提醒
- 错误报警
- 自动报告

---

## 📝 配置管理

### 全局配置文件位置
- **macOS**: `~/Library/Application Support/Claude/settings.json`
- **Linux**: `~/.config/Claude/settings.json`
- **Windows**: `%APPDATA%\Claude\settings.json`

### 项目级配置
在项目根目录创建 `.clauderc` 或 `settings.local.json`：

```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-figma"],
      "env": {
        "FIGMA_ACCESS_TOKEN": "your-token-here"
      }
    },
    "web-reader": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-web-reader"]
    }
  }
}
```

---

## 🚀 最佳实践

### 1. 按需加载
只配置项目需要的 MCP Servers，避免启动延迟。

### 2. 环境变量管理
使用 `.env` 文件管理敏感信息：
```bash
FIGMA_ACCESS_TOKEN=xxx
GITHUB_TOKEN=xxx
DATABASE_URL=xxx
```

### 3. 权限控制
在 `settings.json` 中明确权限：
```json
{
  "permissions": {
    "allow": ["npm", "git", "node"],
    "deny": ["rm -rf", "sudo"]
  }
}
```

### 4. 错误处理
配置 MCP Servers 的健康检查和重试逻辑。

---

## 🔍 故障排查

### MCP Server 无法启动？
1. 检查 Node.js 版本（>= 18）
2. 确认网络连接
3. 查看错误日志
4. 验证 API Token 有效性

### 配置未生效？
1. 重启 Claude Code
2. 检查 JSON 语法
3. 确认文件路径正确
4. 查看系统权限

### 性能问题？
1. 减少启用的 MCP Servers
2. 启用缓存（如 Web Reader）
3. 使用本地 MCP Servers
4. 优化查询频率

---

## 📚 官方资源

- [MCP 官方文档](https://modelcontextprotocol.io)
- [MCP Servers 列表](https://github.com/modelcontextprotocol/servers)
- [Claude Code Plugin 开发指南](./Claude%20Code%20Plugin%20开发与发布完整指南.md)
- [Claude-Code经典MCP介绍与教学](./Claude-Code经典MCP介绍与教学.md)

---

## 🌟 社区 Plugins

### 推荐的非官方 Plugins
- **Jira MCP**: Jira 集成
- **Notion MCP**: Notion 数据同步
- **Linear MCP**: 项目管理
- **MongoDB MCP**: MongoDB 操作

### 发现更多 Plugins
- GitHub 搜索 `mcp-server`
- npm 搜索 `@modelcontextprotocol`
- Claude Code 官方论坛

---

**最后更新：** 2026-03-24
**维护者：** Fly with AI Team

## 📝 更新日志
- 2026-03-24: 初始版本，涵盖 12 个常用 MCP Plugins
