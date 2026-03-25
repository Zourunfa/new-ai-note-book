# 如何使用 OpenSpec 工作流进行 AI-Coding

## 什么是 OpenSpec？

[OpenSpec](https://github.com/ForceInjection/OpenSpec-practise) 是一个轻量级 CLI 工具和框架，专为 AI 辅助编程时代的**规范驱动开发（Specification-Driven Development, SDD）**设计。它确保人类和 AI 在需求生成之前达成共识，防止 AI "自由发挥"，保持对开发过程的控制。

### 核心特点

- **本地化与可审计**：支持离线/受控环境
- **AI 原生**：专为 AI 编程设计
- **多 AI 支持**：兼容 Claude Code、Cursor、Windsurf 等主流 AI 编程助手
- **结构化工作流**：Proposal → Review → Apply → Archive 循环
- **轻量级**：简单易用的 CLI 工具

---

## 安装与配置

### 1. 安装 OpenSpec

```bash
# 使用 npm 全局安装
npm install -g openspec

# 或使用项目本地安装
npm install --save-dev openspec
```

### 2. 初始化 OpenSpec

```bash
# 在项目根目录运行
openspec init
```

这将在项目中创建 OpenSpec 配置和规范目录结构。

---

## OpenSpec 工作流程

OpenSpec 采用**四阶段循环工作流**：

### 阶段 1：Proposal（提案）

创建或修改规范提案：

```bash
# 创建新的规范提案
openspec propose

# 或直接编辑规范文件
openspec edit <spec-name>
```

提案内容应包含：
- 功能目标和背景
- 技术方案
- 验收标准
- 风险评估

### 阶段 2：Review（审查）

审查规范提案：

```bash
# 审查待处理的提案
openspec review

# 查看特定提案的详情
openspec show <proposal-id>
```

在审查阶段：
- 检查规范的完整性和清晰度
- 确认技术方案可行性
- 验证验收标准是否合理

### 阶段 3：Apply（应用）

将审查通过的规范应用于开发：

```bash
# 应用规范并开始实现
openspec apply <proposal-id>
```

此时可以结合 Claude Code：
```
"根据已应用的 OpenSpec 规范，实现以下功能..."
```

### 阶段 4：Archive（归档）

完成开发后归档规范：

```bash
# 归档已完成的规范
openspec archive <proposal-id>
```

---

## 与 Claude Code 协作

### 1. 规范生成阶段

```markdown
# Claude Code 提示词示例
"请根据以下需求创建 OpenSpec 规范：
[需求描述]

规范应包含：
1. 功能描述
2. 技术方案
3. API 接口定义
4. 验收标准
5. 边界情况处理"
```

### 2. 代码实现阶段

```markdown
# Claude Code 提示词示例
"请阅读项目中的 OpenSpec 规范文件，并根据规范要求：
1. 生成完整的实现代码
2. 确保所有验收标准都能满足
3. 添加必要的单元测试"
```

### 3. 验证阶段

```markdown
# Claude Code 提示词示例
"请检查当前代码实现是否完全符合 OpenSpec 规范：
1. 对照验收标准逐项检查
2. 识别任何与规范不符的地方
3. 提供修复建议"
```

---

## 实战示例：从 Vibe 到 Spec 工作流

这是一种流行的两阶段工作流：

### 阶段 1：Vibe（探索）

使用 Gemini 或其他 AI 进行快速探索：
```
"探索 [项目主题] 的最佳实践和可能的技术方案"
```

输出：深度研究报告（Deep Research Report）

### 阶段 2：SDD（规范驱动开发）

使用 OpenSpec 进行结构化开发：
1. 基于研究报告创建 Proposal
2. Review 规范
3. Apply 并使用 Claude Code 实现
4. 完成后 Archive

---

## 高级用法

### 1. 与 OpenCode 结合

OpenSpec 可以与 OpenCode 工具结合，构建企业级 AI 编码解决方案：

```bash
# OpenCode + OpenSpec 工作流
opencode init
openspec init
# 循环：propose → review → apply → archive
```

### 2. 多语言支持

OpenSpec 支持多种编程语言的规范定义：
- JavaScript/TypeScript
- Python
- Go
- Rust
- Java

### 3. 企业集成

- 支持团队协作
- 规范版本控制
- CI/CD 集成

---

## 最佳实践

### 1. 规范优先

始终先定义规范，再开始编码。这能避免 AI 产生偏离需求的实现。

### 2. 明确验收标准

规范中的验收标准必须是：
- 可测试的
- 明确的
- 完整的

### 3. 迭代优化

- 小步快跑：每个规范应聚焦单一功能
- 及时归档：完成后立即归档
- 持续回顾：定期回顾和优化规范模板

### 4. 团队协作

- 规范审查应有团队参与
- 保持规范的版本控制
- 建立规范模板库

---

## 资源链接

- [OpenSpec 实践指南 GitHub](https://github.com/ForceInjection/OpenSpec-practise)
- [OpenSpec vs SpecKit 对比](https://jimmysong.io/zh/book/ai-handbook/sdd/openspec/)
- [从 Vibe 到 Spec 工作流](https://xkcoding.com/2026-01-22-vibe-to-spec-ai-coding-workflow.html)
- [企业级 AI 编码实践](https://aicoding.csdn.net/6966226a6554f1331aa1b6c0.html)
- [OpenSpec 实战教程](https://www.cnblogs.com/whuanle/p/19581835)

---

## 总结

OpenSpec 工作流通过**结构化的规范管理**和**清晰的四阶段循环**，为 AI 辅助编程提供了可控、可审计、可协作的开发框架。它特别适合需要严格规范管理的企业级项目和团队协作场景。

结合 Claude Code 使用时，OpenSpec 可以作为 AI 编程的"指挥官"，确保 AI 的输出始终与团队共识保持一致。
