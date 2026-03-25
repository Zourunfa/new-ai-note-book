# PostgreSQL 例题集

## 1. 基础查询练习

### 题目1：简单查询
**题目要求**：创建一个员工表，并插入示例数据，然后查询所有员工信息。

```sql
-- 创建员工表
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INTEGER,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE,
    email VARCHAR(100)
);

-- 插入示例数据
INSERT INTO employees (name, age, department, salary, hire_date, email) VALUES
('张三', 28, '技术部', 8000.00, '2023-01-15', 'zhangsan@company.com'),
('李四', 32, '市场部', 7500.00, '2022-03-20', 'lisi@company.com'),
('王五', 25, '技术部', 6000.00, '2023-06-01', 'wangwu@company.com'),
('赵六', 30, '人事部', 7000.00, '2022-09-10', 'zhaoliu@company.com'),
('孙七', 35, '财务部', 9000.00, '2021-12-05', 'sunqi@company.com');

-- 查询所有员工信息
SELECT * FROM employees;
```

**练习要求**：
1. 创建表结构
2. 插入5条员工记录
3. 查询所有员工信息

---

### 题目2：条件查询
**题目要求**：查询年龄大于30岁的员工信息。

```sql
-- 查询年龄大于30岁的员工
SELECT * FROM employees
WHERE age > 30;
```

**练习要求**：
1. 使用WHERE子句进行条件过滤
2. 查询年龄大于30岁的所有员工
3. 显示员工姓名、年龄和部门

---

## 2. 聚合函数练习

### 题目3：统计查询
**题目要求**：计算各部门的平均薪资、最高薪资和员工人数。

```sql
-- 按部门统计
SELECT
    department,
    AVG(salary) AS avg_salary,
    MAX(salary) AS max_salary,
    MIN(salary) AS min_salary,
    COUNT(*) AS employee_count
FROM employees
GROUP BY department
ORDER BY avg_salary DESC;
```

**练习要求**：
1. 使用AVG、MAX、MIN、COUNT聚合函数
2. 按部门分组统计
3. 按平均薪资降序排序

---

### 题目4：HAVING过滤
**题目要求**：查询员工人数大于2人的部门及其平均薪资。

```sql
-- 查询员工人数大于2人的部门
SELECT
    department,
    AVG(salary) AS avg_salary,
    COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2
ORDER BY avg_salary;
```

**练习要求**：
1. 使用GROUP BY分组
2. 使用HAVING过滤组
3. 只显示员工人数大于2人的部门

---

## 3. 多表连接查询

### 题目5：创建订单表和客户表
**题目要求**：创建客户表和订单表，并查询客户的订单信息。

```sql
-- 创建客户表
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    address TEXT
);

-- 创建订单表
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20)
);

-- 插入客户数据
INSERT INTO customers (customer_name, email, phone, address) VALUES
('客户A', 'customerA@email.com', '13800138001', '北京市朝阳区'),
('客户B', 'customerB@email.com', '13800138002', '上海市浦东新区'),
('客户C', 'customerC@email.com', '13800138003', '广州市天河区');

-- 插入订单数据
INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES
(1, '2024-01-15', 1500.00, '已完成'),
(1, '2024-02-20', 2300.00, '已完成'),
(2, '2024-01-10', 800.00, '处理中'),
(3, '2024-02-05', 3200.00, '已完成'),
(2, '2024-02-15', 450.00, '已取消');

-- 查询客户的订单信息
SELECT
    c.customer_name,
    c.email,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_name, o.order_date;
```

**练习要求**：
1. 创建客户表和订单表
2. 建立外键约束
3. 插入示例数据
4. 使用INNER JOIN查询客户的订单信息

---

### 题目6：LEFT JOIN查询
**题目要求**：查询所有客户及其订单信息（包括没有订单的客户）。

```sql
-- 查询所有客户及其订单（包括没有订单的客户）
SELECT
    c.customer_name,
    c.email,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_name;
```

**练习要求**：
1. 使用LEFT JOIN
2. 显示所有客户，包括没有订单的客户
3. 排序显示结果

---

## 4. 高级查询练习

### 题目7：子查询
**题目要求**：查询薪资高于平均薪资的员工信息。

```sql
-- 查询薪资高于平均薪资的员工
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;
```

**练习要求**：
1. 使用子查询计算平均薪资
2. 查询高于平均薪资的员工
3. 按薪资降序排序

---

### 题目8：窗口函数
**题目要求**：为每个部门的员工按薪资排名。

