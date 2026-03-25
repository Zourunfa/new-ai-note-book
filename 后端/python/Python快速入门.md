# Python 快速入门指南

从零开始学习 Python，掌握核心概念和实用技能。

---

## 📚 目录

1. [Python 简介](#1-python-简介)
2. [环境搭建](#2-环境搭建)
3. [基础语法](#3-基础语法)
4. [数据类型](#4-数据类型)
5. [控制流](#5-控制流)
6. [函数](#6-函数)
7. [面向对象](#7-面向对象)
8. [常用库](#8-常用库)
9. [实战示例](#9-实战示例)
10. [最佳实践](#10-最佳实践)
11. [学习路线](#11-学习路线)

---

## 1. Python 简介

### 为什么选择 Python？

- ✅ **简洁优雅**: 语法清晰，易于阅读
- ✅ **功能强大**: 应用广泛（Web、AI、数据分析、自动化）
- ✅ **生态丰富**: 超过 50 万个第三方库
- ✅ **跨平台**: Windows、macOS、Linux
- ✅ **社区活跃**: 大量教程和社区支持

### Python 应用领域

```
Web 开发      → Django, Flask, FastAPI
数据分析      → Pandas, NumPy, Matplotlib
人工智能      → TensorFlow, PyTorch, Scikit-learn
自动化脚本    → Selenium, BeautifulSoup, PyAutoGUI
后端服务      → REST API, 微服务, WebSocket
科学计算      → SciPy, SymPy, Numba
```

---

## 2. 环境搭建

### 2.1 安装 Python

#### macOS / Linux
```bash
# 推荐使用 pyenv 管理多版本
brew install pyenv

# 安装最新稳定版
pyenv install 3.13.0
pyenv global 3.13.0

# 验证安装
python --version
# Python 3.13.0
```

#### Windows
```powershell
# 从官网下载安装包
# https://www.python.org/downloads/

# 或使用 winget
winget install Python.Python.3.13
```

### 2.2 虚拟环境

```bash
# 创建虚拟环境
python -m venv venv

# 激活虚拟环境
# macOS/Linux:
source venv/bin/activate

# Windows:
venv\Scripts\activate

# 退出虚拟环境
deactivate
```

### 2.3 包管理

```bash
# 基础用法
pip install requests       # 安装包
pip list                  # 查看已安装的包
pip show requests         # 查看包详情
pip uninstall requests    # 卸载包
pip freeze > requirements.txt  # 导出依赖列表

# 从 requirements.txt 安装
pip install -r requirements.txt

# 国内镜像加速（推荐）
pip install -i https://pypi.tuna.tsinghua.edu.cn/simple requests
```

### 2.4 推荐工具

```bash
# 代码格式化
pip install black

# 类型检查
pip install mypy

# 代码检查
pip install pylint

# 测试框架
pip install pytest
```

---

## 3. 基础语法

### 3.1 Hello World

```python
# hello.py
print("Hello, World!")

# 运行
# "python hello.py"
```

### 3.2 注释

```python
# 这是单行注释

"""
这是多行注释
可以写多行
"""

# 文档注释（函数说明）
def greet(name):
    """向用户打招呼"""
    return f"Hello, {name}!"
```

### 3.3 变量与赋值

```python
# 变量赋值（无需声明类型）
name = "Python"
age = 30
price = 19.99
is_active = True

# 多重赋值
x, y, z = 1, 2, 3

# 交换变量
a, b = b, a

# 动态类型
value = 10        # int
value = "hello"   # str
value = 3.14      # float
```

### 3.4 命名规范

```python
# ✅ 推荐
user_name = "alice"
total_count = 100
MAX_SIZE = 1000      # 常量用大写

# ❌ 避免
2nd_place = "second"    # 不能以数字开头
class = "Python"        # 避免使用关键字
user-name = "bob"       # 不要用连字符
```

---

## 4. 数据类型

### 4.1 基本类型

```python
# 数字类型
integer = 42                # int
floating = 3.14             # float
scientific = 1.5e-5         # 科学计数法
complex_num = 3 + 4j        # complex

# 字符串
single_quote = 'Hello'
double_quote = "World"
multiline = """多行
字符串"""
c
# 字符串操作
name = "Python"
print(name[0])        # P (索引)
print(name[-1])       # n (负索引)
print(name[0:3])      # Pyt (切片)
print(len(name))      # 6 (长度)
print(name.lower())   # python (小写)
print(name.upper())   # PYTHON (大写)

# 布尔类型
is_true = True
is_false = False
result = 10 > 5       # True

# 空值
nothing = None
```

### 4.2 数据结构

#### 列表 (List)

```python
# 创建列表
fruits = ["apple", "banana", "cherry"]
numbers = [1, 2, 3, 4, 5]
mixed = [1, "hello", 3.14, True]

# 常用操作
fruits.append("orange")        # 添加元素
fruits.insert(1, "grape")      # 插入元素
fruits.remove("banana")        # 删除元素
popped = fruits.pop()          # 弹出最后一个元素
fruits.pop(0)                  # 弹出指定索引元素

# 切片
numbers[0:3]       # [1, 2, 3]
numbers[::2]       # [1, 3, 5] (步长为2)
numbers[::-1]      # [5, 4, 3, 2, 1] (反转)

# 列表推导式
squares = [x**2 for x in range(5)]  # [0, 1, 4, 9, 16]
evens = [x for x in range(10) if x % 2 == 0]  # [0, 2, 4, 6, 8]

# 常用方法
len(numbers)           # 5
sum(numbers)           # 15
sorted([3, 1, 2])      # [1, 2, 3]
numbers.index(3)       # 2
numbers.count(2)       # 1
```

#### 元组 (Tuple)

```python
# 创建元组（不可变）
coordinates = (3, 4)
rgb = (255, 128, 0)

# 访问元素
x, y = coordinates  # 解包

# 单元素元组
single = (1,)       # 注意逗号

# 命名元组
from collections import namedtuple
Point = namedtuple('Point', ['x', 'y'])
p = Point(11, y=22)
print(p.x, p.y)  # 11 22
```

#### 字典 (Dictionary)

```python
# 创建字典
person = {
    "name": "Alice",
    "age": 30,
    "city": "Beijing"
}

# 访问和修改
print(person["name"])          # Alice
print(person.get("age"))       # 30
print(person.get("job", "N/A"))  # N/A (默认值)

person["email"] = "alice@example.com"  # 添加
person["age"] = 31                     # 修改
del person["city"]                     # 删除

# 常用方法
person.keys()      # dict_keys(['name', 'age', 'email'])
person.values()    # dict_values(['Alice', 31, 'alice@example.com'])
person.items()     # dict_items([('name', 'Alice'), ...])

# 字典推导式
squares = {x: x**2 for x in range(5)}
# {0: 0, 1: 1, 2: 4, 3: 9, 4: 16}
```

#### 集合 (Set)

```python
# 创建集合（无序、不重复）
numbers = {1, 2, 3, 4, 5}
duplicates = {1, 2, 2, 3, 3, 3}  # {1, 2, 3}

# 添加和删除
numbers.add(6)
numbers.remove(3)

# 集合运算
a = {1, 2, 3}
b = {3, 4, 5}

a | b          # 并集: {1, 2, 3, 4, 5}
a & b          # 交集: {3}
a - b          # 差集: {1, 2}
a ^ b          # 对称差: {1, 2, 4, 5}
```

---

## 5. 控制流

### 5.1 条件语句

```python
# if-elif-else
age = 18

if age < 18:
    print("未成年")
elif age == 18:
    print("刚成年")
else:
    print("成年")

# 三元运算符
status = "成年" if age >= 18 else "未成年"

# 多条件判断
score = 85
if score >= 90:
    grade = 'A'
elif score >= 80:
    grade = 'B'
elif score >= 70:
    grade = 'C'
else:
    grade = 'D'

# 逻辑运算符
if age >= 18 and age <= 65:
    print("工作年龄")

if name == "Bob" or name == "Alice":
    print("欢迎")

if not is_active:
    print("未激活")
```

### 5.2 循环

#### for 循环

```python
# 遍历列表
fruits = ["apple", "banana", "cherry"]
for fruit in fruits:
    print(fruit)

# 使用 range
for i in range(5):          # 0, 1, 2, 3, 4
    print(i)

for i in range(1, 6):       # 1, 2, 3, 4, 5
    print(i)

for i in range(0, 10, 2):   # 0, 2, 4, 6, 8
    print(i)

# 遍历字典
person = {"name": "Alice", "age": 30}
for key, value in person.items():
    print(f"{key}: {value}")

# enumerate (获取索引)
for index, fruit in enumerate(fruits):
    print(f"{index}: {fruit}")

# 列表推导式
squares = [x**2 for x in range(10)]
```

#### while 循环

```python
# 基础 while 循环
count = 0
while count < 5:
    print(count)
    count += 1

# 无限循环（带 break）
while True:
    user_input = input("输入 'quit' 退出: ")
    if user_input == "quit":
        break
    print(f"你输入了: {user_input}")
```

#### 循环控制

```python
# break - 跳出循环
for i in range(10):
    if i == 5:
        break
    print(i)  # 0, 1, 2, 3, 4

# continue - 跳过本次迭代
for i in range(5):
    if i == 2:
        continue
    print(i)  # 0, 1, 3, 4

# else - 循环正常结束时执行
for i in range(5):
    print(i)
else:
    print("循环完成")  # 会执行

for i in range(5):
    if i == 3:
        break
    print(i)
else:
    print("循环完成")  # 不会执行（因为 break）
```

---

## 6. 函数

### 6.1 定义和调用

```python
# 基础函数
def greet():
    print("Hello, World!")

greet()  # 调用函数

# 带参数
def greet_person(name):
    print(f"Hello, {name}!")

greet_person("Alice")  # Hello, Alice!

# 带返回值
def add(a, b):
    return a + b

result = add(3, 5)  # 8

# 多返回值（元组）
def get_user_info():
    name = "Alice"
    age = 30
    return name, age

name, age = get_user_info()  # 解包
```

### 6.2 参数类型

```python
# 默认参数
def greet(name, greeting="Hello"):
    return f"{greeting}, {name}!"

print(greet("Alice"))              # Hello, Alice!
print(greet("Bob", "Hi"))          # Hi, Bob!

# 关键字参数
def create_user(name, age, city):
    return {"name": name, "age": age, "city": city}

user = create_user(name="Alice", city="Beijing", age=30)

# 可变参数 (*args)
def sum_all(*numbers):
    return sum(numbers)

print(sum_all(1, 2, 3))        # 6
print(sum_all(1, 2, 3, 4, 5))  # 15

# 关键字可变参数 (**kwargs)
def create_profile(**info):
    return info

profile = create_profile(name="Alice", age=30, city="Beijing")
# {'name': 'Alice', 'age': 30, 'city': 'Beijing'}

# 参数组合
def complex_func(a, b, c=3, *args, **kwargs):
    print(f"a={a}, b={b}, c={c}")
    print(f"args={args}")
    print(f"kwargs={kwargs}")

complex_func(1, 2, 3, 4, 5, x=10, y=20)
# a=1, b=2, c=3
# args=(4, 5)
# kwargs={'x': 10, 'y': 20}
```

### 6.3 Lambda 函数

```python
# 匿名函数
square = lambda x: x**2
print(square(5))  # 25

# 多参数
add = lambda x, y: x + y
print(add(3, 5))  # 8

# 常用于高阶函数
numbers = [1, 2, 3, 4, 5]
squared = list(map(lambda x: x**2, numbers))  # [1, 4, 9, 16, 25]
evens = list(filter(lambda x: x % 2 == 0, numbers))  # [2, 4]
```

### 6.4 装饰器

```python
# 基础装饰器
def my_decorator(func):
    def wrapper():
        print("Before function call")
        func()
        print("After function call")
    return wrapper

@my_decorator
def say_hello():
    print("Hello!")

say_hello()
# Before function call
# Hello!
# After function call

# 带参数的装饰器
def timing_decorator(func):
    import time
    def wrapper(*args, **kwargs):
        start = time.time()
        result = func(*args, **kwargs)
        end = time.time()
        print(f"{func.__name__} took {end - start:.2f}s")
        return result
    return wrapper

@timing_decorator
def slow_function():
    import time
    time.sleep(1)
    return "Done"

slow_function()  # slow_function took 1.00s
```

---

## 7. 面向对象

### 7.1 类和对象

```python
# 定义类
class Person:
    # 类属性
    species = "Homo sapiens"

    # 构造方法
    def __init__(self, name, age):
        self.name = name      # 实例属性
        self.age = age

    # 实例方法
    def greet(self):
        return f"Hi, I'm {self.name}"

    def __str__(self):
        return f"Person(name={self.name}, age={self.age})"

# 创建对象
person1 = Person("Alice", 30)
person2 = Person("Bob", 25)

print(person1.name)      # Alice
print(person1.greet())   # Hi, I'm Alice
print(person1)           # Person(name=Alice, age=30)
```

### 7.2 继承

```python
# 基类
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        pass

# 子类
class Dog(Animal):
    def speak(self):
        return f"{self.name} says Woof!"

class Cat(Animal):
    def speak(self):
        return f"{self.name} says Meow!"

# 使用
dog = Dog("Buddy")
cat = Cat("Whiskers")

print(dog.speak())  # Buddy says Woof!
print(cat.speak())  # Whiskers says Meow!
```

### 7.3 多态

```python
def make_animal_speak(animal):
    print(animal.speak())

# 同一接口，不同行为
make_animal_speak(dog)  # Buddy says Woof!
make_animal_speak(cat)  # Whiskers says Meow!
```

### 7.4 封装

```python
class BankAccount:
    def __init__(self, initial_balance):
        self.__balance = initial_balance  # 私有属性

    def deposit(self, amount):
        if amount > 0:
            self.__balance += amount

    def withdraw(self, amount):
        if 0 < amount <= self.__balance:
            self.__balance -= amount
            return True
        return False

    def get_balance(self):
        return self.__balance

# 使用
account = BankAccount(1000)
account.deposit(500)
account.withdraw(200)
print(account.get_balance())  # 1300
# print(account.__balance)    # AttributeError
```

### 7.5 特殊方法（魔术方法）

```python
class Vector:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    # 字符串表示
    def __str__(self):
        return f"Vector({self.x}, {self.y})"

    # 相加
    def __add__(self, other):
        return Vector(self.x + other.x, self.y + other.y)

    # 相等
    def __eq__(self, other):
        return self.x == other.x and self.y == other.y

    # 长度
    def __len__(self):
        return int((self.x**2 + self.y**2)**0.5)

v1 = Vector(3, 4)
v2 = Vector(1, 2)

print(v1)           # Vector(3, 4)
print(v1 + v2)      # Vector(4, 6)
print(len(v1))      # 5
```

---

## 8. 常用库

### 8.1 字符串操作 (string)

```python
import string

# 常量
string.ascii_letters      # 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ'
string.ascii_lowercase    # 'abcdefghijklmnopqrstuvwxyz'
string.digits             # '0123456789'
string.punctuation        # 标点符号

# 生成随机字符串
import random
chars = string.ascii_letters + string.digits
password = ''.join(random.choice(chars) for _ in range(10))
```

### 8.2 日期时间 (datetime)

```python
from datetime import datetime, timedelta

# 当前时间
now = datetime.now()
print(now)  # 2026-03-25 10:30:45.123456

# 格式化
formatted = now.strftime("%Y-%m-%d %H:%M:%S")
print(formatted)  # 2026-03-25 10:30:45

# 解析
parsed = datetime.strptime("2026-03-25", "%Y-%m-%d")

# 时间计算
tomorrow = now + timedelta(days=1)
one_week_ago = now - timedelta(weeks=1)

# 时间差
delta = datetime(2026, 12, 31) - now
print(delta.days)  # 剩余天数
```

### 8.3 文件操作 (pathlib)

```python
from pathlib import Path

# 创建路径
file_path = Path("docs/readme.txt")

# 检查存在
print(file_path.exists())  # False

# 创建目录
Path("docs").mkdir(exist_ok=True)

# 写入文件
file_path.write_text("Hello, World!")

# 读取文件
content = file_path.read_text()
print(content)  # Hello, World!

# 遍历目录
for file in Path(".").iterdir():
    print(file.name)

# 文件信息
print(file_path.stat().st_size)  # 文件大小
```

### 8.4 JSON 处理

```python
import json

# Python 对象转 JSON
data = {
    "name": "Alice",
    "age": 30,
    "skills": ["Python", "JavaScript"]
}

json_str = json.dumps(data, indent=2, ensure_ascii=False)
print(json_str)
"""
{
  "name": "Alice",
  "age": 30,
  "skills": ["Python", "JavaScript"]
}
"""

# JSON 转 Python 对象
parsed = json.loads(json_str)
print(parsed["name"])  # Alice

# 读写 JSON 文件
with open("data.json", "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2, ensure_ascii=False)

with open("data.json", "r", encoding="utf-8") as f:
    loaded = json.load(f)
```

### 8.5 HTTP 请求 (requests)

```python
import requests

# GET 请求
response = requests.get("https://api.github.com/users/python")
print(response.status_code)  # 200
print(response.json()["login"])  # python

# POST 请求
data = {"name": "Alice", "age": 30}
response = requests.post("https://httpbin.org/post", json=data)
print(response.json())

# 带参数
params = {"page": 1, "limit": 10}
response = requests.get("https://api.example.com/items", params=params)

# 带请求头
headers = {"Authorization": "Bearer your-token"}
response = requests.get("https://api.example.com/protected", headers=headers)
```

### 8.6 数据处理 (pandas)

```python
import pandas as pd

# 创建 DataFrame
data = {
    "name": ["Alice", "Bob", "Charlie"],
    "age": [30, 25, 35],
    "city": ["Beijing", "Shanghai", "Guangzhou"]
}
df = pd.DataFrame(data)

# 查看数据
print(df.head())        # 前 5 行
print(df.info())        # 数据信息
print(df.describe())    # 统计摘要

# 筛选
young = df[df["age"] < 30]  # age < 30 的行
beijing = df[df["city"] == "Beijing"]  # city == Beijing

# 排序
sorted_df = df.sort_values("age", ascending=False)

# 分组
grouped = df.groupby("city")["age"].mean()

# 读写 CSV
df.to_csv("data.csv", index=False)
df = pd.read_csv("data.csv")
```

---

## 9. 实战示例

### 9.1 To-Do List 应用

```python
# todo.py
import json
from pathlib import Path
from datetime import datetime

class TodoApp:
    def __init__(self):
        self.file = Path("todos.json")
        self.todos = self.load_todos()

    def load_todos(self):
        if self.file.exists():
            return json.loads(self.file.read_text())
        return []

    def save_todos(self):
        self.file.write_text(json.dumps(self.todos, indent=2))

    def add(self, task):
        self.todos.append({
            "id": len(self.todos) + 1,
            "task": task,
            "done": False,
            "created": datetime.now().isoformat()
        })
        self.save_todos()
        print(f"✓ 添加任务: {task}")

    def list(self):
        if not self.todos:
            print("没有任务")
            return

        for todo in self.todos:
            status = "✓" if todo["done"] else "○"
            print(f"{status} [{todo['id']}] {todo['task']}")

    def done(self, todo_id):
        for todo in self.todos:
            if todo["id"] == todo_id:
                todo["done"] = True
                self.save_todos()
                print(f"✓ 完成任务: {todo['task']}")
                return
        print(f"未找到 ID 为 {todo_id} 的任务")

    def delete(self, todo_id):
        self.todos = [t for t in self.todos if t["id"] != todo_id]
        self.save_todos()
        print(f"✗ 删除任务 {todo_id}")

# 使用
if __name__ == "__main__":
    app = TodoApp()
    app.add("学习 Python")
    app.add("写代码")
    app.list()
    app.done(1)
    app.list()
```

### 9.2 简单爬虫

```python
# scraper.py
import requests
from bs4 import BeautifulSoup
import json
from pathlib import Path

def scrape_quotes():
    url = "http://quotes.toscrape.com/"
    response = requests.get(url)
    soup = BeautifulSoup(response.text, "html.parser")

    quotes = []
    for quote in soup.find_all("div", class_="quote"):
        text = quote.find("span", class_="text").get_text()
        author = quote.find("small", class_="author").get_text()
        tags = [tag.get_text() for tag in quote.find_all("a", class_="tag")]

        quotes.append({
            "text": text,
            "author": author,
            "tags": tags
        })

    return quotes

def main():
    print("正在爬取名言...")
    quotes = scrape_quotes()

    # 保存结果
    Path("quotes.json").write_text(
        json.dumps(quotes, indent=2, ensure_ascii=False)
    )

    # 显示结果
    for i, quote in enumerate(quotes, 1):
        print(f"\n{i}. {quote['text']}")
        print(f"   — {quote['author']}")
        print(f"   标签: {', '.join(quote['tags'])}")

    print(f"\n✓ 共爬取 {len(quotes)} 条名言")

if __name__ == "__main__":
    main()
```

### 9.3 REST API 客户端

```python
# api_client.py
import requests
from typing import Dict, List, Optional

class APIClient:
    def __init__(self, base_url: str):
        self.base_url = base_url
        self.session = requests.Session()

    def get(self, endpoint: str, params: Optional[Dict] = None):
        """GET 请求"""
        url = f"{self.base_url}{endpoint}"
        response = self.session.get(url, params=params)
        response.raise_for_status()
        return response.json()

    def post(self, endpoint: str, data: Dict):
        """POST 请求"""
        url = f"{self.base_url}{endpoint}"
        response = self.session.post(url, json=data)
        response.raise_for_status()
        return response.json()

    def put(self, endpoint: str, data: Dict):
        """PUT 请求"""
        url = f"{self.base_url}{endpoint}"
        response = self.session.put(url, json=data)
        response.raise_for_status()
        return response.json()

    def delete(self, endpoint: str):
        """DELETE 请求"""
        url = f"{self.base_url}{endpoint}"
        response = self.session.delete(url)
        response.raise_for_status()
        return response.status_code == 204

# 使用示例
def main():
    client = APIClient("https://jsonplaceholder.typicode.com")

    # GET 请求
    posts = client.get("/posts", params={"_limit": 5})
    print(f"获取到 {len(posts)} 篇文章")

    # POST 请求
    new_post = {
        "title": "新文章",
        "body": "这是文章内容",
        "userId": 1
    }
    created = client.post("/posts", new_post)
    print(f"创建文章 ID: {created['id']}")

if __name__ == "__main__":
    main()
```

---

## 10. 最佳实践

### 10.1 代码风格 (PEP 8)

```python
# ✅ 推荐
def calculate_total(price, quantity):
    """计算总价"""
    return price * quantity

USER_NAME = "alice"  # 常量用大写

# ❌ 避免
def CalculateTotal(price,quantity):return price*quantity
```

### 10.2 错误处理

```python
# 基础 try-except
try:
    result = 10 / 0
except ZeroDivisionError:
    print("不能除以零")

# 捕获多个异常
try:
    file = open("nonexistent.txt")
except (FileNotFoundError, PermissionError) as e:
    print(f"错误: {e}")

# finally 块（始终执行）
try:
    file = open("data.txt", "r")
except FileNotFoundError:
    print("文件不存在")
finally:
    if 'file' in locals():
        file.close()

# 上下文管理器（推荐）
try:
    with open("data.txt", "r") as f:
        content = f.read()
except FileNotFoundError:
    print("文件不存在")
```

### 10.3 类型注解

```python
from typing import List, Dict, Optional

def greet(name: str) -> str:
    """向用户打招呼"""
    return f"Hello, {name}!"

def process_numbers(numbers: List[int]) -> Dict[str, float]:
    """处理数字列表"""
    return {
        "sum": sum(numbers),
        "avg": sum(numbers) / len(numbers)
    }

def find_user(user_id: int) -> Optional[Dict]:
    """查找用户（可能不存在）"""
    users = {1: {"name": "Alice"}}
    return users.get(user_id)

# 使用 mypy 进行类型检查
# mypy script.py
```

### 10.4 文档字符串

```python
def calculate_discount(price: float, discount_percent: float) -> float:
    """
    计算折扣后价格

    Args:
        price: 原价
        discount_percent: 折扣百分比（0-100）

    Returns:
        折扣后的价格

    Raises:
        ValueError: 如果折扣百分比不在有效范围内

    Examples:
        >>> calculate_discount(100, 20)
        80.0
    """
    if not 0 <= discount_percent <= 100:
        raise ValueError("折扣百分比必须在 0-100 之间")

    return price * (1 - discount_percent / 100)
```

---

## 11. 学习路线

### 第一周：基础语法
- [ ] 环境搭建
- [ ] 变量和数据类型
- [ ] 控制流（if、for、while）
- [ ] 函数基础
- [ ] 实践：写一个计算器

### 第二周：数据结构
- [ ] 列表、元组、字典、集合
- [ ] 列表推导式
- [ ] 字符串操作
- [ ] 实践：To-Do List 应用

### 第三周：面向对象
- [ ] 类和对象
- [ ] 继承和多态
- [ ] 特殊方法
- [ ] 实践：简单的游戏

### 第四周：文件操作和模块
- [ ] 文件读写
- [ ] JSON 处理
- [ ] 导入模块
- [ ] 虚拟环境
- [ ] 实践：日志分析工具

### 第二个月：进阶
- [ ] 装饰器
- [ ] 生成器和迭代器
- [ ] 异常处理
- [ ] 单元测试 (pytest)
- [ ] 实践：Web 爬虫

### 第三个月：实战项目
- [ ] Web API (FastAPI/Flask)
- [ ] 数据分析 (Pandas)
- [ ] 自动化脚本
- [ ] 实践：个人项目

---

## 📚 推荐资源

### 官方文档
- [Python 官方文档](https://docs.python.org/zh-cn/3/)
- [PEP 8 风格指南](https://peps.python.org/pep-0008/)

### 在线教程
- [廖雪峰 Python 教程](https://www.liaoxuefeng.com/wiki/1016959663602400)
- [Python for Beginners](https://www.python.org/about/gettingstarted)

### 练习平台
- [LeetCode](https://leetcode.cn/) - 算法练习
- [HackerRank](https://www.hackerrank.com/) - 编程挑战
- [Exercism](https://exercism.org/) - 代码练习

### 书籍推荐
- 《Python 编程：从入门到实践》
- 《流畅的 Python》
- 《Python Cookbook》

---

## 💡 下一步

掌握 Python 基础后，你可以：

1. **Web 开发**: 学习 Django、FastAPI、Flask
2. **数据分析**: 学习 Pandas、NumPy、Matplotlib
3. **人工智能**: 学习 TensorFlow、PyTorch
4. **自动化**: 学习 Selenium、PyAutoGUI
5. **爬虫开发**: 学习 BeautifulSoup、Scrapy

选择一个方向深入实践，通过项目巩固知识！

---

**最后更新**: 2026-03-25
**维护者**: Fly with AI Team

**Happy Coding! 🐍**
