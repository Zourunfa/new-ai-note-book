# 后端开发学习项目

欢迎来到后端开发学习项目！这是一个完整的后端开发学习资源，包含 PostgreSQL、Node.js、TypeScript 和 Docker 的完整教程。

## 📚 学习文档

### 1. [PostgreSQL 基础教程](./docs/01-PostgreSQL基础教程.md)
从零开始学习 PostgreSQL 数据库，包括：
- Docker 安装和配置
- 基础 SQL 语法
- PostgreSQL 高级特性
- 性能优化技巧

### 2. [后端开发教程](./docs/02-后端开发教程.md)
Node.js + TypeScript + PostgreSQL 完整后端开发指南，包括：
- 项目初始化和架构设计
- REST API 开发
- 认证和授权
- 错误处理和日志
- 测试和部署

### 3. [Docker 完全指南](./docs/03-Docker完全指南.md)
Docker 容器化完整指南，包括：
- Docker 基础概念
- Dockerfile 编写
- Docker Compose 实战
- 生产环境部署

## 🚀 快速开始

### 前置要求

- macOS (推荐) 或 Windows
- Docker Desktop 已安装
- Node.js 20+
- pnpm (可选)

### 一键启动开发环境

```bash
# 1. 复制环境变量文件
cp examples/.env.example .env

# 2. 启动 PostgreSQL 和开发服务器
docker-compose -f examples/docker-compose.yml up -d

# 3. 查看服务状态
docker-compose -f examples/docker-compose.yml ps

# 4. 查看日志
docker-compose -f examples/docker-compose.yml logs -f

# 5. 访问数据库管理界面
# 浏览器打开: http://localhost:8080
# 服务器: postgres
# 用户名: learnuser
# 密码: mysecretpassword
# 数据库: learndb
```

### 连接数据库

```bash
# 使用 Docker 容器连接
docker exec -it backend-postgres psql -U learnuser -d learndb

# 或使用本地 psql 客户端
brew install postgresql
psql -h localhost -p 5432 -U learnuser -d learndb
```

## 📁 项目结构

```
后端/
├── docs/                          # 学习文档
│   ├── 01-PostgreSQL基础教程.md
│   ├── 02-后端开发教程.md
│   └── 03-Docker完全指南.md
├── examples/                      # 示例配置文件
│   ├── package.json              # Node.js 依赖配置
│   ├── docker-compose.yml        # Docker 编排配置
│   ├── Dockerfile                # 开发环境镜像
│   ├── Dockerfile.prod           # 生产环境镜像
│   ├── .env.example              # 环境变量示例
│   └── tsconfig.json             # TypeScript 配置
└── README.md                      # 本文件
```

## 🎯 学习路径

### 第一阶段：数据库基础（2-3周）
1. 阅读 [PostgreSQL 基础教程](./docs/01-PostgreSQL基础教程.md)
2. 安装 Docker Desktop
3. 启动 PostgreSQL 容器
4. 学习基础 SQL 语法
5. 掌握 PostgreSQL 高级特性

**实践项目**：创建一个博客数据库，包含用户、文章、评论表

### 第二阶段：后端开发（3-4周）
1. 阅读 [后端开发教程](./docs/02-后端开发教程.md)
2. 初始化 Node.js 项目
3. 连接 PostgreSQL 数据库
4. 开发 REST API
5. 实现用户认证

**实践项目**：开发一个博客 API，包含用户注册、登录、文章 CRUD

### 第三阶段：容器化部署（2-3周）
1. 阅读 [Docker 完全指南](./docs/03-Docker完全指南.md)
2. 编写 Dockerfile
3. 使用 Docker Compose 编排
4. 生产环境部署

**实践项目**：将博客 API 容器化并部署

### 第四阶段：进阶提升（持续学习）
1. 性能优化
2. 缓存（Redis）
3. 消息队列
4. 微服务架构

## 🛠️ 常用命令

### Docker 命令

```bash
# 启动所有服务
docker-compose -f examples/docker-compose.yml up -d

# 停止所有服务
docker-compose -f examples/docker-compose.yml down

# 查看服务状态
docker-compose -f examples/docker-compose.yml ps

# 查看服务日志
docker-compose -f examples/docker-compose.yml logs -f backend

# 进入容器
docker-compose -f examples/docker-compose.yml exec backend sh

# 重启服务
docker-compose -f examples/docker-compose.yml restart backend
```

### 数据库命令

```bash
# 连接数据库
docker exec -it backend-postgres psql -U learnuser -d learndb

# 备份数据库
docker exec backend-postgres pg_dump -U learnuser learndb > backup.sql

# 恢复数据库
docker exec -i backend-postgres psql -U learnuser learndb < backup.sql
```

## 📖 推荐学习资源

### 官方文档
- [PostgreSQL 文档](https://www.postgresql.org/docs/)
- [Node.js 文档](https://nodejs.org/docs)
- [Express 文档](https://expressjs.com/)
- [Prisma 文档](https://www.prisma.io/docs)
- [Docker 文档](https://docs.docker.com/)

### 学习网站
- [PostgreSQL Tutorial](https://www.postgresqltutorial.com/)
- [Node.js Best Practices](https://github.com/goldbergyoni/nodebestpractices)
- [Docker Labs](https://github.com/docker/labs)

## 🎓 学习建议

1. **循序渐进**：按顺序学习文档，不要跳过基础内容
2. **动手实践**：每个知识点都要亲自实践
3. **构建项目**：学完每个阶段后，构建一个小项目
4. **记录笔记**：记录遇到的问题和解决方案
5. **代码质量**：遵循最佳实践，编写可维护的代码

## ❓ 常见问题

### Q: Mac M1/M2 可以使用吗？
A: 可以！Docker Desktop 已经完全支持 Apple Silicon，性能很好。

### Q: 需要多少内存？
A: 建议 16GB 以上，Docker 默认分配 8GB 给虚拟机。

### Q: 可以用 Windows 吗？
A: 可以，但需要安装 WSL 2。推荐使用 Mac 进行学习。

### Q: 没有编程基础可以学吗？
A: 建议先学习 JavaScript 基础，再开始后端开发。

## 📞 获取帮助

如果在学习过程中遇到问题：
1. 查看文档中的错误排查部分
2. 搜索错误信息
3. 查阅官方文档
4. 在社区提问

## 📄 许可证

MIT License

---

**祝你学习愉快！🎉**

记住：实践是最好的学习方式。开始动手吧！