```sql
-- 按部门为员工薪资排名
SELECT
    name,
    age,
    department,
    salary,
    RANK() OVER (PARTITION BY department ORDER BY salary DESC) as dept_rank,
    AVG(salary) OVER (PARTITION BY department) as dept_avg_salary
FROM employees
ORDER BY department, dept_rank;
```

**练习要求**：
1. 使用RANK()窗口函数
2. 按部门分组并按薪资排名
3. 计算部门平均薪资

---

## 5. 数据更新练习

### 题目9：更新和删除
**题目要求**：更新员工薪资并删除特定记录。

```sql
-- 给技术部员工薪资增加10%
UPDATE employees
SET salary = salary * 1.1
WHERE department = '技术部';

-- 删除年龄小于24岁的员工记录
DELETE FROM employees
WHERE age < 24;

-- 查询更新后的结果
SELECT * FROM employees;
```

**练习要求**：
1. 使用UPDATE语句更新特定部门员工薪资
2. 使用DELETE语句删除符合条件的记录
3. 验证更新结果

---

## 6. 索引和性能练习

### 题目10：创建索引
**题目要求**：为员工表的姓名和部门字段创建索引，并验证查询性能。

```sql
-- 为姓名字段创建索引
CREATE INDEX idx_employees_name ON employees(name);

-- 为部门字段创建索引
CREATE INDEX idx_employees_department ON employees(department);

-- 使用索引的查询示例
EXPLAIN ANALYZE
SELECT * FROM employees
WHERE department = '技术部' AND name = '张三';
```

**练习要求**：
1. 为常用查询字段创建索引
2. 使用EXPLAIN ANALYZE查看执行计划
3. 比较创建索引前后的查询性能

---

## 7. 事务练习

### 题目11：事务处理
**题目要求**：演示事务的ACID特性。

```sql
-- 开始事务
BEGIN;

-- 插入新员工
INSERT INTO employees (name, age, department, salary, hire_date, email)
VALUES ('新员工', 26, '技术部', 6500.00, '2024-03-23', 'newemp@company.com');

-- 模拟操作失败
-- 这里可以故意出错来测试回滚

-- 提交事务
COMMIT;

-- 或者回滚事务
-- ROLLBACK;
```

**练习要求**：
1. 使用BEGIN开始事务
2. 执行多个操作
3. 根据情况选择COMMIT或ROLLBACK

---

## 8. 综合练习

### 题目12：复杂查询
**题目要求**：查询每个部门的薪资分布情况（最高薪资、最低薪资、薪资差距）。

```sql
-- 查询部门薪资分布
SELECT
    department,
    COUNT(*) as employee_count,
    AVG(salary) as avg_salary,
    MIN(salary) as min_salary,
    MAX(salary) as max_salary,
    MAX(salary) - MIN(salary) as salary_range,
    STDDEV(salary) as salary_stddev
FROM employees
GROUP BY department
HAVING COUNT(*) > 1
ORDER BY avg_salary DESC;
```

**练习要求**：
1. 综合使用多种聚合函数
2. 计算薪资统计指标
3. 过滤和排序结果

---

## 9. 实战应用练习

### 题目13：电商系统查询
**题目要求**：模拟电商系统的订单查询。

```sql
-- 创建产品表
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    category VARCHAR(50),
    stock_quantity INTEGER
);

-- 创建订单详情表
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price DECIMAL(10,2)
);

-- 插入产品数据
INSERT INTO products (product_name, price, category, stock_quantity) VALUES
('手机', 3999.00, '电子产品', 50),
('笔记本', 5999.00, '电子产品', 30),
('耳机', 299.00, '电子产品', 100),
('键盘', 199.00, '配件', 80),
('鼠标', 99.00, '配件', 120);

-- 插入订单详情数据
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 3999.00),
(1, 4, 1, 199.00),
(2, 2, 1, 5999.00),
(3, 5, 2, 99.00),
(4, 3, 1, 299.00),
(4, 1, 1, 3999.00);

-- 查询订单总金额和产品详情
SELECT
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status,
    c.customer_name,
    COUNT(oi.item_id) as item_count,
    SUM(oi.quantity) as total_items
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, o.total_amount, o.status, c.customer_name
ORDER BY o.order_date DESC;

-- 查询热销产品
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity) as total_sold,
    COUNT(DISTINCT oi.order_id) as order_count,
    SUM(oi.quantity * oi.unit_price) as total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_sold DESC
LIMIT 5;
```

