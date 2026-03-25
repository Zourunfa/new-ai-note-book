# PostgreSQL 核心概念教学：ER图、触发器与RLS

> 本文档帮助你快速理解数据库设计中的三个核心概念：ER图（实体关系图）、触发器（Trigger）和行级安全（RLS）。

---

## 一、ER图（实体关系图）

### 1.1 什么是ER图

ER图是数据库设计的可视化工具，用图形化的方式展示表与表之间的关系。

### 1.2 三种基本关系

| 关系类型 | 符号特征 | 业务含义 | 举例 |
|---------|---------|---------|------|
| **一对一（1:1）** | 双向线/双向箭头 | 一个实体对应另一个实体 | 用户 ↔ 个人资料 |
| **一对多（1:N）** | 箭头从"一"指向"多" | 一个父记录对应多个子记录 | 用户 → 登录会话 |
| **多对一（N:1）** | 箭头从"多"指向"一" | 多个子记录对应一个父记录 | 订单 → 用户 |

### 1.3 快速判断口诀

```
双向线 + 业务互斥 → 1:1
箭头从 A 指向 B → A 是"一"，B 是"多"（1:N）
箭头从 B 指向 A → B 是"多"，A 是"一"（N:1）
```

### 1.4 实战案例：PDF对话系统

```
auth.users (用户表)
    ↓ 1:1
user_profiles (用户资料)
    ↓ 1:1
user_quotas (用户配额)
    ↓ N:1
quota_definitions (配额定义)

auth.users → user_pdfs (用户PDF) 1:N
user_pdfs → pdf_conversations (PDF对话) 1:N
pdf_conversations → conversation_msgs (对话消息) 1:N
```

---

## 二、触发器（Trigger）

### 2.1 什么是触发器

触发器是数据库的"自动响应器"，当对表执行INSERT/UPDATE/DELETE等操作时，自动执行预定义的逻辑。

### 2.2 核心语法结构

```sql
-- 步骤1：创建触发函数（要执行的逻辑）
CREATE OR REPLACE FUNCTION function_name()
RETURNS TRIGGER AS $$
BEGIN
    -- 这里写业务逻辑
    -- 可以使用 NEW（新行数据）和 OLD旧行数据）
    RETURN NEW;  -- 返回新行数据
END;
$$ LANGUAGE plpgsql;

-- 步骤2：创建触发器（绑定到表）
CREATE TRIGGER trigger_name
AFTER/BEFORE INSERT/UPDATE/DELETE ON table_name
FOR EACH ROW
EXECUTE FUNCTION function_name();
```

### 2.3 关键变量说明

| 变量 | 含义 | 适用场景 |
|-----|------|---------|
| `NEW` | 新插入/更新的行数据 | INSERT、UPDATE操作 |
| `OLD` | 操作前的旧行数据 | UPDATE、DELETE操作 |
| `RETURN NEW` | 允许操作继续 | BEFORE触发器中放行 |
| `RETURN NULL` | 阻止操作 | BEFORE触发器中拦截 |

### 2.4 实战案例：自动扣减配额

```sql
-- 场景：用户发送消息时自动扣减对话配额

-- 1. 创建触发函数
CREATE OR REPLACE FUNCTION deduct_quota()
RETURNS TRIGGER AS $$
BEGIN
    -- 扣减用户配额
    UPDATE user_quotas
    SET remaining = remaining - 1
    WHERE user_id = NEW.user_id;

    -- 记录使用明细
    INSERT INTO quota_usage (user_quota_id, used_amount, usage_time)
    VALUES (
        (SELECT id FROM user_quotas WHERE user_id = NEW.user_id),
        1,
        NOW()
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 2. 绑定到消息表
CREATE TRIGGER after_msg_insert
AFTER INSERT ON conversation_msgs
FOR EACH ROW
EXECUTE FUNCTION deduct_quota();
```

### 2.5 触发器应用场景

- ✅ 自动计算字段值（如订单总金额）
- ✅ 数据校验（如库存不足时阻止下单）
- ✅ 自动记录日志（如操作审计）
- ✅ 维护数据一致性（如删除父记录时自动删除子记录）

---

## 三、RLS（行级安全）

### 3.1 什么是RLS

