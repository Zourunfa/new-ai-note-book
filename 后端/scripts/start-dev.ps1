# 后端开发环境一键启动脚本 (Windows PowerShell)

Write-Host "🚀 后端开发环境启动脚本" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green

# 检查 Docker 是否运行
try {
    docker info | Out-Null
    Write-Host "✅ Docker 运行正常" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker 未运行，请先启动 Docker Desktop" -ForegroundColor Red
    exit 1
}

# 检查 docker-compose 文件是否存在
if (!(Test-Path "examples\docker-compose.yml")) {
    Write-Host "❌ 找不到 docker-compose.yml 文件" -ForegroundColor Red
    exit 1
}

# 检查 .env 文件是否存在
if (!(Test-Path ".env")) {
    Write-Host "⚠️  .env 文件不存在，正在创建..." -ForegroundColor Yellow
    Copy-Item "examples\.env.example" ".env"
    Write-Host "✅ .env 文件已创建" -ForegroundColor Green
}

# 停止已存在的容器
Write-Host "🛑 停止现有容器..." -ForegroundColor Yellow
docker-compose -f examples/docker-compose.yml down

# 启动服务
Write-Host "🐳 启动 Docker 容器..." -ForegroundColor Yellow
docker-compose -f examples/docker-compose.yml up -d

# 等待数据库就绪
Write-Host "⏳ 等待数据库启动..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# 检查服务状态
Write-Host "📊 检查服务状态..." -ForegroundColor Yellow
docker-compose -f examples/docker-compose.yml ps

Write-Host ""
Write-Host "================================" -ForegroundColor Green
Write-Host "🎉 开发环境启动完成！" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green
Write-Host ""
Write-Host "📝 服务信息："
Write-Host "  - PostgreSQL: localhost:5432"
Write-Host "  - API: http://localhost:3000"
Write-Host "  - Adminer: http://localhost:8080"
Write-Host ""
Write-Host "🔑 数据库连接信息："
Write-Host "  - 服务器: postgres"
Write-Host "  - 用户名: learnuser"
Write-Host "  - 密码: mysecretpassword"
Write-Host "  - 数据库: learndb"
Write-Host ""
Write-Host "📖 常用命令："
Write-Host "  - 查看日志: docker-compose -f examples/docker-compose.yml logs -f"
Write-Host "  - 停止服务: docker-compose -f examples/docker-compose.yml down"
Write-Host "  - 进入数据库: docker exec -it backend-postgres psql -U learnuser -d learndb"
Write-Host ""
Write-Host "💡 提示: 首次运行可能需要等待数据库初始化完成" -ForegroundColor Yellow
