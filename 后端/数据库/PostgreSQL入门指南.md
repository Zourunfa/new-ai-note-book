# PostgreSQL 入门学习指南

## 目录
1. [PostgreSQL 简介](#1-postgresql-简介)
2. [安装与配置](#2-安装与配置)
3. [基本概念](#3-基本概念)
4. [常用命令](#4-常用命令)
5. [数据类型](#5-数据类型)
6. [数据库和表操作](#6-数据库和表操作)
7. [数据查询](#7-数据查询)
8. [数据修改](#8-数据修改)
9. [索引和约束](#9-索引和约束)
10. [视图和函数](#10-视图和函数)
11. [实战案例](#11-实战案例)

---

## 1. PostgreSQL 简介

### 1.1 什么是 PostgreSQL？
PostgreSQL 是一个强大的、开源的对象关系数据库管理系统（ORDBMS），拥有超过30年的活跃开发历史。

### 1.2 主要特点
- **开源免费**：完全免费，源代码开放
- **ACID 兼容**：确保数据事务的可靠性
- **丰富的数据类型**：支持JSON、XML、数组等
- **高度可扩展**：支持自定义函数和扩展
- **跨平台**：支持Windows、Linux、macOS等
- **高性能**：优化查询，支持复杂操作

### 1.3 应用场景
- 企业级应用
- 地理信息系统（GIS）
- 金融系统
- Web应用程序
- 数据仓库

---

## 2. 安装与配置

### 2.1 Windows 安装
```bash
# 下载安装包
https://www.postgresql.org/download/windows/

# 运行安装程序，按提示完成安装
```

### 2.2 macOS 安装
```bash
# 使用 Homebrew 安装
brew install postgresql@14

# 启动服务
brew services start postgresql@14

# 或使用手动启动
pg_ctl -D /usr/local/var/postgres start
```

### 2.3 Linux (Ubuntu/Debian) 安装
```bash
# 更新包列表
sudo apt update

# 安装 PostgreSQL
sudo apt install postgresql postgresql-contrib

# 启动服务
sudo systemctl start postgresql

# 设置开机自启
sudo systemctl enable postgresql
```

### 2.4 验证安装
```bash
# 查看版本
psql --version

# 连接到数据库
psql -U postgres
```

---

## 3. 基本概念

### 3.1 数据库架构
```
PostgreSQL 服务器
    ↓
数据库 (Database)
    ↓
模式 (Schema) → 表 (Table) → 索引 (Index)
```

### 3.2 核心概念
- **数据库**：数据的容器
- **表**：存储数据的结构
- **行**：单条记录
- **列**：数据字段
- **主键**：唯一标识记录
- **外键**：建立表间关系

---

## 4. 常用命令

### 4.1 连接数据库
```bash
# 连接到默认数据库
psql -U postgres

# 连接到指定数据库
psql -U postgres -d mydb

# 连接到远程数据库
psql -h hostname -p 5432 -U username -d database

# 使用密码连接
psql -U postgres -W
```

### 4.2 数据库管理命令
```sql
-- 查看所有数据库
\l

-- 连接到数据库
\c database_name

-- 查看当前数据库
SELECT current_database();

-- 创建数据库
CREATE DATABASE mydb;

-- 删除数据库
DROP DATABASE mydb;
```

### 4.3 表操作命令
```sql
-- 查看所有表
\dt

-- 查看表结构
\d table_name

-- 描述表
\d+ table_name
```

### 4.4 其他实用命令
```sql
-- 退出 psql
\q

-- 清屏
\! clear

-- 执行外部 SQL 文件
\i /path/to/file.sql

-- 显示命令历史
\s

-- 显示帮助
\?
```

---

## 5. 数据类型

### 5.1 数值类型
```sql
-- 整数类型
SMALLINT      -- 2字节，-32768 到 +32767
INTEGER       -- 4字节，-2147483648 到 +2147483647
BIGINT        -- 8字节，大整数

-- 小数类型
DECIMAL(p,s)  -- 精确数值
NUMERIC(p,s)  -- 精确数值
REAL          -- 浮点数，6位精度
DOUBLE PRECISION -- 浮点数，15位精度

-- 示例
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    price DECIMAL(10,2),
    quantity INTEGER
);
```

### 5.2 字符串类型
```sql
CHAR(n)       -- 固定长度字符串，不足补空格
VARCHAR(n)    -- 可变长度字符串，最大长度n
TEXT          -- 可变长度字符串，无长度限制

-- 示例
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100),
    bio TEXT
);
```

### 5.3 日期时间类型
```sql
DATE          -- 日期（年月日）
TIME          -- 时间（时分秒）
TIMESTAMP     -- 日期和时间
TIMESTAMPTZ   -- 带时区的日期时间
INTERVAL      -- 时间间隔

-- 示例
CREATE TABLE events (
    id SERIAL PRIMARY KEY,
    event_date DATE,
    event_time TIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### 5.4 布尔类型
```sql
BOOLEAN       -- true/false

-- 示例
CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    is_published BOOLEAN DEFAULT false
);
```

### 5.5 JSON 类型（PostgreSQL 特色）
```sql
JSON          -- JSON 数据
JSONB         -- 二进制 JSON，查询更快

-- 示例
CREATE TABLE settings (
    id SERIAL PRIMARY KEY,
    config JSONB
);

-- 插入 JSON 数据
INSERT INTO settings (config) VALUES
('{"theme": "dark", "language": "zh-CN"}');

-- 查询 JSON 数据
SELECT config->>'theme' FROM settings;
```

### 5.6 数组类型
```sql
-- 示例
CREATE TABLE articles (
    id SERIAL PRIMARY KEY,
    tags TEXT[]
);

-- 插入数组数据
INSERT INTO articles (tags) VALUES
(ARRAY['PostgreSQL', '数据库', '教程']);
```

---

## 6. 数据库和表操作

### 6.1 创建数据库
```sql
-- 创建数据库
CREATE DATABASE myapp;

-- 指定编码和所有者
CREATE DATABASE myapp
    WITH OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'zh_CN.UTF-8'
    LC_CTYPE = 'zh_CN.UTF-8';
```

### 6.2 创建表
```sql
-- 基本表创建
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    age INTEGER CHECK (age >= 18),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 带外键的表
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    order_date DATE DEFAULT CURRENT_DATE,
    total_amount DECIMAL(10,2)
);
```

### 6.3 修改表结构
```sql
-- 添加列
ALTER TABLE users ADD COLUMN phone VARCHAR(20);

-- 删除列
ALTER TABLE users DROP COLUMN phone;

-- 修改列类型
ALTER TABLE users ALTER COLUMN age TYPE SMALLINT;

-- 重命名列
ALTER TABLE users RENAME COLUMN username TO name;

-- 重命名表
ALTER TABLE users RENAME TO customers;
```

### 6.4 删除表
```sql
-- 删除表
DROP TABLE users;

-- 删除表（如果存在）
DROP TABLE IF EXISTS users;

-- 删除表及相关对象
DROP TABLE users CASCADE;
```

---

## 7. 数据查询

### 7.1 基本查询
```sql
-- 查询所有列
SELECT * FROM users;

-- 查询指定列
SELECT id, username, email FROM users;

-- 带条件查询
SELECT * FROM users WHERE age > 25;

-- 排序
SELECT * FROM users ORDER BY created_at DESC;

-- 限制结果数量
SELECT * FROM users LIMIT 10;

-- 跳过前N条记录
SELECT * FROM users LIMIT 10 OFFSET 5;
```

### 7.2 条件查询
```sql
-- 比较运算符
SELECT * FROM users WHERE age = 25;
SELECT * FROM users WHERE age != 25;
SELECT * FROM users WHERE age > 25;
SELECT * FROM users WHERE age >= 25;

-- 逻辑运算符
SELECT * FROM users WHERE age > 25 AND city = 'Beijing';
SELECT * FROM users WHERE age > 25 OR city = 'Shanghai';
SELECT * FROM users WHERE NOT is_admin;

-- 范围查询
SELECT * FROM users WHERE age BETWEEN 18 AND 30;
SELECT * FROM users WHERE city IN ('Beijing', 'Shanghai', 'Guangzhou');

-- 模糊查询
SELECT * FROM users WHERE username LIKE '张%';
SELECT * FROM users WHERE email LIKE '%@gmail.com';
```

### 7.3 聚合查询
```sql
-- 统计
SELECT COUNT(*) FROM users;
SELECT COUNT(DISTINCT city) FROM users;

-- 求和
SELECT SUM(amount) FROM orders;

-- 平均值
SELECT AVG(age) FROM users;

-- 最大最小值
SELECT MAX(price) FROM products;
SELECT MIN(price) FROM products;

-- 分组统计
SELECT city, COUNT(*) FROM users GROUP BY city;
SELECT city, AVG(age) FROM users GROUP BY city HAVING AVG(age) > 25;
```

### 7.4 连接查询
```sql
-- 内连接
SELECT u.username, o.order_date, o.total_amount
FROM users u
INNER JOIN orders o ON u.id = o.user_id;

-- 左连接
SELECT u.username, o.order_date
FROM users u
LEFT JOIN orders o ON u.id = o.user_id;

-- 右连接
SELECT u.username, o.order_date
FROM users u
RIGHT JOIN orders o ON u.id = o.user_id;

-- 多表连接
SELECT u.username, o.order_date, p.product_name
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;
```

### 7.5 子查询
```sql
-- 子查询
SELECT * FROM users
WHERE id IN (SELECT user_id FROM orders WHERE total_amount > 1000);

-- EXISTS 子查询
SELECT * FROM users u
WHERE EXISTS (
    SELECT 1 FROM orders o
    WHERE o.user_id = u.id
);
```

---

## 8. 数据修改

### 8.1 插入数据
```sql
-- 插入完整记录
INSERT INTO users (username, email, password, age)
VALUES ('zhangsan', 'zhangsan@example.com', 'hashed_password', 25);

-- 插入多条记录
INSERT INTO users (username, email, age) VALUES
    ('lisi', 'lisi@example.com', 30),
    ('wangwu', 'wangwu@example.com', 28);

-- 从查询结果插入
INSERT INTO premium_users (username, email)
SELECT username, email FROM users WHERE age > 30;
```

### 8.2 更新数据
```sql
-- 更新单个字段
UPDATE users SET age = 26 WHERE id = 1;

-- 更新多个字段
UPDATE users
SET age = 26, city = 'Shanghai'
WHERE id = 1;

-- 批量更新
UPDATE users
SET status = 'active'
WHERE last_login > CURRENT_DATE - INTERVAL '30 days';
```

### 8.3 删除数据
```sql
-- 删除指定记录
DELETE FROM users WHERE id = 1;

-- 批量删除
DELETE FROM users WHERE created_at < '2020-01-01';

-- 删除所有记录（保留表结构）
DELETE FROM users;
TRUNCATE TABLE users;
```

### 8.4 事务处理
```sql
-- 开始事务
BEGIN;

-- 执行操作
INSERT INTO users (username, email) VALUES ('test', 'test@example.com');
UPDATE accounts SET balance = balance - 100 WHERE user_id = 1;

-- 提交事务
COMMIT;

-- 或回滚事务
ROLLBACK;
```

---

## 9. 索引和约束

### 9.1 约束
```sql
-- 主键约束
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50)
);

-- 唯一约束
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(100) UNIQUE
);

-- 非空约束
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL
);

-- 检查约束
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    age INTEGER CHECK (age >= 18)
);

-- 外键约束
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE
);
```

### 9.2 索引
```sql
-- 创建普通索引
CREATE INDEX idx_users_email ON users(email);

-- 创建唯一索引
CREATE UNIQUE INDEX idx_users_username ON users(username);

-- 创建复合索引
CREATE INDEX idx_users_city_age ON users(city, age);

-- 创建部分索引
CREATE INDEX idx_active_users ON users(email) WHERE is_active = true;

-- 查看索引
\di table_name

-- 删除索引
DROP INDEX idx_users_email;
```

---

## 10. 视图和函数

### 10.1 视图
```sql
-- 创建视图
CREATE VIEW user_orders AS
SELECT u.id, u.username, COUNT(o.id) as order_count
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.username;

-- 使用视图
SELECT * FROM user_orders;

-- 删除视图
DROP VIEW user_orders;
```

### 10.2 函数
```sql
-- 创建简单函数
CREATE OR REPLACE FUNCTION get_user_count()
RETURNS INTEGER AS $$
BEGIN
    RETURN (SELECT COUNT(*) FROM users);
END;
$$ LANGUAGE plpgsql;

-- 调用函数
SELECT get_user_count();

-- 创建带参数的函数
CREATE OR REPLACE FUNCTION get_user_by_id(user_id INTEGER)
RETURNS TABLE (
    username VARCHAR,
    email VARCHAR
) AS $$
BEGIN
    RETURN QUERY
    SELECT username, email FROM users WHERE id = user_id;
END;
$$ LANGUAGE plpgsql;

-- 调用带参数的函数
SELECT * FROM get_user_by_id(1);
```

---

## 11. 实战案例

### 11.1 电商数据库设计
```sql
-- 创建产品表
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INTEGER DEFAULT 0 CHECK (stock >= 0),
    category VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建用户表
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建订单表
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id) ON DELETE CASCADE,
    order_date DATE DEFAULT CURRENT_DATE,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建订单明细表
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL
);

-- 创建索引
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_products_category ON products(category);
```

### 11.2 常用查询示例
```sql
-- 1. 查询最受欢迎的商品
SELECT p.name, SUM(oi.quantity) as total_sold
FROM products p
JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.name
ORDER BY total_sold DESC
LIMIT 10;

-- 2. 查询消费金额最高的客户
SELECT c.username, SUM(o.total_amount) as total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.username
ORDER BY total_spent DESC
LIMIT 10;

-- 3. 查询月度销售统计
SELECT
    DATE_TRUNC('month', order_date) as month,
    COUNT(*) as order_count,
    SUM(total_amount) as total_sales
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month DESC;

-- 4. 查询库存不足的商品
SELECT name, stock, category
FROM products
WHERE stock < 10
ORDER BY stock ASC;
```

### 11.3 数据维护
```sql
-- 自动更新时间戳的触发器
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

---

## 12. 性能优化建议

### 12.1 查询优化
- 使用 EXPLAIN ANALYZE 分析查询
- 为常用查询字段添加索引
- 避免 SELECT *，只查询需要的字段
- 使用 LIMIT 限制结果集大小

### 12.2 数据库维护
```sql
-- 分析表统计信息
ANALYZE users;

-- 清理表
VACUUM users;

-- 完全清理和分析
VACUUM FULL ANALYZE users;

-- 重建索引
REINDEX TABLE users;
```

### 12.3 配置优化
- 调整 shared_buffers（通常为系统内存的25%）
- 调整 effective_cache_size（通常为系统内存的50-75%）
- 调整 work_mem（用于复杂排序和哈希操作）
- 启用连接池（如 PgBouncer）

---

## 13. 学习资源

### 官方资源
- PostgreSQL 官方文档：https://www.postgresql.org/docs/
- PostgreSQL 中文 wiki：https://wiki.postgresql.org/wiki/

### 推荐书籍
- 《PostgreSQL 即将即用》
- 《PostgreSQL 实战》
- 《SQL 反模式》

### 在线工具
- dbfiddle.uk：在线 SQL 练习
- SQL Fiddle：SQL 查询测试

---

## 14. 常见问题

### Q1: 如何忘记 postgres 密码？
```bash
# 编辑 pg_hba.conf 文件，将认证方式改为 trust
# 重启 PostgreSQL 服务
# 连接并修改密码
ALTER USER postgres WITH PASSWORD 'new_password';
```

### Q2: 如何备份和恢复数据库？
```bash
# 备份
pg_dump -U postgres mydb > backup.sql

# 恢复
psql -U postgres mydb < backup.sql
```

### Q3: 如何查看数据库大小？
```sql
SELECT
    pg_database.datname,
    pg_size_pretty(pg_database_size(pg_database.datname)) AS size
FROM pg_database;
```

---

**祝你学习顺利！如有问题，请查阅官方文档或社区资源。**
