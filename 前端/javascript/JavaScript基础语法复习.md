# JavaScript 基础语法学习和复习

## 📚 目录
1. [变量与数据类型](#变量与数据类型)
2. [运算符](#运算符)
3. [控制流程](#控制流程)
4. [函数](#函数)
5. [对象与数组](#对象与数组)
6. [ES6+ 新特性](#es6-新特性)
7. [异步编程](#异步编程)
8. [DOM 操作](#dom-操作)
9. [错误处理](#错误处理)
10. [最佳实践](#最佳实践)

---

## 变量与数据类型

### 变量声明
```javascript
// var - 函数作用域（不推荐）
var name = "张三";

// let - 块级作用域，可重新赋值
let age = 25;
age = 26;

// const - 块级作用域，不可重新赋值
const PI = 3.14159;
// PI = 3.14; // 错误：TypeError

// 对象和数组用 const 声明时，内容可修改
const person = { name: "李四" };
person.name = "王五"; // ✅ 正确
person = {}; // ❌ 错误
```

### 基本数据类型
```javascript
// String（字符串）
let str = "Hello";
let str2 = 'World';
let template = `Hello ${str}`; // 模板字符串

// Number（数字）
let integer = 42;
let float = 3.14;
let infinity = Infinity;
let notANumber = NaN;

// Boolean（布尔值）
let isTrue = true;
let isFalse = false;

// Undefined（未定义）
let undefinedVar;
console.log(undefinedVar); // undefined

// Null（空值）
let nullVar = null;

// Symbol（唯一标识符，ES6）
let sym = Symbol("description");

// BigInt（大整数，ES2020）
let bigNum = 9007199254740991n;
```

### 类型检查
```javascript
// typeof - 检查基本类型
typeof "hello" // "string"
typeof 42 // "number"
typeof true // "boolean"
typeof undefined // "undefined"
typeof null // "object" ⚠️ 历史遗留问题

// 检查 null
function isNull(value) {
    return value === null;
}

// 检查数组
Array.isArray([1, 2, 3]) // true

// instanceof - 检查对象类型
[] instanceof Array // true
{} instanceof Object // true
```

### 类型转换
```javascript
// 转字符串
String(123) // "123"
(123).toString() // "123"

// 转数字
Number("123") // 123
parseInt("123px") // 123
parseFloat("3.14") // 3.14

// 转布尔值
Boolean(0) // false
Boolean("") // false
Boolean(null) // false
Boolean(undefined) // false
Boolean(NaN) // false
// 其他都是 true

// 隐式转换
"5" - 1 // 4
"5" * 2 // 10
"5" + 1 // "51" ⚠️ 字符串拼接
```

---

## 运算符

### 算术运算符
```javascript
+  // 加法
-  // 减法
*  // 乘法
/  // 除法
%  // 取余
** // 幂运算 (ES6)

// 自增自减
let count = 0;
count++; // count = 1，先返回后自增
++count; // count = 2，先自增后返回
count--; // count = 1
--count; // count = 0
```

### 比较运算符
```javascript
==  // 相等（会进行类型转换）
=== // 严格相等（不转换类型）
!=  // 不等
!== // 严格不等
>   // 大于
<   // 小于
>=  // 大于等于
<=  // 小于等于

// ⚠️ 永远使用 === 而不是 ==
0 == false   // true
0 === false  // false
null == undefined  // true
null === undefined // false
```

### 逻辑运算符
```javascript
&& // 逻辑与（AND）
|| // 逻辑或（OR）
!  // 逻辑非（NOT）

// 短路求值
let a = true && "hello"; // "hello"
let b = false && "hello"; // false
let c = true || "hello"; // true
let d = false || "hello"; // "hello"

// 空值合并运算符 (ES2020)
let value = null ?? "default"; // "default"
let value2 = 0 ?? "default"; // 0（只有 null/undefined 才使用默认值）

// 可选链运算符 (ES2020)
let user = { address: { city: "北京" } };
let city = user?.address?.city; // "北京"
let zip = user?.address?.zip; // undefined
```

### 三元运算符
```javascript
// 条件 ? 真值 : 假值
let age = 20;
let status = age >= 18 ? "成年" : "未成年";

// 嵌套（不推荐）
let result = score > 90 ? "优秀" : score > 80 ? "良好" : "及格";
```

---

## 控制流程

### 条件语句
```javascript
// if...else
let score = 85;

if (score >= 90) {
    console.log("优秀");
} else if (score >= 80) {
    console.log("良好");
} else if (score >= 60) {
    console.log("及格");
} else {
    console.log("不及格");
}

// switch
let day = "星期一";
switch (day) {
    case "星期一":
    case "星期二":
        console.log("工作日");
        break;
    case "星期六":
    case "星期日":
        console.log("周末");
        break;
    default:
        console.log("未知");
}
```

### 循环
```javascript
// for 循环
for (let i = 0; i < 5; i++) {
    console.log(i);
}

// while 循环
let i = 0;
while (i < 5) {
    console.log(i);
    i++;
}

// do...while 循环（至少执行一次）
let j = 0;
do {
    console.log(j);
    j++;
} while (j < 5);

// for...of（遍历数组/可迭代对象）
const arr = [1, 2, 3];
for (const item of arr) {
    console.log(item);
}

// for...in（遍历对象属性）
const obj = { a: 1, b: 2, c: 3 };
for (const key in obj) {
    console.log(key, obj[key]);
}

// Array 方法遍历
arr.forEach((item, index) => {
    console.log(index, item);
});
```

### 跳转语句
```javascript
// break - 跳出循环
for (let i = 0; i < 10; i++) {
    if (i === 5) break;
    console.log(i); // 0-4
}

// continue - 跳过本次迭代
for (let i = 0; i < 5; i++) {
    if (i === 2) continue;
    console.log(i); // 0,1,3,4
}

// label - 标签跳转
outer: for (let i = 0; i < 3; i++) {
    for (let j = 0; j < 3; j++) {
        if (i === 1 && j === 1) break outer;
    }
}
```

---

## 函数

### 函数声明
```javascript
// 函数声明（会提升）
function greet(name) {
    return `Hello, ${name}!`;
}

// 函数表达式（不会提升）
const greet2 = function(name) {
    return `Hello, ${name}!`;
};

// 箭头函数 (ES6)
const greet3 = (name) => {
    return `Hello, ${name}!`;
};

// 简写
const greet4 = name => `Hello, ${name}!`;
const add = (a, b) => a + b;

// ⚠️ 箭头函数没有自己的 this
const obj = {
    value: 42,
    regular: function() { console.log(this.value); },
    arrow: () => { console.log(this.value); } // undefined
};
```

### 参数
```javascript
// 默认参数
function greet(name = "朋友") {
    console.log(`Hello, ${name}!`);
}

// 剩余参数
function sum(...numbers) {
    return numbers.reduce((a, b) => a + b, 0);
}
sum(1, 2, 3, 4); // 10

// 解构参数
function createUser({ name, age = 18 }) {
    return { name, age };
}
createUser({ name: "张三" }); // { name: "张三", age: 18 }
```

### 作用域与闭包
```javascript
// 作用域
let globalVar = "全局";

function outer() {
    let outerVar = "外部";

    function inner() {
        let innerVar = "内部";
        console.log(globalVar); // 可访问
        console.log(outerVar);  // 可访问
        console.log(innerVar);  // 可访问
    }

    inner();
}

// 闭包
function createCounter() {
    let count = 0;
    return {
        increment: () => ++count,
        decrement: () => --count,
        getCount: () => count
    };
}

const counter = createCounter();
console.log(counter.increment()); // 1
console.log(counter.increment()); // 2
console.log(counter.getCount());  // 2
```

### 高阶函数
```javascript
// 函数作为参数
function repeat(n, action) {
    for (let i = 0; i < n; i++) {
        action(i);
    }
}

repeat(3, console.log); // 0, 1, 2

// 函数作为返回值
function greaterThan(n) {
    return m => m > n;
}

let greaterThan10 = greaterThan(10);
console.log(greaterThan10(11)); // true
```

### 回调函数
```javascript
// 同步回调
function processData(data, callback) {
    const result = data.map(item => item * 2);
    callback(result);
}

processData([1, 2, 3], result => {
    console.log(result); // [2, 4, 6]
});
```

---

## 对象与数组

### 对象
```javascript
// 对象字面量
const person = {
    name: "张三",
    age: 25,
    greet() {
        return `我是${this.name}`;
    }
};

// 访问属性
person.name;        // 点表示法
person["age"];      // 方括号表示法（可计算）

// 添加/删除属性
person.email = "zhang@example.com";
delete person.age;

// 对象方法
Object.keys(person);        // ["name", "greet", "email"]
Object.values(person);      // ["张三", ƒ, "zhang@example.com"]
Object.entries(person);     // [["name","张三"], ...]
Object.assign({}, person);  // 对象拷贝

// 对象解构
const { name, age } = person;
const { name: userName, age: userAge = 18 } = person;

// 属性简写
const name = "李四";
const age = 30;
const user = { name, age }; // { name: "李四", age: 30 }

// 计算属性名
const key = "dynamic";
const obj = {
    [key]: "value",
    [`prefix_${key}`]: "computed"
};
```

### 数组
```javascript
// 创建数组
const arr1 = [1, 2, 3];
const arr2 = new Array(1, 2, 3);
const arr3 = Array.of(1, 2, 3);

// 访问元素
arr[0]; // 第一个元素
arr[arr.length - 1]; // 最后一个元素

// 添加/删除元素
arr.push(4);      // 末尾添加
arr.pop();        // 末尾删除
arr.unshift(0);   // 开头添加
arr.shift();      // 开头删除

// 数组方法（不改变原数组）
arr.map(x => x * 2);     // 映射
arr.filter(x => x > 1);  // 过滤
arr.find(x => x > 1);    // 查找第一个
arr.findIndex(x => x > 1); // 查找索引
arr.every(x => x > 0);   // 是否全部满足
arr.some(x => x > 2);    // 是否有满足的
arr.includes(2);         // 是否包含
arr.indexOf(2);          // 查找索引
arr.join(",");           // 转字符串
arr.slice(1, 3);         // 切片
arr.concat([4, 5]);      // 合并
arr.reduce((acc, x) => acc + x, 0); // 归约

// 数组方法（改变原数组）
arr.splice(1, 2, "a");   // 删除/插入
arr.sort((a, b) => a - b); // 排序
arr.reverse();           // 反转
arr.fill(0);             // 填充

// 数组解构
const [first, second, ...rest] = arr;

// 数组展开
const newArr = [...arr, 4, 5];
```

---

## ES6+ 新特性

### let 和 const
```javascript
// 块级作用域
{
    var varVar = "var";
    let letVar = "let";
    const constVar = "const";
}
console.log(varVar);  // "var" ✅
console.log(letVar);  // ❌ ReferenceError
console.log(constVar); // ❌ ReferenceError

// 暂时性死区（TDZ）
console.log(x); // undefined
var x = 1;

console.log(y); // ❌ ReferenceError
let y = 2;
```

### 模板字符串
```javascript
const name = "张三";
const age = 25;

// 基本用法
const message = `我是${name}，今年${age}岁`;

// 多行字符串
const html = `
    <div>
        <h1>${name}</h1>
        <p>年龄：${age}</p>
    </div>
`;

// 表达式
const result = `1 + 1 = ${1 + 1}`; // "1 + 1 = 2"
```

### 解构赋值
```javascript
// 数组解构
const [a, b, c] = [1, 2, 3];
const [first, , third] = [1, 2, 3]; // 跳过
const [x, y, ...rest] = [1, 2, 3, 4, 5]; // rest = [3, 4, 5]

// 对象解构
const { name, age } = { name: "张三", age: 25 };
const { name: userName, age: userAge = 18 } = person;

// 函数参数解构
function greet({ name, age = 18 }) {
    console.log(`${name}, ${age}岁`);
}

// 嵌套解构
const user = {
    info: {
        name: "张三",
        address: {
            city: "北京"
        }
    }
};
const { info: { name, address: { city } } } = user;
```

### 展开运算符
```javascript
// 数组展开
const arr1 = [1, 2, 3];
const arr2 = [...arr1, 4, 5]; // [1, 2, 3, 4, 5]

// 对象展开
const obj1 = { a: 1, b: 2 };
const obj2 = { ...obj1, c: 3 }; // { a: 1, b: 2, c: 3 }

// 函数调用
const numbers = [1, 2, 3];
Math.max(...numbers); // 3
```

### 箭头函数
```javascript
// 语法
const func1 = () => {};
const func2 = x => x * 2;
const func3 = (x, y) => x + y;
const func4 = (x, y) => {
    return x + y;
};

// ⚠️ this 绑定
const obj = {
    value: 42,
    regular: function() {
        setTimeout(function() {
            console.log(this.value); // undefined
        }, 100);
    },
    arrow: function() {
        setTimeout(() => {
            console.log(this.value); // 42
        }, 100);
    }
};
```

### 类
```javascript
class Person {
    // 构造函数
    constructor(name, age) {
        this.name = name;
        this.age = age;
    }

    // 实例方法
    greet() {
        return `我是${this.name}`;
    }

    // 静态方法
    static createAnonymous() {
        return new Person("匿名", 0);
    }

    // Getter/Setter
    get info() {
        return `${this.name}, ${this.age}岁`;
    }
    set info(value) {
        const [name, age] = value.split(", ");
        this.name = name;
        this.age = parseInt(age);
    }
}

// 继承
class Student extends Person {
    constructor(name, age, grade) {
        super(name, age); // 调用父类构造函数
        this.grade = grade;
    }

    study() {
        return `${this.name}正在学习`;
    }
}
```

### 模块
```javascript
// 导出
// math.js
export const PI = 3.14159;
export function add(a, b) {
    return a + b;
}
export default class Calculator {
    // ...
}

// 导入
import Calculator, { PI, add } from "./math.js";
import * as Math from "./math.js";
```

### Promise
```javascript
// 创建 Promise
const promise = new Promise((resolve, reject) => {
    // 异步操作
    setTimeout(() => {
        const success = true;
        if (success) {
            resolve("操作成功");
        } else {
            reject("操作失败");
        }
    }, 1000);
});

// 使用 Promise
promise
    .then(result => console.log(result))
    .catch(error => console.error(error))
    .finally(() => console.log("完成"));

// Promise 链
promise
    .then(result => result.toUpperCase())
    .then(result => console.log(result))
    .catch(error => console.error(error));

// Promise.all
Promise.all([promise1, promise2, promise3])
    .then(results => console.log(results));

// Promise.race
Promise.race([promise1, promise2])
    .then(result => console.log(result));
```

---

## 异步编程

### 回调函数
```javascript
function fetchData(callback) {
    setTimeout(() => {
        const data = { id: 1, name: "张三" };
        callback(data);
    }, 1000);
}

fetchData(data => {
    console.log(data);
});
```

### Promise
```javascript
// 创建 Promise
function fetchUser() {
    return new Promise((resolve, reject) => {
        setTimeout(() => {
            const success = true;
            if (success) {
                resolve({ id: 1, name: "张三" });
            } else {
                reject(new Error("获取失败"));
            }
        }, 1000);
    });
}

// 使用 Promise
fetchUser()
    .then(user => console.log(user))
    .catch(error => console.error(error));
```

### async/await (ES2017)
```javascript
// async 函数返回 Promise
async function getUser() {
    return { id: 1, name: "张三" };
}

// await 等待 Promise
async function fetchAndProcess() {
    try {
        const user = await fetchUser();
        console.log(user);
    } catch (error) {
        console.error(error);
    }
}

// 并行执行
async function fetchMultiple() {
    const [user1, user2] = await Promise.all([
        fetchUser(1),
        fetchUser(2)
    ]);
    return { user1, user2 };
}
```

### Fetch API
```javascript
// GET 请求
fetch("https://api.example.com/users")
    .then(response => response.json())
    .then(data => console.log(data))
    .catch(error => console.error(error));

// POST 请求
fetch("https://api.example.com/users", {
    method: "POST",
    headers: {
        "Content-Type": "application/json"
    },
    body: JSON.stringify({ name: "张三", age: 25 })
})
    .then(response => response.json())
    .then(data => console.log(data));

// async/await 版本
async function createUser(userData) {
    try {
        const response = await fetch("https://api.example.com/users", {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify(userData)
        });
        const data = await response.json();
        return data;
    } catch (error) {
        console.error(error);
    }
}
```

---

## DOM 操作

### 选择元素
```javascript
// 单个元素
document.getElementById("myId");
document.querySelector(".myClass");
document.querySelector("div > p");

// 多个元素
document.querySelectorAll(".myClass"); // NodeList
document.getElementsByClassName("myClass"); // HTMLCollection
document.getElementsByTagName("div"); // HTMLCollection
```

### 修改内容
```javascript
const element = document.querySelector("#myElement");

// 文本内容
element.textContent = "新文本";
element.innerText = "新文本"; // 考虑样式

// HTML 内容
element.innerHTML = "<strong>加粗文本</strong>";

// 属性
element.setAttribute("class", "new-class");
element.getAttribute("class");
element.hasAttribute("class");
element.removeAttribute("class");

// 样式
element.style.color = "red";
element.style.backgroundColor = "#f0f0f0";
```

### 创建和删除元素
```javascript
// 创建元素
const div = document.createElement("div");
div.textContent = "新元素";
div.className = "my-class";

// 添加元素
document.body.appendChild(div);
parentElement.insertBefore(div, referenceElement);

// 删除元素
parentElement.removeChild(div);
div.remove(); // 直接删除自身

// 替换元素
parentElement.replaceChild(newElement, oldElement);
```

### 事件处理
```javascript
const button = document.querySelector("button");

// 添加事件监听
button.addEventListener("click", function(event) {
    console.log("按钮被点击");
    console.log(event.target); // 触发事件的元素
});

// 箭头函数（⚠️ this 不同）
button.addEventListener("click", (event) => {
    console.log(event.target);
});

// 事件委托
document.addEventListener("click", function(event) {
    if (event.target.matches(".button")) {
        console.log("按钮被点击");
    }
});

// 移除事件监听
function handleClick(event) {
    console.log("点击");
}
button.addEventListener("click", handleClick);
button.removeEventListener("click", handleClick);

// 阻止默认行为
link.addEventListener("click", function(event) {
    event.preventDefault();
});

// 阻止事件冒泡
child.addEventListener("click", function(event) {
    event.stopPropagation();
});
```

### 常用事件
```javascript
// 鼠标事件
click
dblclick
mousedown
mouseup
mouseover
mouseout
mouseenter
mouseleave
mousemove

// 键盘事件
keydown
keyup
keypress

// 表单事件
submit
input
change
focus
blur

// 文档事件
DOMContentLoaded // DOM 加载完成
load // 所有资源加载完成
```

---

## 错误处理

### try...catch
```javascript
try {
    // 可能出错的代码
    const data = JSON.parse(invalidJSON);
} catch (error) {
    console.error("发生错误:", error.message);
} finally {
    console.log("总是执行");
}
```

### 抛出错误
```javascript
// 抛出内置错误
throw new Error("发生错误");
throw new TypeError("类型错误");
throw new ReferenceError("引用错误");

// 抛出自定义错误
class CustomError extends Error {
    constructor(message) {
        super(message);
        this.name = "CustomError";
    }
}

throw new CustomError("自定义错误");
```

### 错误处理最佳实践
```javascript
// 验证输入
function divide(a, b) {
    if (typeof a !== "number" || typeof b !== "number") {
        throw new TypeError("参数必须是数字");
    }
    if (b === 0) {
        throw new Error("除数不能为零");
    }
    return a / b;
}

// 使用 try...catch
try {
    const result = divide(10, 2);
    console.log(result);
} catch (error) {
    if (error instanceof TypeError) {
        console.error("类型错误:", error.message);
    } else {
        console.error("错误:", error.message);
    }
}
```

---

## 最佳实践

### 代码风格
```javascript
// ✅ 好的实践
const userName = "张三"; // camelCase
const MAX_COUNT = 100;   // 常量用 UPPER_SNAKE_CASE

function calculateTotal(price, quantity) { // camelCase
    return price * quantity;
}

class UserManager { // PascalCase
    constructor() {}
}

// ❌ 避免
var x = 1; // 使用 let/const
function f() {} // 使用有意义的名称
```

### 变量声明
```javascript
// ✅ 优先使用 const
const API_URL = "https://api.example.com";

// 需要重新赋值时使用 let
let count = 0;
count++;

// ❌ 避免 var
var oldStyle = "过时";
```

### 函数设计
```javascript
// ✅ 单一职责
function calculateTotal(price, quantity) {
    return price * quantity;
}

function formatPrice(price) {
    return `¥${price.toFixed(2)}`;
}

// ❌ 避免过长函数
function doEverything() {
    // 做太多事情...
}
```

### 错误处理
```javascript
// ✅ 总是处理可能的错误
async function fetchData() {
    try {
        const response = await fetch(url);
        if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
        }
        return await response.json();
    } catch (error) {
        console.error("获取数据失败:", error);
        throw error; // 重新抛出让调用者处理
    }
}
```

### 性能优化
```javascript
// ✅ 避免全局变量
// ❌ const global = "bad";

// ✅ 避免在循环中创建函数
// ❌ for (let i = 0; i < 1000; i++) { setTimeout(() => {}, 100); }
// ✅ function handler() {} for (let i = 0; i < 1000; i++) { setTimeout(handler, 100); }

// ✅ 使用数组方法而不是循环
const result = arr.map(x => x * 2).filter(x => x > 10);

// ✅ 防抖和节流
function debounce(func, wait) {
    let timeout;
    return function(...args) {
        clearTimeout(timeout);
        timeout = setTimeout(() => func.apply(this, args), wait);
    };
}
```

### 安全性
```javascript
// ✅ 验证输入
function sanitizeInput(input) {
    return input.replace(/<script[^>]*?>.*?<\/script>/gi, "");
}

// ✅ 避免innerHTML（XSS 风险）
// ❌ element.innerHTML = userInput;
// ✅ element.textContent = userInput;

// ✅ 使用 CSP（内容安全策略）
// <meta http-equiv="Content-Security-Policy" content="default-src 'self'">
```

---

## 📝 学习建议

### 初学者
1. 先掌握变量、数据类型、基本运算
2. 理解函数和作用域
3. 学习对象和数组操作
4. 掌握 DOM 基础操作

### 进阶
1. 深入理解异步编程
2. 掌握 ES6+ 新特性
3. 学习模块化开发
4. 理解错误处理和调试

### 实践项目
1. 待办事项列表
2. 计算器
3. 天气应用
4. 简单的博客系统

### 资源推荐
- MDN Web Docs
- JavaScript.info
- You Don't Know JS (book series)
- ECMAScript 规范

---

**最后更新**: 2026-03-22
**版本**: 1.0