**练习要求**：
1. 创建产品表和订单详情表
2. 建立适当的外键约束
3. 查询订单汇总信息
4. 分析产品销售情况

---

## 10. 挑战题

### 题目14：递归查询
**题目要求**：创建员工层级表，查询组织架构。

```sql
-- 创建员工层级表
CREATE TABLE employee_hierarchy (
    employee_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    position VARCHAR(50),
    manager_id INTEGER,
    salary DECIMAL(10,2)
);

-- 插入组织架构数据
INSERT INTO employee_hierarchy (name, position, manager_id, salary) VALUES
('CEO', '首席执行官', NULL, 50000.00),
('CTO', '技术总监', 1, 30000.00),
('CFO', '财务总监', 1, 28000.00),
('CMO', '市场总监', 1, 25000.00),
('技术经理A', '技术经理', 2, 20000.00),
('技术经理B', '技术经理', 2, 19000.00),
('财务经理', '财务经理', 3, 18000.00),
('开发工程师A', '开发工程师', 5, 12000.00),
('开发工程师B', '开发工程师', 5, 11000.00),
('开发工程师C', '开发工程师', 6, 11500.00),
('会计A', '会计', 7, 8000.00),
('会计B', '会计', 7, 7500.00);

-- 查询组织架构（递归查询）
WITH RECURSIVE org_chart AS (
    -- 基础查询：最高层（CEO）
    SELECT
        employee_id,
        name,
        position,
        manager_id,
        salary,
        1 as level,
        ARRAY[employee_id] as path
    FROM employee_hierarchy
    WHERE manager_id IS NULL

    UNION ALL

    -- 递归查询：下属员工
    SELECT
        e.employee_id,
        e.name,
        e.position,
        e.manager_id,
        e.salary,
        oc.level + 1,
        oc.path || e.employee_id
    FROM employee_hierarchy e
    JOIN org_chart oc ON e.manager_id = oc.employee_id
    WHERE NOT e.employee_id = ANY(oc.path)  -- 避免循环
)
SELECT
    employee_id,
    name,
    position,
    manager_id,
    salary,
    level,
    REPEAT('  ', level - 1) || name as org_display,
    (SELECT name FROM employee_hierarchy eh WHERE eh.employee_id = manager_id) as manager_name
FROM org_chart
ORDER BY level, employee_id;

-- 查询每个经理的下属数量和薪资总和
SELECT
    eh.employee_id,
    eh.name,
    eh.position,
    COUNT(subordinate.employee_id) as direct_reports,
    COUNT(subordinate.employee_id) OVER () as total_employees,
    SUM(subordinate.salary) as team_salary,
    AVG(subordinate.salary) as avg_team_salary
FROM employee_hierarchy eh
LEFT JOIN employee_hierarchy subordinate ON eh.employee_id = subordinate.manager_id
GROUP BY eh.employee_id, eh.name, eh.position
ORDER BY eh.employee_id;
```

**练习要求**：
1. 创建员工层级表
2. 使用递归CTE查询组织架构
3. 显示层级关系和路径
4. 分析团队规模和薪资情况

---

## 11. 函数和存储过程

### 题目15：自定义函数
**题目要求**：创建一个计算员工税后薪资的函数。

```sql
-- 创建计算税后薪资的函数
CREATE OR REPLACE FUNCTION calculate_after_tax_salary(salary DECIMAL(10,2))
RETURNS DECIMAL(10,2) AS $$
BEGIN
    -- 简单的税率计算：5000以下免税，5000-10000税率5%，10000以上税率10%
    IF salary <= 5000 THEN
        RETURN salary;
    ELSIF salary <= 10000 THEN
        RETURN salary * 0.95;
    ELSE
        RETURN salary * 0.90;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- 使用函数查询员工税后薪资
SELECT
    name,
    department,
    salary,
    calculate_after_tax_salary(salary) as after_tax_salary,
    salary - calculate_after_tax_salary(salary) as tax_amount
FROM employees
ORDER BY after_tax_salary DESC;

-- 创建获取部门员工数量的函数
CREATE OR REPLACE FUNCTION get_department_employee_count(dept_name VARCHAR(50))
RETURNS INTEGER AS $$
DECLARE
    count_val INTEGER;
BEGIN
    SELECT COUNT(*) INTO count_val
    FROM employees
    WHERE department = dept_name;

    RETURN count_val;
END;
$$ LANGUAGE plpgsql;

-- 使用部门员工计数函数
SELECT
    department,
    get_department_employee_count(department) as employee_count
FROM employees
GROUP BY department
ORDER BY employee_count DESC;
```

