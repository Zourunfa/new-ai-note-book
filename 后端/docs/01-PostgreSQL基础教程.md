# PostgreSQL 基础教程

## 目录
- [环境搭建](#环境搭建)
- [基础 SQL](#基础-sql)
- [PostgreSQL 特性](#postgresql-特性)
- [进阶查询](#进阶查询)
- [性能优化](#性能优化)

---

## 环境搭建

### 1. 安装 Docker Desktop for Mac

```bash
# 下载并安装 Docker Desktop
# 访问：https://www.docker.com/products/docker-desktop/
# 选择 Mac with Apple silicon 版本
```

### 2. 启动 PostgreSQL 容器

```bash
# 方式一：基本启动
docker run --name learn-postgres \
  -e POSTGRES_PASSWORD=mysecretpassword \
  -e POSTGRES_USER=learnuser \
  -e POSTGRES_DB=learndb \
  -p 5432:5432 \
  -d postgres:16

# 方式二：带数据持久化
docker run --name learn-postgres \
  -e POSTGRES_PASSWORD=mysecretpassword \
  -e POSTGRES_USER=learnuser \
  -e POSTGRES_DB=learndb \
  -p 5432:5432 \
  -v pg_data:/var/lib/postgresql/data \
  -d postgres:16

# 方式三：使用 Docker Compose（推荐）
# 创建 docker-compose.yml 文件
```

### 3. 连接数据库

```bash
# 使用 psql 客户端（在容器内）
docker exec -it learn-postgres psql -U learnuser -d learndb

# 使用 psql 客户端（本地安装后）
brew install postgresql
psql -h localhost -p 5432 -U learnuser -d learndb

# 使用图形化工具（推荐）
# - TablePlus: https://tableplus.com/
# - DBeaver: https://dbeaver.io/
# - pgAdmin: https://www.pgadmin.org/
```

### 4. 常用 Docker 命令

```bash
# 查看容器状态
docker ps

# 查看容器日志
docker logs learn-postgres

# 停止容器
docker stop learn-postgres

# 启动容器
docker start learn-postgres

# 删除容器
docker rm learn-postgres

# 进入容器
docker exec -it learn-postgres bash
```

---

## 基础 SQL

### 1. 数据库操作

```sql
-- 查看所有数据库
\l

-- 连接到数据库
\c learndb

-- 查看当前数据库
SELECT current_database();

-- 查看数据库大小
SELECT
    pg_database.datname,
    pg_size_pretty(pg_database_size(pg_database.datname)) AS size
FROM pg_database;
```

### 2. 表操作

```sql
-- 创建表
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 查看所有表
\dt

-- 查看表结构
\d users

-- 修改表
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE users ALTER COLUMN bio SET DEFAULT '';

-- 删除表
DROP TABLE users;
```

### 3. 数据类型

```sql
-- 数值类型
CREATE TABLE example_types (
    id SERIAL PRIMARY KEY,
    small_int SMALLINT,           -- 2 字节
    integer INTEGER,               -- 4 字节
    big_int BIGINT,                -- 8 字节
    decimal_num DECIMAL(10, 2),    -- 精确数值
    floating FLOAT,                -- 浮点数
    money_val MONEY                -- 货币类型
);

-- 字符串类型
CREATE TABLE string_types (
    id SERIAL PRIMARY KEY,
    char_field CHAR(10),           -- 固定长度
    varchar_field VARCHAR(255),    -- 可变长度
    text_field TEXT                -- 无限制文本
);

-- 日期时间类型
CREATE TABLE datetime_types (
    id SERIAL PRIMARY KEY,
    date_field DATE,
    time_field TIME,
    timestamp_field TIMESTAMP,
    timestamptz_field TIMESTAMPTZ, -- 带时区
    interval_field INTERVAL        -- 时间间隔
);

-- 布尔类型
CREATE TABLE bool_types (
    id SERIAL PRIMARY KEY,
    is_active BOOLEAN,
    is_verified BOOLEAN DEFAULT FALSE
);

-- JSON 类型
CREATE TABLE json_types (
    id SERIAL PRIMARY KEY,
    json_data JSON,
    jsonb_data JSONB               -- 二进制 JSON，性能更好
);

-- 数组类型
CREATE TABLE array_types (
    id SERIAL PRIMARY KEY,
    tags TEXT[],
    scores INTEGER[]
);
```

### 4. 增删改查（CRUD）

```sql
-- 插入数据
INSERT INTO users (username, email, password_hash, full_name)
VALUES
    ('john_doe', 'john@example.com', 'hash123', 'John Doe'),
    ('jane_smith', 'jane@example.com', 'hash456', 'Jane Smith');

-- 批量插入
INSERT INTO users (username, email, password_hash)
VALUES
    ('user1', 'user1@example.com', 'hash1'),
    ('user2', 'user2@example.com', 'hash2'),
    ('user3', 'user3@example.com', 'hash3');

-- 查询数据
SELECT * FROM users;
SELECT id, username, email FROM users;
SELECT * FROM users WHERE id = 1;

-- 更新数据
UPDATE users
SET bio = 'Software Developer', updated_at = CURRENT_TIMESTAMP
WHERE id = 1;

-- 删除数据
DELETE FROM users WHERE id = 1;
DELETE FROM users WHERE created_at < '2024-01-01';
```

### 5. 查询条件

```sql
-- WHERE 子句
SELECT * FROM users WHERE username = 'john_doe';
SELECT * FROM users WHERE email LIKE '%@example.com';
SELECT * FROM users WHERE id IN (1, 2, 3);
SELECT * FROM users WHERE id BETWEEN 1 AND 10;
SELECT * FROM users WHERE created_at >= '2024-01-01';

-- 逻辑运算符
SELECT * FROM users WHERE username = 'john_doe' AND is_active = true;
SELECT * FROM users WHERE username = 'john_doe' OR username = 'jane_smith';
SELECT * FROM users WHERE NOT is_active;

-- 排序
SELECT * FROM users ORDER BY created_at DESC;
SELECT * FROM users ORDER BY username ASC, created_at DESC;

-- 限制和偏移
SELECT * FROM users LIMIT 10;
SELECT * FROM users LIMIT 10 OFFSET 20;
```

### 6. 聚合函数

```sql
-- 基本聚合
SELECT COUNT(*) FROM users;
SELECT COUNT(email) FROM users;
SELECT AVG(id) FROM users;
SELECT MAX(id) FROM users;
SELECT MIN(id) FROM users;

-- GROUP BY
SELECT
    DATE(created_at) as date,
    COUNT(*) as user_count
FROM users
GROUP BY DATE(created_at)
ORDER BY date DESC;

-- HAVING
SELECT
    DATE(created_at) as date,
    COUNT(*) as user_count
FROM users
GROUP BY DATE(created_at)
HAVING COUNT(*) > 5
ORDER BY date DESC;
```

### 7. 连接（JOIN）

```sql
-- 创建示例表
CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE comments (
    id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES posts(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- INNER JOIN（内连接）
SELECT
    u.username,
    p.title
FROM users u
INNER JOIN posts p ON u.id = p.user_id;

-- LEFT JOIN（左连接）
SELECT
    u.username,
    p.title
FROM users u
LEFT JOIN posts p ON u.id = p.user_id;

-- RIGHT JOIN（右连接）
SELECT
    u.username,
    p.title
FROM users u
RIGHT JOIN posts p ON u.id = p.user_id;

-- 多表连接
SELECT
    u.username,
    p.title,
    c.content as comment
FROM users u
JOIN posts p ON u.id = p.user_id
JOIN comments c ON p.id = c.post_id;
```

---

## PostgreSQL 特性

### 1. 约束

```sql
-- 主键约束
CREATE TABLE example (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

-- 外键约束
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    total_amount DECIMAL(10, 2)
);

-- 唯一约束
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE,
    name VARCHAR(100)
);

-- 检查约束
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    age INTEGER CHECK (age >= 18),
    salary DECIMAL(10, 2) CHECK (salary > 0)
);

-- 非空约束
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);
```

### 2. 索引

```sql
-- 创建索引
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_posts_created_at ON posts(created_at DESC);

-- 复合索引
CREATE INDEX idx_posts_user_created ON posts(user_id, created_at DESC);

-- 唯一索引
CREATE UNIQUE INDEX idx_users_username_unique ON users(username);

-- 部分索引
CREATE INDEX idx_active_users ON users(email) WHERE is_active = true;

-- 查看索引
\di

-- 删除索引
DROP INDEX idx_users_email;
```

### 3. 视图

```sql
-- 创建视图
CREATE VIEW user_posts_view AS
SELECT
    u.id as user_id,
    u.username,
    u.email,
    COUNT(p.id) as post_count
FROM users u
LEFT JOIN posts p ON u.id = p.user_id
GROUP BY u.id, u.username, u.email;

-- 查询视图
SELECT * FROM user_posts_view;

-- 删除视图
DROP VIEW user_posts_view;
```

### 4. 函数

```sql
-- 创建函数
CREATE OR REPLACE FUNCTION get_user_post_count(user_id INTEGER)
RETURNS INTEGER AS $$
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM posts
        WHERE posts.user_id = get_user_post_count.user_id
    );
END;
$$ LANGUAGE plpgsql;

-- 调用函数
SELECT get_user_post_count(1);

-- 删除函数
DROP FUNCTION get_user_post_count(INTEGER);
```

### 5. 触发器

```sql
-- 创建更新时间戳的函数
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 创建触发器
CREATE TRIGGER update_users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

### 6. 序列

```sql
-- 创建序列
CREATE SEQUENCE order_number_seq
    START WITH 1000
    INCREMENT BY 1;

-- 使用序列
INSERT INTO orders (id, user_id, total_amount)
VALUES (nextval('order_number_seq'), 1, 99.99);

-- 查看序列
SELECT * FROM order_number_seq;

-- 重置序列
SELECT setval('order_number_seq', 1000, true);
```

### 7. JSON/JSONB 操作

```sql
-- 创建 JSON 表
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    preferences JSONB DEFAULT '{}'::jsonb
);

-- 插入 JSON 数据
INSERT INTO user_profiles (user_id, preferences)
VALUES (1, '{"theme": "dark", "language": "en"}');

-- 查询 JSON 数据
SELECT preferences->>'theme' as theme FROM user_profiles;
SELECT preferences->'theme' as theme FROM user_profiles;

-- 更新 JSON 数据
UPDATE user_profiles
SET preferences = preferences || '{"notifications": true}'::jsonb
WHERE user_id = 1;

-- JSONB 查询
SELECT * FROM user_profiles
WHERE preferences @> '{"theme": "dark"}';

-- JSONB 数组操作
UPDATE user_profiles
SET preferences = jsonb_set(preferences, '{tags}', '["tech", "coding"]')
WHERE user_id = 1;
```

---

## 进阶查询

### 1. 窗口函数

```sql
-- ROW_NUMBER()
SELECT
    username,
    created_at,
    ROW_NUMBER() OVER (ORDER BY created_at DESC) as rank
FROM users;

-- RANK()
SELECT
    username,
    created_at,
    RANK() OVER (ORDER BY created_at DESC) as rank
FROM users;

-- 聚合窗口函数
SELECT
    username,
    created_at,
    COUNT(*) OVER () as total_users,
    COUNT(*) OVER (PARTITION BY DATE(created_at)) as daily_users
FROM users;
```

### 2. CTE（公用表表达式）

```sql
-- 基本 CTE
WITH user_stats AS (
    SELECT
        user_id,
        COUNT(*) as post_count
    FROM posts
    GROUP BY user_id
)
SELECT
    u.username,
    COALESCE(us.post_count, 0) as post_count
FROM users u
LEFT JOIN user_stats us ON u.id = us.user_id;

-- 递归 CTE
WITH RECURSIVE category_tree AS (
    -- 基础查询
    SELECT id, name, parent_id, 1 as level
    FROM categories
    WHERE parent_id IS NULL

    UNION ALL

    -- 递归查询
    SELECT c.id, c.name, c.parent_id, ct.level + 1
    FROM categories c
    JOIN category_tree ct ON c.parent_id = ct.id
)
SELECT * FROM category_tree;
```

### 3. 子查询

```sql
-- 标量子查询
SELECT
    username,
    (SELECT COUNT(*) FROM posts WHERE user_id = users.id) as post_count
FROM users;

-- EXISTS 子查询
SELECT *
FROM users u
WHERE EXISTS (
    SELECT 1 FROM posts p
    WHERE p.user_id = u.id
    AND p.created_at >= CURRENT_DATE - INTERVAL '7 days'
);

-- IN 子查询
SELECT *
FROM users
WHERE id IN (
    SELECT DISTINCT user_id
    FROM posts
    WHERE created_at >= CURRENT_DATE - INTERVAL '30 days'
);
```

### 4. 事务处理

```sql
-- 开始事务
BEGIN;

-- 执行操作
INSERT INTO users (username, email, password_hash)
VALUES ('new_user', 'new@example.com', 'hash123');

UPDATE users
SET bio = 'New bio'
WHERE username = 'new_user';

-- 提交事务
COMMIT;

-- 或回滚事务
-- ROLLBACK;

-- 保存点
BEGIN;
INSERT INTO users (username, email) VALUES ('user1', 'user1@example.com');
SAVEPOINT my_savepoint;
INSERT INTO users (username, email) VALUES ('user2', 'user2@example.com');
-- 如果出错，回滚到保存点
-- ROLLBACK TO my_savepoint;
COMMIT;
```

---

## 性能优化

### 1. 查询分析

```sql
-- 使用 EXPLAIN 分析查询
EXPLAIN SELECT * FROM users WHERE email = 'john@example.com';

-- 使用 EXPLAIN ANALYZE 执行并分析
EXPLAIN ANALYZE SELECT * FROM users WHERE email = 'john@example.com';

-- 查看查询统计
SELECT * FROM pg_stat_statements WHERE query LIKE '%users%';
```

### 2. 索引优化

```sql
-- 查看索引使用情况
SELECT
    schemaname,
    tablename,
    indexname,
    idx_scan as index_scans,
    idx_tup_read as tuples_read,
    idx_tup_fetch as tuples_fetched
FROM pg_stat_user_indexes
ORDER BY idx_scan DESC;

-- 查看未使用的索引
SELECT
    schemaname,
    tablename,
    indexname
FROM pg_stat_user_indexes
WHERE idx_scan = 0
AND indexname NOT LIKE '%_pkey';
```

### 3. 数据库维护

```sql
-- 分析表统计信息
ANALYZE users;

-- 清理表
VACUUM users;

-- 完整清理和分析
VACUUM ANALYZE users;

-- 重建表
VACUUM FULL users;
```

### 4. 配置优化

```sql
-- 查看当前配置
SHOW ALL;

-- 查看共享缓冲区大小
SHOW shared_buffers;

-- 查看有效缓存大小
SHOW effective_cache_size;

-- 查看工作内存
SHOW work_mem;
```

---

## 常用命令速查

### psql 元命令

```bash
\?          # 显示所有命令
\h          # SQL 帮助
\l          # 列出所有数据库
\c <db>     # 连接到数据库
\d          # 列出所有表
\d <table>  # 描述表结构
\du         # 列出所有用户
\dn         # 列出所有 schema
\di         # 列出所有索引
\ds         # 列出所有序列
\dv         # 列出所有视图
\dt+        # 详细表信息
\conninfo   # 显示连接信息
\q          # 退出
```

### 数据导入导出

```bash
# 导出数据库
pg_dump -h localhost -U learnuser learndb > backup.sql

# 导入数据库
psql -h localhost -U learnuser learndb < backup.sql

# 导出单个表
pg_dump -h localhost -U learnuser -t users learndb > users.sql

# 导出为 CSV 格式
COPY users TO '/tmp/users.csv' CSV HEADER;

# 从 CSV 导入
COPY users FROM '/tmp/users.csv' CSV HEADER;
```

---

## 学习路径建议

### 第 1 周：基础环境
- [ ] 安装 Docker Desktop
- [ ] 启动 PostgreSQL 容器
- [ ] 连接数据库，熟悉 psql 命令

### 第 2 周：基础 SQL
- [ ] 创建表、插入数据
- [ ] 基本查询（SELECT, WHERE, ORDER BY）
- [ ] 更新和删除数据

### 第 3 周：复杂查询
- [ ] JOIN 操作
- [ ] 聚合函数和 GROUP BY
- [ ] 子查询

### 第 4 周：PostgreSQL 特性
- [ ] 约束和索引
- [ ] 视图和函数
- [ ] JSON/JSONB 操作

### 第 5-6 周：进阶内容
- [ ] 事务处理
- [ ] 窗口函数
- [ ] 性能优化

---

## 推荐资源

### 官方文档
- PostgreSQL 官方文档：https://www.postgresql.org/docs/
- PostgreSQL Tutorial：https://www.postgresqltutorial.com/

### 在线工具
- PostgreSQL 在线沙盒：https://www.pgexercises.com/
- SQL Fiddle：http://sqlfiddle.com/

### 书籍推荐
- 《PostgreSQL 即将开始》
- 《PostgreSQL 实战》
- 《SQL 反模式》

---

**下一步**：完成 PostgreSQL 基础学习后，可以查看 [02-后端开发教程.md](./02-后端开发教程.md) 学习如何在实际项目中使用 PostgreSQL。
