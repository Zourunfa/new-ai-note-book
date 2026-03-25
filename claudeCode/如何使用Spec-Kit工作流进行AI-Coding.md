# 如何使用 Spec-Kit 工作流进行 AI-Coding

## 什么是 Spec-Kit？

[Spec-Kit](https://github.com/github/spec-kit) 是 GitHub 推出的开源 CLI 工具包（MIT 许可证），它将**规范（Specification）**置于工程过程的中心。Spec-Kit 与 GitHub Copilot、Claude Code、Gemini CLI 等 AI 编码代理协同工作，提供结构化的开发工作流。

### 核心特点

- **规范驱动开发（Spec-Driven Development, SDD）**：将规范作为主要开发产物，而非代码本身
- **AI 原生设计**：专为 AI 辅助编程时代设计
- **兼容性强**：支持多种主流 AI 编程助手
- **结构化工作流**：通过 slash 命令提供清晰的开发流程

---

## 安装与初始化

### 1. 安装 Spec-Kit

```bash
# 使用 npm 安装
npm install -g spec-kit

# 或使用 pnpm
pnpm add -g spec-kit
```

### 2. 初始化项目

```bash
# 在项目根目录运行
spec-kit init
```

初始化后，项目将获得 spec-kit 的 slash 命令支持。

---

## Spec-Kit 工作流程

### 阶段 1：编写规范（Specification）

在编写代码之前，首先创建详细的规范文档。规范应包含：

1. **功能描述**：清晰说明要实现什么功能
2. **技术要求**：技术栈、依赖、性能要求
3. **验收标准**：明确的完成标准
4. **边界情况**：需要考虑的边缘场景

### 阶段 2：使用 AI 生成实现

基于规范，使用 AI 工具（如 Claude Code）生成代码：

```
# Claude Code 示例提示词
"根据项目中的规范文档，实现 [功能名称]。请确保：
1. 严格遵循规范中定义的接口
2. 满足所有验收标准
3. 处理所有边界情况"
```

### 阶段 3：验证与迭代

验证实现是否符合规范：
- 运行测试
- 检查是否符合验收标准
- 如有偏差，调整规范或代码

---

## 实用技巧

### 1. Spec-First 开发模式

将规范作为唯一真实来源（Single Source of Truth），所有代码决策都应回溯到规范。

### 2. 规范精细化程度

根据项目需求选择合适的规范详细程度：
- **Spec-first**：完全先写规范，再写代码
- **Spec-anchored**：以规范为锚点，适度调整
- **Spec-as-source**：规范即源代码（如某些配置驱动项目）

### 3. 与 Claude Code 配合

```bash
# 在 Claude Code 中
# 1. 先让 AI 阅读规范
"请阅读项目的 spec 文档"

# 2. 基于规范生成代码
"基于上述规范，生成实现代码"

# 3. 验证规范一致性
"检查当前实现是否完全符合规范要求"
```

---

## 资源链接

- [GitHub Spec-Kit 仓库](https://github.com/github/spec-kit)
- [Spec-Driven Development 研究论文](https://arxiv.org/abs/2602.00180)
- [My LLM coding workflow going into 2026](https://medium.com/@addyosmani/my-llm-coding-workflow-going-into-2026-52fe1681325e)
- [GitHub Blog: Spec-driven development with AI](https://github.blog/ai-and-ml/generative-ai/spec-driven-development-with-ai-get-started-with-a-new-open-source-toolkit/)
- [Best Spec-Driven Development Tools for AI Coding in 2026](https://www.augmentcode.com/tools/best-spec-driven-development-tools)

---

## 总结

Spec-Kit 工作流的核心思想是**将规范作为开发的中心**，通过"先规范、后实现"的模式，确保 AI 辅助编程的输出符合预期，减少返工，提高代码质量。