**练习要求**：
1. 创建自定义函数计算税后薪资
2. 创建函数获取部门员工数量
3. 在查询中调用这些函数

---

### 题目16：存储过程
**题目要求**：创建一个存储过程来处理员工薪资调整。

```sql
-- 创建薪资调整存储过程
CREATE OR REPLACE PROCEDURE adjust_employee_salary(
    p_department VARCHAR(50),
    p_percentage DECIMAL(5,2)
) AS $$
BEGIN
    -- 更新指定部门员工的薪资
    UPDATE employees
    SET salary = salary * (1 + p_percentage / 100)
    WHERE department = p_department;

    -- 输出调整信息
    RAISE NOTICE '已更新部门 % 的薪资，调整比例：%', p_department, p_percentage;

    -- 显示调整后的结果
    RAISE NOTICE '调整后的薪资情况：';
    SELECT name, department, salary
    FROM employees
    WHERE department = p_department
    ORDER BY salary DESC;
END;
$$ LANGUAGE plpgsql;

-- 调用存储过程执行薪资调整
CALL adjust_employee_salary('技术部', 10.0);

-- 创建批量插入员工的存储过程
CREATE OR REPLACE PROCEDURE batch_insert_employees(p_employees JSONB) AS $$
DECLARE
    employee_record JSONB;
BEGIN
    -- 遍历JSON数组
    FOR employee_record IN SELECT * FROM jsonb_array_elements(p_employees) LOOP
        INSERT INTO employees (name, age, department, salary, hire_date, email)
        VALUES (
            employee_record->>'name',
            (employee_record->>'age')::INTEGER,
            employee_record->>'department',
            (employee_record->>'salary')::DECIMAL(10,2),
            employee_record->>'hire_date',
            employee_record->>'email'
        );
    END LOOP;

    RAISE NOTICE '成功插入 % 名员工', jsonb_array_length(p_employees);
END;
$$ LANGUAGE plpgsql;

-- 准备JSON数据
-- 需要先启用jsonb扩展
CREATE EXTENSION IF NOT EXISTS jsonb;

-- 调用批量插入存储过程
CALL batch_insert_employees('[
    {"name": "员工A", "age": 28, "department": "技术部", "salary": 8500.00, "hire_date": "2024-03-01", "email": "empa@company.com"},
    {"name": "员工B", "age": 32, "department": "市场部", "salary": 7800.00, "hire_date": "2024-03-10", "email": "empb@company.com"},
    {"name": "员工C", "age": 29, "department": "技术部", "salary": 9200.00, "hire_date": "2024-03-15", "email": "empc@company.com"}
]');
```

**练习要求**：
1. 创建薪资调整存储过程
2. 创建批量插入存储过程
3. 调用存储过程并验证结果

---

## 12. 触发器应用

### 题目17：自动更新触发器
**题目要求**：创建触发器来自动记录薪资变化历史。

```sql
-- 创建薪资历史表
CREATE TABLE salary_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INTEGER,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(50)
);

-- 创建薪资更新触发器函数
CREATE OR REPLACE FUNCTION log_salary_change()
RETURNS TRIGGER AS $$
BEGIN
    -- 记录薪资变化到历史表
    INSERT INTO salary_history (employee_id, old_salary, new_salary, changed_by)
    VALUES (NEW.id, OLD.salary, NEW.salary, current_user);

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 创建触发器
CREATE TRIGGER trg_salary_change
AFTER UPDATE OF salary ON employees
FOR EACH ROW
WHEN (OLD.salary <> NEW.salary)
EXECUTE FUNCTION log_salary_change();

-- 测试触发器
UPDATE employees
SET salary = salary * 1.05
WHERE department = '技术部';

-- 查看薪资历史记录
SELECT * FROM salary_history ORDER BY change_date DESC;

-- 创建员工状态更新触发器
CREATE OR REPLACE FUNCTION update_employee_status()
RETURNS TRIGGER AS $$
BEGIN
    -- 根据年龄自动更新员工状态
    IF NEW.age < 25 THEN
        NEW.status := '初级';
    ELSIF NEW.age < 35 THEN
        NEW.status := '中级';
    ELSE
        NEW.status := '高级';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 添加status字段到employees表
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT '中级';

-- 创建触发器
CREATE TRIGGER trg_employee_status
BEFORE INSERT OR UPDATE ON employees
FOR EACH ROW
EXECUTE FUNCTION update_employee_status();

-- 测试触发器
INSERT INTO employees (name, age, department, salary, hire_date, email)
VALUES ('测试员工', 22, '技术部', 5000.00, '2024-03-23', 'test@company.com');

UPDATE employees SET age = 28 WHERE name = '测试员工';
```

