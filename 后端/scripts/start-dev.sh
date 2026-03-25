#!/bin/bash

# 后端开发环境一键启动脚本

set -e

echo "🚀 后端开发环境启动脚本"
echo "================================"

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo -e "${RED}❌ Docker 未运行，请先启动 Docker Desktop${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Docker 运行正常${NC}"

# 检查 docker-compose 文件是否存在
if [ ! -f "examples/docker-compose.yml" ]; then
    echo -e "${RED}❌ 找不到 docker-compose.yml 文件${NC}"
    exit 1
fi

# 检查 .env 文件是否存在
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}⚠️  .env 文件不存在，正在创建...${NC}"
    cp examples/.env.example .env
    echo -e "${GREEN}✅ .env 文件已创建${NC}"
fi

# 停止已存在的容器
echo -e "${YELLOW}🛑 停止现有容器...${NC}"
docker-compose -f examples/docker-compose.yml down

# 启动服务
echo -e "${YELLOW}🐳 启动 Docker 容器...${NC}"
docker-compose -f examples/docker-compose.yml up -d

# 等待数据库就绪
echo -e "${YELLOW}⏳ 等待数据库启动...${NC}"
sleep 5

# 检查服务状态
echo -e "${YELLOW}📊 检查服务状态...${NC}"
docker-compose -f examples/docker-compose.yml ps

echo ""
echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}🎉 开发环境启动完成！${NC}"
echo -e "${GREEN}================================${NC}"
echo ""
echo "📝 服务信息："
echo "  - PostgreSQL: localhost:5432"
echo "  - API: http://localhost:3000"
echo "  - Adminer: http://localhost:8080"
echo ""
echo "🔑 数据库连接信息："
echo "  - 服务器: postgres"
echo "  - 用户名: learnuser"
echo "  - 密码: mysecretpassword"
echo "  - 数据库: learndb"
echo ""
echo "📖 常用命令："
echo "  - 查看日志: docker-compose -f examples/docker-compose.yml logs -f"
echo "  - 停止服务: docker-compose -f examples/docker-compose.yml down"
echo "  - 进入数据库: docker exec -it backend-postgres psql -U learnuser -d learndb"
echo ""
echo -e "${YELLOW}💡 提示: 首次运行可能需要等待数据库初始化完成${NC}"