RLS（Row-Level Security）是PostgreSQL的行级访问控制功能，确保用户只能看到/操作自己有权限的行数据。

### 3.2 核心语法结构

```sql
-- 步骤1：开启表的RLS
ALTER TABLE table_name ENABLE ROW LEVEL SECURITY;

-- 步骤2：创建访问策略
CREATE POLICY policy_name ON table_name
FOR SELECT/INSERT/UPDATE/DELETE/ALL
USING (condition);
```

### 3.3 Supabase中的特殊函数

| 函数 | 含义 | 用途 |
|-----|------|------|
| `auth.uid()` | 获取当前登录用户ID | 判断数据归属 |
| `auth.jwt()` | 获取JWT令牌数据 | 提取用户权限信息 |

### 3.4 实战案例：用户只能访问自己的PDF

```sql
-- 1. 开启RLS
ALTER TABLE user_pdfs ENABLE ROW LEVEL SECURITY;

-- 2. 创建查看策略（用户只能看自己的PDF）
CREATE POLICY pdf_select_policy ON user_pdfs
FOR SELECT
USING (user_id = auth.uid());

-- 3. 创建修改策略（用户只能改自己的PDF）
CREATE POLICY pdf_modify_policy ON user_pdfs
FOR ALL
USING (user_id = auth.uid());

-- 4. 禁止匿名用户访问
CREATE POLICY pdf_anonymous_deny ON user_pdfs
FOR ALL
TO anon
USING (false);
```

### 3.5 RLS应用场景

- ✅ 多租户数据隔离（SaaS应用）
- ✅ 按角色控制访问权限（管理员/普通用户）
- ✅ 防止SQL注入导致的数据泄露
- ✅ 细粒度的数据访问控制

---

## 四、触发器 vs RLS

| 维度 | 触发器（Trigger） | RLS（行级安全） |
|-----|-----------------|----------------|
| **核心目的** | 自动化业务逻辑 | 控制数据访问权限 |
| **触发时机** | 数据操作时 | 数据访问时 |
| **作用范围** | 数据操作的"副作用" | 数据行的"可见性" |
| **典型场景** | 自动扣配额、记录日志 | 多租户数据隔离 |

---

## 五、最佳实践

### 5.1 ER图设计原则

- 高内聚、低耦合：相关数据放在同一模块
- 避免过度设计：不要为了扩展性过度拆分表
- 预留扩展空间：合理使用一对多关系

### 5.2 触发器使用建议

- ✅ 用于数据一致性保障
- ✅ 用于简单的业务逻辑
- ❌ 避免复杂业务逻辑（难以维护）
- ❌ 避免循环触发（A触发B，B又触发A）

### 5.3 RLS安全建议

- ✅ 所有用户数据表都开启RLS
- ✅ 使用`auth.uid()`而不是应用层传入的用户ID
- ✅ 定期审计策略配置
- ❌ 不要依赖应用层做权限控制（数据库层才是最后防线）

---

## 六、快速检查清单

部署到生产环境前，请确认：

### ER图检查清单
- [ ] 所有表都有明确的主键
- [ ] 外键关系正确建立
- [ ] 索引字段已合理设置
- [ ] 表名和字段名命名规范统一

### 触发器检查清单
- [ ] 触发函数有异常处理
- [ ] 不会形成循环触发
- [ ] 性能测试通过（不会拖慢插入/更新速度）
- [ ] 有注释说明触发器用途

### RLS检查清单
- [ ] 所有用户数据表已开启RLS
- [ ] 策略覆盖了必要的操作（SELECT/INSERT/UPDATE/DELETE）
- [ ] 匿名用户已被正确限制
- [ ] 测试过不同角色的访问权限

---

## 七、进阶学习资源

- **PostgreSQL官方文档**：[触发器](https://www.postgresql.org/docs/current/sql-createtrigger.html)
- **Supabase RLS指南**：[行级安全策略](https://supabase.com/docs/guides/auth/row-level-security)
- **ER图工具推荐**：draw.io、dbdiagram.io、Mermaid

---

**文档版本**：v1.0
**最后更新**：2026-03-23
**适用场景**：Supabase/PostgreSQL数据库设计与开发

如有问题，欢迎查阅官方文档或向团队请教！