**练习要求**：
1. 创建薪资历史表
2. 创建薪资更新触发器
3. 创建员工状态自动更新触发器
4. 测试触发器的功能

---

## 13. 高级数据类型

### 题目18：JSON和数组操作
**题目要求**：使用PostgreSQL的JSON和数组类型。

```sql
-- 创建技能表
CREATE TABLE employee_skills (
    skill_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    skill_name VARCHAR(50),
    skill_level INTEGER,
    certifications JSONB
);

-- 插入技能数据（包含JSON字段）
INSERT INTO employee_skills (employee_id, skill_name, skill_level, certifications) VALUES
(1, 'Java', 5, '["Oracle Certified Professional", "Spring Professional"]'::jsonb),
(1, 'Python', 4, '[]'::jsonb),
(2, 'JavaScript', 5, '["AWS Certified Developer"]'::jsonb),
(3, 'SQL', 4, '["PostgreSQL Associate"]'::jsonb),
(4, 'Java', 3, '[]'::jsonb),
(5, 'Python', 5, '["Django Certified", "Pandas Expert"]'::jsonb);

-- 查询员工技能（使用JSON字段）
SELECT
    e.name,
    es.skill_name,
    es.skill_level,
    es.certifications,
    es.certifications -> 0 as first_certification,
    es.certifications ->> 0 as first_cert_text,
    jsonb_array_length(es.certifications) as cert_count
FROM employees e
JOIN employee_skills es ON e.id = es.employee_id
WHERE es.skill_level >= 4;

-- 查询有认证的员工
SELECT
    e.name,
    es.skill_name,
    es.certifications
FROM employees e
JOIN employee_skills es ON e.id = es.employee_id
WHERE jsonb_array_length(es.certifications) > 0;

-- 创建项目表（使用数组类型）
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    team_members INTEGER[],
    technologies VARCHAR[],
    start_date DATE,
    end_date DATE
);

-- 插入项目数据
INSERT INTO projects (project_name, team_members, technologies, start_date, end_date) VALUES
('电商平台开发', ARRAY[1, 3, 5], ARRAY['Java', 'Spring', 'PostgreSQL'], '2024-01-01', '2024-06-30'),
('移动APP开发', ARRAY[2, 4], ARRAY['React Native', 'Node.js'], '2024-02-01', '2024-05-31'),
('数据分析系统', ARRAY[1, 5], ARRAY['Python', 'Pandas', 'SQL'], '2024-03-01', '2024-08-31');

-- 查询项目信息（使用数组函数）
SELECT
    project_name,
    team_members,
    technologies,
    unnest(technologies) as technology,
    array_length(team_members, 1) as team_size,
    array_length(technologies, 1) as tech_count
FROM projects;

-- 查询使用特定技术的项目
SELECT DISTINCT
    p.project_name,
    p.technologies
FROM projects p
WHERE 'Java' = ANY(p.technologies);

-- 创建员工可用时间表（使用range类型）
CREATE TABLE employee_availability (
    availability_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    work_schedule tsrange,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 插入可用时间
INSERT INTO employee_availability (employee_id, work_schedule) VALUES
(1, '[2024-01-01 09:00:00, 2024-01-01 18:00:00)'),
(1, '[2024-01-02 09:00:00, 2024-01-02 18:00:00)'),
(2, '[2024-01-01 10:00:00, 2024-01-01 19:00:00)'),
(3, '[2024-01-01 09:30:00, 2024-01-01 17:30:00)');

-- 查询特定时间段的可用员工
SELECT
    e.name,
    ea.work_schedule,
    lower(ea.work_schedule) as start_time,
    upper(ea.work_schedule) as end_time
FROM employee_availability ea
JOIN employees e ON ea.employee_id = e.id
WHERE tsrange('2024-01-01 10:00:00', '2024-01-01 12:00:00') <@ ea.work_schedule;
```

**练习要求**：
1. 使用JSONB存储复杂结构数据
2. 使用数组类型存储集合数据
3. 使用range类型存储时间范围
4. 练习JSON和数组的查询操作

---

## 14. 分区表和性能优化

### 题目19：分区表实践
**题目要求**：创建按时间范围分区的订单表。

