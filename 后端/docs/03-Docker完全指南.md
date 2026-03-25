# Docker 完全指南 - Mac 开发环境

## 目录
- [Docker 基础概念](#docker-基础概念)
- [Docker 安装](#docker-安装)
- [基础命令](#基础命令)
- [Dockerfile 编写](#dockerfile-编写)
- [Docker Compose](#docker-compose)
- [数据库容器化](#数据库容器化)
- [应用容器化](#应用容器化)
- [生产部署](#生产部署)
- [最佳实践](#最佳实践)

---

## Docker 基础概念

### 核心概念

```
┌─────────────────────────────────────────────────────┐
│                   Docker Engine                     │
├─────────────────────────────────────────────────────┤
│                                                     │
│  ┌──────────┐         ┌──────────┐                │
│  │  Image   │  --->   │ Container│                │
│  │  (镜像)  │  运行   │ (容器)   │                │
│  └──────────┘         └──────────┘                │
│       ↓                      ↓                      │
│  只读模板              运行实例                     │
│  应用代码              可写层                       │
│  依赖项              进程/服务                      │
│                                                     │
├─────────────────────────────────────────────────────┤
│                   Docker Registry                  │
│  (Docker Hub, Registry)                            │
└─────────────────────────────────────────────────────┘
```

### 为什么要使用 Docker？

**一致的环境**：
- 开发、测试、生产环境完全一致
- "在我的机器上能运行"问题终结者

**资源隔离**：
- 每个容器独立运行
- 不影响宿主机和其他容器

**快速部署**：
- 秒级启动服务
- 简单的配置管理

**版本控制**：
- 镜像版本化管理
- 轻松回滚

---

## Docker 安装

### 1. 下载 Docker Desktop for Mac

```bash
# 访问官网下载
# https://www.docker.com/products/docker-desktop/

# 选择 Mac with Apple silicon 版本（M1/M2/M3）
# 或 Mac with Intel chip 版本
```

### 2. 安装 Docker Desktop

```bash
# 1. 打开下载的 .dmg 文件
# 2. 拖拽 Docker 到 Applications 文件夹
# 3. 启动 Docker Desktop
# 4. 接受许可协议
# 5. 等待 Docker 引擎启动（菜单栏显示 whale 图标）
```

### 3. 验证安装

```bash
# 检查 Docker 版本
docker --version
# Docker version 24.0.7, build afdd53b

# 检查 Docker Compose 版本
docker-compose --version
# Docker Compose version v2.23.0

# 运行测试容器
docker run hello-world

# 查看系统信息
docker info
```

### 4. 配置 Docker Desktop

推荐配置：

```bash
# 打开 Docker Desktop 设置
# Settings -> General

# 1. 启动时自动启动 Docker Desktop
# ☑ Start Docker Desktop when you sign in to your Mac

# 2. 使用容器化虚拟机
# ☑ Use containerized virtual machine (better performance)

# Settings -> Resources -> Advanced

# 3. 资源限制（根据你的 Mac 配置调整）
# Memory: 8-16 GB
# CPUs: 4-8 cores
# Disk image size: 64 GB+

# Settings -> Resources -> File Sharing

# 4. 文件共享（仅添加必要的目录）
# /Users
# /Volumes
# /tmp
# /private/tmp
```

### 5. Docker Hub 账号（可选）

```bash
# 注册 Docker Hub 账号
# https://hub.docker.com/

# 在 Docker Desktop 中登录
# 点击菜单栏 whale 图标 -> Sign in

# 或使用命令行登录
docker login
```

---

## 基础命令

### 1. 镜像操作

```bash
# 搜索镜像
docker search postgres

# 拉取镜像
docker pull postgres:16
docker pull postgres:16-alpine
docker pull node:20-alpine

# 查看本地镜像
docker images
docker image ls

# 查看镜像详细信息
docker inspect postgres:16

# 删除镜像
docker rmi postgres:16
docker image rm postgres:16

# 删除所有未使用的镜像
docker image prune -a

# 构建镜像
docker build -t myapp:1.0 .
docker build -t myapp:latest -f Dockerfile .
```

### 2. 容器操作

```bash
# 运行容器
docker run postgres:16

# 后台运行容器
docker run -d postgres:16

# 运行并命名容器
docker run -d --name my-postgres postgres:16

# 运行并暴露端口
docker run -d -p 5432:5432 postgres:16

# 运行并设置环境变量
docker run -d -e POSTGRES_PASSWORD=secret postgres:16

# 运行并挂载卷
docker run -d -v pg_data:/var/lib/postgresql/data postgres:16

# 完整示例
docker run -d \
  --name my-postgres \
  -e POSTGRES_PASSWORD=secret \
  -e POSTGRES_DB=mydb \
  -p 5432:5432 \
  -v pg_data:/var/lib/postgresql/data \
  postgres:16

# 查看运行中的容器
docker ps

# 查看所有容器（包括停止的）
docker ps -a

# 查看容器详细信息
docker inspect my-postgres

# 查看容器日志
docker logs my-postgres
docker logs -f my-postgres  # 实时跟踪
docker logs --tail 50 my-postgres  # 最后 50 行

# 进入容器
docker exec -it my-postgres bash
docker exec -it my-postgres psql -U postgres

# 停止容器
docker stop my-postgres

# 启动已停止的容器
docker start my-postgres

# 重启容器
docker restart my-postgres

# 删除容器
docker rm my-postgres

# 删除所有已停止的容器
docker container prune
```

### 3. 网络操作

```bash
# 查看网络
docker network ls

# 创建网络
docker network create my-network

# 连接容器到网络
docker network connect my-network my-postgres

# 断开网络连接
docker network disconnect my-network my-postgres

# 查看网络详情
docker network inspect my-network

# 删除网络
docker network rm my-network
```

### 4. 卷操作

```bash
# 查看卷
docker volume ls

# 创建卷
docker volume create pg_data

# 查看卷详情
docker volume inspect pg_data

# 删除卷
docker volume rm pg_data

# 删除所有未使用的卷
docker volume prune
```

---

## Dockerfile 编写

### 1. Dockerfile 基础语法

```dockerfile
# 基础镜像
FROM node:20-alpine

# 工作目录
WORKDIR /app

# 复制依赖文件
COPY package.json pnpm-lock.yaml ./

# 安装依赖
RUN npm install -g pnpm && pnpm install --frozen-lockfile

# 复制源代码
COPY . .

# 暴露端口
EXPOSE 3000

# 环境变量
ENV NODE_ENV=production

# 启动命令
CMD ["node", "dist/server.js"]
```

### 2. 多阶段构建（推荐）

```dockerfile
# ============ 构建阶段 ============
FROM node:20-alpine AS builder

WORKDIR /app

# 安装 pnpm
RUN npm install -g pnpm

# 复制依赖文件
COPY package.json pnpm-lock.yaml ./

# 安装依赖
RUN pnpm install --frozen-lockfile

# 复制源代码
COPY . .

# 生成 Prisma Client
RUN npx prisma generate

# 构建应用
RUN pnpm build

# ============ 生产阶段 ============
FROM node:20-alpine AS runner

WORKDIR /app

# 安装 pnpm
RUN npm install -g pnpm

# 创建非 root 用户
RUN addgroup --system --gid 1001 nodejs && \
    adduser --system --uid 1001 nodejs

# 复制必要文件
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package.json ./package.json
COPY --from=builder /app/prisma ./prisma

# 设置权限
RUN chown -R nodejs:nodejs /app

USER nodejs

EXPOSE 3000

CMD ["node", "dist/server.js"]
```

### 3. Python 应用 Dockerfile

```dockerfile
FROM python:3.12-slim

WORKDIR /app

# 安装系统依赖
RUN apt-get update && apt-get install -y \
    gcc \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# 复制依赖文件
COPY requirements.txt .

# 安装 Python 依赖
RUN pip install --no-cache-dir -r requirements.txt

# 复制源代码
COPY . .

# 创建非 root 用户
RUN useradd -m -u 1001 appuser && chown -R appuser:appuser /app
USER appuser

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
```

### 4. Dockerfile 最佳实践

```dockerfile
# 1. 使用具体版本标签，不使用 latest
FROM node:20-alpine
# 不推荐: FROM node:latest

# 2. 使用 alpine 版本减小镜像体积
FROM node:20-alpine  # ~120MB
# 不推荐: FROM node:20  # ~900MB

# 3. 合并 RUN 命令
RUN apk add --no-cache git curl && \
    npm install -g pnpm && \
    pnpm config set store-dir /app/.pnpm-store

# 4. 利用缓存层（先复制依赖文件）
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile
COPY . .

# 5. 使用 .dockerignore
# 创建 .dockerignore 文件排除不需要的文件

# 6. 非 root 用户运行
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001
USER nodejs

# 7. 健康检查
HEALTHCHECK --interval=30s --timeout=3s \
  CMD curl -f http://localhost:3000/health || exit 1

# 8. 元数据标签
LABEL maintainer="your-email@example.com"
LABEL version="1.0"
LABEL description="Backend API"
```

---

## Docker Compose

### 1. 基础 docker-compose.yml

```yaml
version: '3.8'

services:
  postgres:
    image: postgres:16-alpine
    container_name: backend-postgres
    environment:
      POSTGRES_USER: learnuser
      POSTGRES_PASSWORD: mysecretpassword
      POSTGRES_DB: learndb
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U learnuser"]
      interval: 10s
      timeout: 5s
      retries: 5

  backend:
    build: .
    container_name: backend-api
    environment:
      NODE_ENV: development
      PORT: 3000
      DATABASE_URL: postgresql://learnuser:mysecretpassword@postgres:5432/learndb
    ports:
      - "3000:3000"
    depends_on:
      postgres:
        condition: service_healthy
    volumes:
      - .:/app
      - /app/node_modules
    command: pnpm dev

volumes:
  postgres_data:
```

### 2. 生产环境 docker-compose.yml

```yaml
version: '3.8'

services:
  postgres:
    image: postgres:16-alpine
    container_name: backend-postgres
    environment:
      POSTGRES_USER: ${DB_USER}
      POSTGRES_PASSWORD: ${DB_PASSWORD}
      POSTGRES_DB: ${DB_NAME}
    ports:
      - "${DB_PORT}:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./backups:/backups
    restart: always
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USER}"]
      interval: 10s
      timeout: 5s
      retries: 5
    networks:
      - backend-network

  backend:
    build:
      context: .
      dockerfile: Dockerfile
    container_name: backend-api
    environment:
      NODE_ENV: production
      PORT: ${PORT}
      DATABASE_URL: postgresql://${DB_USER}:${DB_PASSWORD}@postgres:5432/${DB_NAME}
      JWT_SECRET: ${JWT_SECRET}
      CORS_ORIGIN: ${CORS_ORIGIN}
    ports:
      - "${PORT}:3000"
    depends_on:
      postgres:
        condition: service_healthy
    volumes:
      - ./logs:/app/logs
    restart: unless-stopped
    healthcheck:
      test: ["CMD", "wget", "--quiet", "--tries=1", "--spider", "http://localhost:3000/health"]
      interval: 30s
      timeout: 10s
      retries: 3
    networks:
      - backend-network

  redis:
    image: redis:7-alpine
    container_name: backend-redis
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data
    command: redis-server --appendonly yes
    restart: always
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 10s
      timeout: 3s
      retries: 3
    networks:
      - backend-network

  nginx:
    image: nginx:alpine
    container_name: backend-nginx
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf:ro
      - ./ssl:/etc/nginx/ssl:ro
    depends_on:
      - backend
    restart: always
    networks:
      - backend-network

volumes:
  postgres_data:
  redis_data:

networks:
  backend-network:
    driver: bridge
```

### 3. 开发环境 docker-compose.yml

```yaml
version: '3.8'

services:
  postgres:
    image: postgres:16-alpine
    environment:
      POSTGRES_USER: learnuser
      POSTGRES_PASSWORD: mysecretpassword
      POSTGRES_DB: learndb
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./init.sql:/docker-entrypoint-initdb.d/init.sql
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U learnuser"]
      interval: 5s
      timeout: 5s
      retries: 5

  backend:
    build:
      context: .
      dockerfile: Dockerfile.dev
    environment:
      NODE_ENV: development
      PORT: 3000
      DATABASE_URL: postgresql://learnuser:mysecretpassword@postgres:5432/learndb
    ports:
      - "3000:3000"
      - "9229:9229"  # Debug port
    volumes:
      - .:/app
      - /app/node_modules
    depends_on:
      postgres:
        condition: service_healthy
    command: pnpm dev

  adminer:
    image: adminer:latest
    ports:
      - "8080:8080"
    depends_on:
      - postgres

volumes:
  postgres_data:
```

### 4. Docker Compose 命令

```bash
# 启动所有服务
docker-compose up -d

# 查看服务状态
docker-compose ps

# 查看服务日志
docker-compose logs
docker-compose logs -f backend
docker-compose logs -f --tail=100

# 停止所有服务
docker-compose stop

# 停止并删除容器
docker-compose down

# 停止并删除容器、卷
docker-compose down -v

# 重启服务
docker-compose restart
docker-compose restart backend

# 构建镜像
docker-compose build
docker-compose build --no-cache backend

# 拉取最新镜像
docker-compose pull

# 执行命令
docker-compose exec backend sh
docker-compose exec postgres psql -U learnuser -d learndb

# 查看资源使用
docker-compose top

# 扩展服务
docker-compose up -d --scale backend=3

# 使用不同的配置文件
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up -d
```

---

## 数据库容器化

### 1. PostgreSQL 单独部署

```yaml
# docker-compose.db.yml
version: '3.8'

services:
  postgres:
    image: postgres:16-alpine
    container_name: learn-postgres
    environment:
      POSTGRES_USER: learnuser
      POSTGRES_PASSWORD: mysecretpassword
      POSTGRES_DB: learndb
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./backups:/backups
    restart: unless-stopped
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U learnuser"]
      interval: 10s
      timeout: 5s
      retries: 5

  pgadmin:
    image: dpage/pgadmin4:latest
    container_name: learn-pgadmin
    environment:
      PGADMIN_DEFAULT_EMAIL: admin@example.com
      PGADMIN_DEFAULT_PASSWORD: admin
    ports:
      - "5050:80"
    depends_on:
      - postgres
    restart: unless-stopped

volumes:
  postgres_data:
```

```bash
# 启动数据库
docker-compose -f docker-compose.db.yml up -d

# 连接数据库
docker exec -it learn-postgres psql -U learnuser -d learndb

# 或使用 psql 客户端（本地安装）
brew install postgresql
psql -h localhost -p 5432 -U learnuser -d learndb

# 访问 pgAdmin
# 浏览器打开: http://localhost:5050
# 用户名: admin@example.com
# 密码: admin
```

### 2. 数据库备份和恢复

```bash
# 备份
docker exec learn-postgres pg_dump -U learnuser learndb > backup_$(date +%Y%m%d).sql

# 恢复
docker exec -i learn-postgres psql -U learnuser learndb < backup_20240101.sql

# 备份到容器内
docker exec learn-postgres pg_dump -U learnuser learndb > /backups/backup.sql

# 从容器内复制备份文件到宿主机
docker cp learn-postgres:/backups/backup.sql ./backup.sql

# 复制备份文件到容器内
docker cp ./backup.sql learn-postgres:/backups/backup.sql
```

### 3. 初始化数据库脚本

```bash
# 创建初始化脚本
cat > init.sql << 'EOF'
-- 创建扩展
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 创建用户表
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 插入测试数据
INSERT INTO users (username, email, password_hash)
VALUES
    ('testuser', 'test@example.com', 'hash123'),
    ('admin', 'admin@example.com', 'hash456')
ON CONFLICT (email) DO NOTHING;
EOF

# 在 docker-compose.yml 中挂载
volumes:
  - ./init.sql:/docker-entrypoint-initdb.d/init.sql
```

---

## 应用容器化

### 1. 开发环境 Dockerfile

```dockerfile
# Dockerfile.dev
FROM node:20-alpine

WORKDIR /app

# 安装 pnpm
RUN npm install -g pnpm

# 复制依赖文件
COPY package.json pnpm-lock.yaml ./

# 安装依赖
RUN pnpm install

# 复制源代码
COPY . .

# 生成 Prisma Client
RUN npx prisma generate

# 暴露端口
EXPOSE 3000 9229

# 开发模式启动
CMD ["pnpm", "dev"]
```

### 2. 生产环境 Dockerfile

```dockerfile
# Dockerfile
# ============ 构建阶段 ============
FROM node:20-alpine AS builder

WORKDIR /app

# 安装 pnpm
RUN npm install -g pnpm

# 复制依赖文件
COPY package.json pnpm-lock.yaml ./

# 安装依赖
RUN pnpm install --frozen-lockfile

# 复制源代码
COPY . .

# 生成 Prisma Client
RUN npx prisma generate

# 构建应用
RUN pnpm build

# ============ 生产阶段 ============
FROM node:20-alpine AS runner

WORKDIR /app

# 安装 pnpm 和 Prisma CLI
RUN npm install -g pnpm && \
    npx prisma fetch-engine

# 创建非 root 用户
RUN addgroup --system --gid 1001 nodejs && \
    adduser --system --uid 1001 nodejs

# 复制必要文件
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package.json ./package.json
COPY --from=builder /app/prisma ./prisma

# 设置权限
RUN chown -R nodejs:nodejs /app

USER nodejs

EXPOSE 3000

# 健康检查
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget --quiet --tries=1 --spider http://localhost:3000/health || exit 1

CMD ["node", "dist/server.js"]
```

### 3. .dockerignore 文件

```dockerignore
# 依赖
node_modules
npm-debug.log
pnpm-lock.yaml

# 构建输出
dist
build

# 环境文件
.env
.env.local
.env.*.local

# 测试
coverage
.nyc_output

# Git
.git
.gitignore

# IDE
.vscode
.idea
*.swp
*.swo

# 日志
logs
*.log

# 操作系统
.DS_Store
Thumbs.db

# Docker
Dockerfile
docker-compose.yml
.dockerignore

# 文档
README.md
docs
```

---

## 生产部署

### 1. 生产环境配置

```yaml
# docker-compose.prod.yml
version: '3.8'

services:
  postgres:
    image: postgres:16-alpine
    environment:
      POSTGRES_USER: ${DB_USER}
      POSTGRES_PASSWORD: ${DB_PASSWORD}
      POSTGRES_DB: ${DB_NAME}
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./backups:/backups
    restart: always
    networks:
      - backend-network
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USER}"]
      interval: 10s
      timeout: 5s
      retries: 5

  backend:
    image: your-registry/backend:latest
    environment:
      NODE_ENV: production
      PORT: ${PORT}
      DATABASE_URL: postgresql://${DB_USER}:${DB_PASSWORD}@postgres:5432/${DB_NAME}
      JWT_SECRET: ${JWT_SECRET}
      CORS_ORIGIN: ${CORS_ORIGIN}
    ports:
      - "${PORT}:3000"
    depends_on:
      postgres:
        condition: service_healthy
    volumes:
      - ./logs:/app/logs
    restart: unless-stopped
    networks:
      - backend-network
    healthcheck:
      test: ["CMD", "wget", "--quiet", "--tries=1", "--spider", "http://localhost:3000/health"]
      interval: 30s
      timeout: 10s
      retries: 3
    deploy:
      resources:
        limits:
          cpus: '1'
          memory: 512M
        reservations:
          cpus: '0.5'
          memory: 256M

  nginx:
    image: nginx:alpine
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx/nginx.conf:/etc/nginx/nginx.conf:ro
      - ./nginx/ssl:/etc/nginx/ssl:ro
    depends_on:
      - backend
    restart: always
    networks:
      - backend-network

volumes:
  postgres_data:

networks:
  backend-network:
    driver: bridge
```

### 2. Nginx 反向代理

```nginx
# nginx/nginx.conf
events {
    worker_connections 1024;
}

http {
    upstream backend {
        server backend:3000;
    }

    # 限流配置
    limit_req_zone $binary_remote_addr zone=api_limit:10m rate=10r/s;

    server {
        listen 80;
        server_name your-domain.com;

        # 重定向到 HTTPS
        return 301 https://$server_name$request_uri;
    }

    server {
        listen 443 ssl http2;
        server_name your-domain.com;

        # SSL 配置
        ssl_certificate /etc/nginx/ssl/cert.pem;
        ssl_certificate_key /etc/nginx/ssl/key.pem;
        ssl_protocols TLSv1.2 TLSv1.3;
        ssl_ciphers HIGH:!aNULL:!MD5;

        # 日志
        access_log /var/log/nginx/access.log;
        error_log /var/log/nginx/error.log;

        # API 路由
        location /api {
            limit_req zone=api_limit burst=20 nodelay;

            proxy_pass http://backend;
            proxy_http_version 1.1;
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection 'upgrade';
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
            proxy_cache_bypass $http_upgrade;
        }

        # 健康检查
        location /health {
            proxy_pass http://backend/health;
            access_log off;
        }
    }
}
```

### 3. 部署脚本

```bash
#!/bin/bash
# deploy.sh

set -e

echo "🚀 Starting deployment..."

# 1. 拉取最新代码
echo "📥 Pulling latest code..."
git pull origin main

# 2. 构建镜像
echo "🔨 Building Docker images..."
docker-compose -f docker-compose.prod.yml build --no-cache

# 3. 停止旧容器
echo "🛑 Stopping old containers..."
docker-compose -f docker-compose.prod.yml down

# 4. 启动新容器
echo "▶️  Starting new containers..."
docker-compose -f docker-compose.prod.yml up -d

# 5. 运行数据库迁移
echo "🗄️  Running database migrations..."
docker-compose -f docker-compose.prod.yml exec backend npx prisma migrate deploy

# 6. 清理未使用的镜像
echo "🧹 Cleaning up..."
docker image prune -f

# 7. 显示运行状态
echo "✅ Deployment completed!"
docker-compose -f docker-compose.prod.yml ps
```

---

## 最佳实践

### 1. 安全实践

```yaml
# 1. 使用 secrets 管理敏感信息
version: '3.8'

services:
  backend:
    image: backend:latest
    secrets:
      - db_password
      - jwt_secret
    environment:
      DB_PASSWORD_FILE: /run/secrets/db_password
      JWT_SECRET_FILE: /run/secrets/jwt_secret

secrets:
  db_password:
    file: ./secrets/db_password.txt
  jwt_secret:
    file: ./secrets/jwt_secret.txt

# 2. 限制容器权限
services:
  backend:
    security_opt:
      - no-new-privileges:true
    read_only: true
    tmpfs:
      - /tmp
    cap_drop:
      - ALL
    cap_add:
      - NET_BIND_SERVICE

# 3. 使用非 root 用户
# 在 Dockerfile 中
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001
USER nodejs

# 4. 扫描镜像漏洞
docker scan backend:latest
```

### 2. 性能优化

```yaml
# 1. 资源限制
services:
  backend:
    deploy:
      resources:
        limits:
          cpus: '1'
          memory: 512M
        reservations:
          cpus: '0.5'
          memory: 256M

# 2. 健康检查
services:
  backend:
    healthcheck:
      test: ["CMD", "wget", "--quiet", "--tries=1", "--spider", "http://localhost:3000/health"]
      interval: 30s
      timeout: 10s
      retries: 3
      start_period: 40s

# 3. 日志轮转
services:
  backend:
    logging:
      driver: "json-file"
      options:
        max-size: "10m"
        max-file: "3"

# 4. 使用 .dockerignore 减小构建上下文
```

### 3. 监控和日志

```yaml
# 1. 添加监控服务
services:
  prometheus:
    image: prom/prometheus:latest
    ports:
      - "9090:9090"
    volumes:
      - ./prometheus.yml:/etc/prometheus/prometheus.yml
    networks:
      - monitoring

  grafana:
    image: grafana/grafana:latest
    ports:
      - "3001:3000"
    environment:
      GF_SECURITY_ADMIN_PASSWORD: admin
    volumes:
      - grafana_data:/var/lib/grafana
    networks:
      - monitoring

volumes:
  grafana_data:

networks:
  monitoring:
```

### 4. 开发工作流

```bash
# 1. 开发环境
docker-compose -f docker-compose.dev.yml up -d

# 2. 运行测试
docker-compose -f docker-compose.test.yml up --abort-on-container-exit

# 3. 构建
docker-compose build

# 4. 本地测试生产配置
docker-compose -f docker-compose.prod.yml up -d

# 5. 推送到镜像仓库
docker tag backend:latest your-registry/backend:latest
docker push your-registry/backend:latest

# 6. 部署到生产
./deploy.sh
```

---

## 快速参考

### 常用命令速查表

```bash
# 镜像操作
docker pull <image>              # 拉取镜像
docker images                    # 列出镜像
docker rmi <image>               # 删除镜像
docker build -t <name> .         # 构建镜像

# 容器操作
docker run <image>               # 运行容器
docker ps                        # 列出运行中的容器
docker ps -a                     # 列出所有容器
docker stop <container>          # 停止容器
docker start <container>         # 启动容器
docker rm <container>            # 删除容器
docker logs <container>          # 查看日志
docker exec -it <container> sh   # 进入容器

# Docker Compose
docker-compose up -d             # 启动服务
docker-compose down              # 停止服务
docker-compose ps                # 查看状态
docker-compose logs              # 查看日志
docker-compose exec <service> sh # 进入服务容器
docker-compose build            # 构建镜像
```

---

## 学习路径

### 第 1 周：Docker 基础
- [ ] 安装 Docker Desktop
- [ ] 理解镜像和容器概念
- [ ] 掌握基础命令

### 第 2 周：Dockerfile
- [ ] 编写简单的 Dockerfile
- [ ] 多阶段构建
- [ ] 镜像优化

### 第 3 周：Docker Compose
- [ ] 编写 docker-compose.yml
- [ ] 多容器编排
- [ ] 网络和卷管理

### 第 4 周：生产部署
- [ ] 生产环境配置
- [ ] 反向代理
- [ ] 监控和日志

---

## 推荐资源

### 官方文档
- Docker 官方文档：https://docs.docker.com/
- Docker Compose：https://docs.docker.com/compose/
- Docker Hub：https://hub.docker.com/

### 学习资源
- [Docker Tutorial](https://docs.docker.com/get-started/)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Dockerfile Reference](https://docs.docker.com/engine/reference/builder/)

---

**恭喜！你已经掌握了后端开发的核心技能。**

现在可以开始你的后端开发之旅了！如果遇到问题，随时回来查阅这些文档。
