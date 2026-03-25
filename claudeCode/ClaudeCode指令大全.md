# Claude Code 指令大全

## 📚 目录
- [基础命令](#基础命令)
- [技能命令](#技能命令)
- [任务管理](#任务管理)
- [Git 操作](#git-操作)
- [配置相关](#配置相关)
- [工具使用](#工具使用)
- [快捷技巧](#快捷技巧)

---

## 基础命令

### `/help`
- **功能**: 显示帮助信息和可用命令
- **用法**: 直接输入 `/help`

### `/clear`
- **功能**: 清空当前对话历史
- **用法**: 直接输入 `/clear`

### `/fast`
- **功能**: 切换快速输出模式（使用相同模型，输出更快）
- **用法**: 直接输入 `/fast`

### `/loop`
- **功能**: 设置循环执行任务
- **用法**: `/loop 5m /command`（每5分钟执行一次命令，默认10分钟）

---

## 技能命令

### `/commit`
- **功能**: 创建 Git 提交
- **用法**: `/commit -m "提交信息"`
- **说明**: 自动分析更改、添加文件并创建提交

### `/config` 或 `update-config`
- **功能**: 配置 Claude Code（settings.json）
- **用法场景**:
  - 设置权限：`允许 npm 命令`
  - 配置钩子：`每次 X 之前做 Y`
  - 设置环境变量：`set DEBUG=true`
  - 修改主题/模型等

### `/simplify`
- **功能**: 审查并改进代码质量
- **检查项**: 代码复用、质量、效率
- **用法**: `/simplify` 或在修改代码后自动触发

### Figma 相关技能
- `figma:implement-design`: 将 Figma 设计转换为代码
- `figma:code-connect-components`: 连接 Figma 组件到代码
- `figma:create-design-system-rules`: 生成设计系统规则

### `/slides` 或 `slides-generator`
- **功能**: 生成交互式演示文稿（React + Tailwind）
- **触发关键词**: slides, presentation, PPT, demo, benchmark

---

## 任务管理

### 查看任务
- **命令**: `/tasks` 或使用 TaskList 工具
- **功能**: 列出所有待处理任务

### 创建任务
- **功能**: TaskCreate 工具
- **参数**:
  - `subject`: 任务标题（简短）
  - `description`: 详细描述
  - `activeForm`: 进行中显示文本（可选）

### 更新任务
- **功能**: TaskUpdate 工具
- **状态流转**: pending → in_progress → completed
- **可更新字段**:
  - `status`: 任务状态
  - `subject`: 标题
  - `description`: 描述
  - `addBlocks`: 阻塞的任务ID列表
  - `addBlockedBy`: 依赖的任务ID列表

### 任务依赖
- 设置依赖关系确保任务按正确顺序执行
- 被阻塞的任务无法开始，直到依赖任务完成

---

## Git 操作

### 提交更改
1. **自动提交**: `/commit`
   - 自动运行 git status, git diff, git log
   - 分析更改并生成提交信息
   - 添加相关文件并提交

2. **手动提交**:
   ```bash
   git add <files>
   git commit -m "message"
   ```

### 创建 Pull Request
- **命令**: 使用 `gh pr create`
- **流程**:
  1. 分析分支更改
  2. 生成标题和描述
  3. 推送到远程（如需要）
  4. 创建 PR

### 安全协议
- ❌ 不运行破坏性命令（除非明确指示）
- ❌ 不跳过 hooks（--no-verify）
- ❌ 不强制推送到 main/master
- ✅ 优先创建新提交而非修改旧提交
- ✅ Hook 失败时修复问题并创建新提交

---

## 配置相关

### settings.json 配置项

#### 权限设置
```json
{
  "permissions": {
    "allowed": ["npm", "git"],
    "blocked": ["rm -rf"]
  }
}
```

#### 钩子（Hooks）
```json
{
  "hooks": {
    "prePrompt": "命令执行前",
    "postPrompt": "命令执行后",
    "ToolUse::Bash": "shell命令前后",
    "ToolUse::Edit": "文件编辑后"
  }
}
```

#### 环境变量
```json
{
  "env": {
    "DEBUG": "true",
    "API_KEY": "your-key"
  }
}
```

### 自动化行为
- 设置自动化：`每次保存文件时运行测试`
- 需要配置在 settings.json 的 hooks 中
- 示例：
  ```json
  {
    "hooks": {
      "ToolUse::Write::post": "npm test"
    }
  }
  ```

---

## 工具使用

### 文件操作
- **Read**: 读取文件内容
- **Write**: 写入新文件（会覆盖）
- **Edit**: 编辑现有文件（推荐用于修改）

### 搜索
- **Glob**: 文件名模式匹配
  - 用法：`**/*.js`, `src/**/*.ts`
- **Grep**: 内容搜索
  - 支持正则表达式
  - 输出模式：content, files_with_matches, count

### 代码执行
- **Bash**: 执行 shell 命令
  - 支持后台运行：`run_in_background: true`
  - 支持超时设置：`timeout: 120000`

### AI 工具
- **Agent**: 启动子代理处理复杂任务
  - `general-purpose`: 通用代理
  - `Explore`: 代码库探索
  - `Plan`: 实现计划设计
- **AskUserQuestion**: 向用户提问获取输入
- **EnterPlanMode**: 进入计划模式

---

## 快捷技巧

### 高效工作流
1. **并行操作**: 在单个响应中调用多个独立工具
2. **专用工具优先**: 使用 Glob/Grep 而非 bash 命令
3. **避免重复**: 创建任务列表避免遗漏工作

### 输入技巧
- 使用自然语言描述任务
- 提供具体上下文和需求
- 明确说不清楚的需求

### 输出效率
- 保持回复简洁直接
- 代码引用使用 `file:line` 格式
- 优先展示关键信息

---

## Cron 定时任务

### 创建定时任务
- **命令**: `CronCreate`
- **参数**:
  - `cron`: 标准 cron 表达式（分 时 日 月 周）
  - `prompt`: 要执行的提示
  - `recurring`: 是否循环（默认 true）

### 示例
```javascript
// 每5分钟执行
"*/5 * * * *"

// 工作日早上9点
"0 9 * * 1-5"

// 一次性任务
{ cron: "30 14 28 2 *", recurring: false }
```

### 管理
- **列出任务**: `CronList`
- **删除任务**: `CronDelete`
- 注意：任务仅在会话期间有效，最长7天

---

## 工作区（Worktree）

### 进入工作区
- **命令**: `EnterWorktree`
- **触发**: 用户明确提到 "worktree"
- **行为**:
  - 创建隔离的 git worktree
  - 切换会话工作目录
  - 创建新分支

### 退出工作区
- **命令**: `ExitWorktree`
- **参数**:
  - `action`: "keep" 或 "remove"
  - `discard_changes`: 是否放弃未提交更改

---

## 最佳实践

### ✅ 推荐做法
1. 明确描述需求和上下文
2. 使用专用工具而非 bash 命令
3. 定期提交代码（使用 `/commit`）
4. 使用任务列表管理复杂工作
5. 利用并行工具调用提高效率

### ❌ 避免做法
1. 模糊的指令描述
2. 过度工程化（保持简单）
3. 破坏性操作（删除、强制推送）
4. 跳过安全检查（--no-verify）
5. 重复读取相同文件

---

## 获取帮助

- **GitHub Issues**: https://github.com/anthropics/claude-code/issues
- **内置帮助**: `/help`
- **技能帮助**: `/skill --help`（特定技能）

---

*最后更新: 2026-03-23*