```sql
-- 创建分区函数
CREATE OR REPLACE FUNCTION get_order_partition_name(p_order_date DATE)
RETURNS TEXT AS $$
BEGIN
    RETURN 'orders_' || to_char(p_order_date, 'YYYY_MM');
END;
$$ LANGUAGE plpgsql;

-- 创建分区表
CREATE TABLE orders_partitioned (
    order_id SERIAL,
    customer_id INTEGER,
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (order_id, order_date)
) PARTITION BY RANGE (order_date);

-- 创建2024年1月的分区
CREATE TABLE orders_2024_01 PARTITION OF orders_partitioned
    FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');

-- 创建2024年2月的分区
CREATE TABLE orders_2024_02 PARTITION OF orders_partitioned
    FOR VALUES FROM ('2024-02-01') TO ('2024-03-01');

-- 创建2024年3月的分区
CREATE TABLE orders_2024_03 PARTITION OF orders_partitioned
    FOR VALUES FROM ('2024-03-01') TO ('2024-04-01');

-- 插入测试数据
INSERT INTO orders_partitioned (customer_id, order_date, total_amount, status) VALUES
(1, '2024-01-15', 1500.00, '已完成'),
(2, '2024-01-20', 800.00, '处理中'),
(3, '2024-01-25', 3200.00, '已完成'),
(1, '2024-02-10', 2300.00, '已完成'),
(2, '2024-02-15', 450.00, '已取消'),
(3, '2024-02-20', 5600.00, '已完成'),
(1, '2024-03-05', 1800.00, '处理中'),
(2, '2024-03-10', 9200.00, '已完成');

-- 查询分区信息
SELECT
    schemaname,
    tablename,
    partitions,
    partitionbound
FROM pg_partitions
WHERE tablename = 'orders_partitioned'
ORDER BY schemaname, tablename, partitions;

-- 查询特定分区的数据
SELECT * FROM orders_2024_01 ORDER BY order_date;

-- 使用分区进行查询优化
EXPLAIN ANALYZE
SELECT * FROM orders_partitioned WHERE order_date >= '2024-02-01' AND order_date < '2024-03-01';

-- 创建基于列表的分区
CREATE TABLE employees_partitioned (
    employee_id SERIAL,
    name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, department)
) PARTITION BY LIST (department);

-- 创建各部门的分区
CREATE TABLE employees_tech PARTITION OF employees_partitioned
    FOR VALUES IN ('技术部');

CREATE TABLE employees_market PARTITION OF employees_partitioned
    FOR VALUES IN ('市场部');

CREATE TABLE employees_hr PARTITION OF employees_partitioned
    FOR VALUES IN ('人事部');

CREATE TABLE employees_finance PARTITION OF employees_partitioned
    FOR VALUES IN ('财务部');

-- 插入数据到分区表
INSERT INTO employees_partitioned (name, department, salary) VALUES
('张三', '技术部', 8000.00),
('李四', '市场部', 7500.00),
('王五', '技术部', 6000.00),
('赵六', '人事部', 7000.00),
('孙七', '财务部', 9000.00);

-- 查询部门分区的数据
SELECT * FROM employees_tech;
```

**练习要求**：
1. 创建RANGE分区表
2. 创建LIST分区表
3. 验证分区查询的性能优势
4. 管理分区数据

---

## 15. 实战项目模拟

### 题目20：完整的电商数据库系统
**题目要求**：创建一个完整的电商系统数据库，包含所有必要的表和业务逻辑。

