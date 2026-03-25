# 前后端编码常用 Skills 总结

本文档总结了 Claude Code 中前后端开发最常用的 Skills，帮助开发者快速找到合适的工具。

## 🎯 核心 Skills 概览

### 1. 自动化与工作流类

#### `/loop` - 定时任务执行
**使用场景：**
- 代码提交后自动运行测试
- 定期检查部署状态
- 监控长时间运行的构建任务
- 定期执行代码质量检查

**示例用法：**
```bash
/loop 5m /test              # 每5分钟运行一次测试
/loop 10m npm run build     # 每10分钟检查构建状态
/loop 1h /babysit-prs       # 每小时检查 PR 状态
```

**最佳实践：**
- 避免过于频繁的轮询（最小间隔建议 5 分钟）
- 使用清晰的命令描述
- 完成后记得停止循环任务

---

### 2. 代码质量类

#### `/simplify` - 代码简化和重构
**使用场景：**
- 代码审查后清理
- 识别并消除重复代码
- 优化算法效率
- 改进代码可读性

**自动处理：**
- ✅ 代码复用问题
- ✅ 性能优化机会
- ✅ 效率低下模式
- ✅ 不必要的复杂度

**示例：**
```bash
/simplify                   # 简化当前更改
git commit && /simplify     # 提交后清理代码
```

---

### 3. 配置管理类

#### `/update-config` - 配置管理
**使用场景：**
- 设置环境变量
- 配置自动化钩子（hooks）
- 管理权限设置
- 配置主题和模型

**常用配置：**
```bash
/update-config              # 打开配置向导
/update-config "allow npm commands"
/update-config "set DEBUG=true"
/update-config "before commit run test"
```

**适用场景：**
- 首次环境设置
- 团队配置标准化
- 自动化工作流配置

---

## 🌐 前端开发专用

### UI 实现类

#### `/figma:implement-design` - Figma 设计实现
**触发关键词：**
- "implement design"
- "generate code from Figma"
- "build Figma design"

**功能：**
- 1:1 视觉保真度转换
- 自动生成 React + Tailwind 代码
- 响应式布局处理
- 设计令牌（tokens）提取

**前置要求：**
- 需要 Figma MCP 服务器连接
- 有效的 Figma 文件 URL

**示例：**
```bash
/figma:implement-design https://figma.com/file/...
```

---

#### `/figma:code-connect-components` - 组件映射
**触发关键词：**
- "code connect"
- "connect component to code"
- "map component"

**功能：**
- 建立 Figma 组件与代码组件的映射
- 设计系统文档生成
- 组件属性同步

**使用场景：**
- 设计系统维护
- 组件库开发
- 设计与开发协作

---

#### `/slides-generator` - 演示文稿生成
**触发关键词：**
- "slides", "presentation", "PPT", "demo", "benchmark"

**功能：**
- 生成 React + Tailwind 演示文稿
- 交互式幻灯片
- 自动布局和样式

**使用场景：**
- 技术分享
- 项目演示
- 产品展示

**示例：**
```bash
/slides-generator "创建一个关于 React 性能优化的演示"
```

---

### 设计系统类

#### `/figma:create-design-system-rules` - 设计系统规则
**触发关键词：**
- "create design system rules"
- "generate rules for my project"
- "set up design rules"

**功能：**
- 项目特定的设计规范
- 代码风格指南
- 组件使用约定

---

## 🖥️ 后端开发专用

### API 开发类

#### `/claude-api` - Claude API 集成
**触发条件：**
- 代码中导入 `anthropic`, `@anthropic-ai/sdk`, `claude_agent_sdk`
- 用户明确要求使用 Claude API

**功能：**
- API 端点创建
- 流式响应处理
- 错误处理和重试逻辑
- 成本优化

**示例代码模式：**
```typescript
import Anthropic from '@anthropic-ai/sdk'

// Claude Code 会自动识别并提供帮助
```

**使用场景：**
- AI 功能集成
- 聊天应用开发
- 文本处理服务
- 智能助手开发

---

## 📦 通用开发场景

### 版本控制集成
```bash
git add .
/loop 5m /test              # 提交前测试
git commit -m "feat: ..."
```

### 代码审查流程
```bash
git diff
/simplify                   # 清理代码
git commit
```

### 部署监控
```bash
/loop 10m "check deploy status"
```

---

## 🚀 高级技巧

### 1. 组合使用 Skills
```bash
# 完整开发工作流
/update-config "before commit run test"  # 配置钩子
/figma:implement-design [URL]             # 实现设计
/simplify                                 # 清理代码
/loop 5m /test                            # 持续测试
```

### 2. 自定义钩子配置
```json
{
  "hooks": {
    "preCommit": "npm run lint && npm run test",
    "postCommit": "/loop 10m check-deploy"
  }
}
```

### 3. 团队协作配置
- 统一的代码风格配置
- 共享的设计系统规则
- 标准化的测试钩子

---

## 📋 最佳实践清单

### ✅ DO - 推荐做法
- **提前配置**：在项目开始时设置好 hooks 和权限
- **定期简化**：每次提交后使用 `/simplify` 保持代码质量
- **合理轮询**：根据实际需求设置 `/loop` 间隔
- **设计先行**：使用 Figma Skills 前先完成设计稿
- **权限管理**：只允许必要的命令权限

### ❌ DON'T - 避免做法
- 不要在单次会话中运行多个相同的 loop
- 不要过于频繁的轮询（低于 5 分钟）
- 不要在未测试的设计稿上使用 implement-design
- 不要忽略 `/simplify` 的建议
- 不要在配置中硬编码敏感信息

---

## 🔍 故障排查

### Skill 不生效？
1. 检查关键词是否正确
2. 确认相关 MCP 服务器已连接（Figma Skills）
3. 查看 `settings.json` 配置
4. 重启 Claude Code

### Loop 任务不停止？
使用 `/loop stop` 或检查后台进程

### 配置未应用？
1. 确认使用 `/update-config` 而非手动编辑
2. 检查配置文件权限
3. 查看钩子日志

---

## 📚 相关资源

- [Claude Code Skill 开发指南](./Claude%20Code%20Skill%20开发与发布指南.md)
- [Claude Code Plugin 开发指南](./Claude%20Code%20Plugin%20开发与发布完整指南.md)
- [Claude Code 使用技巧](./Claude%20Code%20使用技巧.md)
- [Claude-Code经典MCP介绍与教学](./Claude-Code经典MCP介绍与教学.md)

---

**最后更新：** 2026-03-24
**维护者：** Fly with AI Team