```sql
-- 启用必要的扩展
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 创建用户表
CREATE TABLE users (
    user_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    full_name VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

-- 创建产品分类表
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建产品表
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    category_id INTEGER REFERENCES categories(category_id),
    price DECIMAL(10,2) NOT NULL,
    cost_price DECIMAL(10,2),
    stock_quantity INTEGER DEFAULT 0,
    sku VARCHAR(100) UNIQUE,
    brand VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    weight DECIMAL(10,2),
    dimensions JSONB
);

-- 创建购物车表
CREATE TABLE shopping_cart (
    cart_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建购物车项目表
CREATE TABLE cart_items (
    item_id SERIAL PRIMARY KEY,
    cart_id UUID REFERENCES shopping_cart(cart_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER DEFAULT 1,
    unit_price DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建订单表
CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(user_id),
    order_number VARCHAR(50) UNIQUE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(20) DEFAULT 'pending',
    order_status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建订单详情表
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id UUID REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建库存变动记录表
CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    quantity_change INTEGER NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    reference_id VARCHAR(100),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建产品评价表
CREATE TABLE product_reviews (
    review_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    user_id UUID REFERENCES users(user_id),
    rating INTEGER CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建产品图片表
CREATE TABLE product_images (
    image_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    image_url VARCHAR(500) NOT NULL,
    is_primary BOOLEAN DEFAULT FALSE,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 插入示例数据
INSERT INTO categories (category_name, parent_id, description) VALUES
('电子产品', NULL, '各种电子设备'),
('手机通讯', 1, '手机及配件'),
('电脑数码', 1, '电脑及周边设备'),
('家用电器', NULL, '家用电器'),
('服装鞋包', NULL, '服装和配饰');

INSERT INTO products (product_name, category_id, price, cost_price, stock_quantity, sku, brand, weight, dimensions) VALUES
('iPhone 15 Pro', 2, 8999.00, 6500.00, 50, 'IP15P-256GB', 'Apple', 0.187, '{"length": 146.6, "width": 70.6, "height": 8.25}'::jsonb),
('MacBook Air M2', 3, 8999.00, 7200.00, 30, 'MBA-M2-13', 'Apple', 1.24, '{"length": 304.1, "width": 212.4, "height": 13.6}'::jsonb),
('无线充电器', 2, 199.00, 120.00, 100, 'WC-QI-15W', '小米', 0.35, '{"diameter": 10, "height": 3}'::jsonb),
('智能手表', 2, 1299.00, 800.00, 80, 'SW-S7-45', '苹果', 0.032, '{"length": 45, "width": 38, "height": 10.7}'::jsonb);

-- 创建索引优化查询性能
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_name ON products(product_name);
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_created_at ON orders(created_at);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_cart_items_cart_id ON cart_items(cart_id);

-- 创建触发器自动更新updated_at字段
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 为相关表创建触发器
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_products_updated_at BEFORE UPDATE ON products FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- 创建用户注册函数
CREATE OR REPLACE FUNCTION register_user(
    p_username VARCHAR(50),
    p_email VARCHAR(100),
    p_password TEXT,
    p_full_name VARCHAR(100),
    p_phone VARCHAR(20),
    p_address TEXT
) RETURNS UUID AS $$
DECLARE
    user_id UUID;
BEGIN
    -- 密码哈希
    INSERT INTO users (username, email, password_hash, full_name, phone, address)
    VALUES (p_username, p_email, crypt(p_password, gen_salt('bf')), p_full_name, p_phone, p_address)
    RETURNING user_id INTO user_id;

    -- 创建购物车
    INSERT INTO shopping_cart (user_id) VALUES (user_id);

    RETURN user_id;
END;
$$ LANGUAGE plpgsql;

-- 创建添加商品到购物车的函数
CREATE OR REPLACE FUNCTION add_to_cart(
    p_user_id UUID,
    p_product_id INTEGER,
    p_quantity INTEGER
) RETURNS VOID AS $$
DECLARE
    cart_id UUID;
    current_price DECIMAL(10,2);
BEGIN
    -- 获取购物车ID
    SELECT cart_id INTO cart_id FROM shopping_cart WHERE user_id = p_user_id;

    -- 获取当前价格
    SELECT price INTO current_price FROM products WHERE product_id = p_product_id;

    -- 添加或更新购物车项目
    INSERT INTO cart_items (cart_id, product_id, quantity, unit_price)
    VALUES (cart_id, p_product_id, p_quantity, current_price)
    ON CONFLICT (cart_id, product_id)
    DO UPDATE SET quantity = cart_items.quantity + p_quantity, updated_at = CURRENT_TIMESTAMP;
END;
$$ LANGUAGE plpgsql;

-- 创建生成订单的函数
CREATE OR REPLACE FUNCTION create_order(p_user_id UUID) RETURNS UUID AS $$
DECLARE
    order_id UUID;
    order_number VARCHAR(50);
    total_amount DECIMAL(10,2) = 0;
BEGIN
    -- 生成订单号
    order_number := 'ORD' || to_char(CURRENT_TIMESTAMP, 'YYYYMMDDHH24MISS') || '0001';

    -- 开始事务
    BEGIN
        -- 创建订单
        INSERT INTO orders (user_id, order_number, total_amount)
        VALUES (p_user_id, order_number, 0)
        RETURNING order_id INTO order_id;

        -- 添加订单项目并更新库存
        FOR cart_item IN
            SELECT ci.*, p.stock_quantity
            FROM cart_items ci
            JOIN products p ON ci.product_id = p.product_id
            WHERE ci.cart_id = (SELECT cart_id FROM shopping_cart WHERE user_id = p_user_id)
        LOOP
            -- 检查库存
            IF cart_item.stock_quantity >= cart_item.quantity THEN
                -- 添加订单项目
                INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal)
                VALUES (order_id, cart_item.product_id, cart_item.quantity, cart_item.unit_price,
                       cart_item.quantity * cart_item.unit_price);

                -- 更新总金额
                total_amount := total_amount + (cart_item.quantity * cart_item.unit_price);

                -- 更新库存
                UPDATE products
                SET stock_quantity = stock_quantity - cart_item.quantity
                WHERE product_id = cart_item.product_id;

                -- 记录库存变动
                INSERT INTO inventory_logs (product_id, quantity_change, transaction_type, reference_id)
                VALUES (cart_item.product_id, -cart_item.quantity, 'ORDER', order_id);
            ELSE
                -- 库存不足，抛出异常
                RAISE EXCEPTION '商品 % 库存不足，当前库存：%，请求数量：%',
                       cart_item.product_id, cart_item.stock_quantity, cart_item.quantity;
            END IF;
        END LOOP;

        -- 更新订单总金额
        UPDATE orders SET total_amount = total_amount WHERE order_id = order_id;

        -- 清空购物车
        DELETE FROM cart_items
        WHERE cart_id = (SELECT cart_id FROM shopping_cart WHERE user_id = p_user_id);

        RETURN order_id;
    EXCEPTION
        WHEN OTHERS THEN
            -- 发生错误时回滚
            RAISE;
    END;
END;
$$ LANGUAGE plpgsql;

-- 创建查询用户订单历史的函数
CREATE OR REPLACE FUNCTION get_user_orders(p_user_id UUID)
RETURNS TABLE (
    order_id UUID,
    order_number VARCHAR(50),
    total_amount DECIMAL(10,2),
    order_status VARCHAR(20),
    created_at TIMESTAMP,
    item_count INTEGER
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        o.order_id,
        o.order_number,
        o.total_amount,
        o.order_status,
        o.created_at,
        COUNT(oi.item_id) as item_count
    FROM orders o
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.user_id = p_user_id
    GROUP BY o.order_id, o.order_number, o.total_amount, o.order_status, o.created_at
    ORDER BY o.created_at DESC;
END;
$$ LANGUAGE plpgsql;

-- 创建查询产品评价统计的函数
CREATE OR REPLACE FUNCTION get_product_review_stats(p_product_id INTEGER)
RETURNS TABLE (
    product_id INTEGER,
    avg_rating DECIMAL(3,1),
    total_reviews INTEGER,
    rating_distribution JSONB
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        p.product_id,
        AVG(r.rating)::DECIMAL(3,1) as avg_rating,
        COUNT(r.review_id) as total_reviews,
        jsonb_object_agg(
            r.rating::text,
            COUNT(*)::text
        ) as rating_distribution
    FROM products p
    LEFT JOIN product_reviews r ON p.product_id = r.product_id
    WHERE p.product_id = p_product_id
    GROUP BY p.product_id;
END;
$$ LANGUAGE plpgsql;

-- 测试数据插入和函数调用
-- 注册用户
SELECT register_user('testuser1', 'test1@example.com', 'password123', '测试用户1', '13800138001', '北京市朝阳区');

-- 添加商品到购物车
SELECT add_to_cart('uuid-here', 1, 1);  -- 需要替换为实际的user_id
SELECT add_to_cart('uuid-here', 3, 2);  -- 需要替换为实际的user_id

-- 生成订单
-- SELECT create_order('uuid-here');  -- 需要替换为实际的user_id

-- 查询用户订单历史
-- SELECT * FROM get_user_orders('uuid-here');  -- 需要替换为实际的user_id

-- 查询产品评价统计
SELECT * FROM get_product_review_stats(1);
```

**练习要求**：
1. 创建完整的电商数据库结构
2. 实现业务逻辑函数
3. 添加数据完整性约束
4. 优化查询性能
5. 测试完整的业务流程

---

## 练习建议

1. **循序渐进**：从简单题目开始，逐步增加难度
2. **动手实践**：每个题目都要亲自编写SQL并执行
3. **理解原理**：不仅要会写，更要理解每条SQL语句的含义
4. **扩展练习**：在现有题目基础上增加新的条件和要求
5. **性能优化**：学习使用索引、EXPLAIN等工具优化查询
6. **业务理解**：结合实际业务场景来理解SQL的应用

祝学习愉快！掌握这些例题后，你将具备很强的PostgreSQL实战能力！