# JavaScript 算法练习题总结

**日期**: 2026-03-22
**难度**: 入门 → 进阶

---

## 📋 目录
1. [数组操作](#数组操作)
2. [字符串处理](#字符串处理)
3. [数学计算](#数学计算)
4. [对象操作](#对象操作)
5. [搜索与排序](#搜索与排序)
6. [动态规划入门](#动态规划入门)
7. [递归与回溯](#递归与回溯)
8. [综合练习](#综合练习)

---

## 数组操作

### 1. 数组求和
```javascript
// 方法1: reduce
function sum(arr) {
    return arr.reduce((acc, num) => acc + num, 0);
}

// 方法2: 循环
function sum2(arr) {
    let total = 0;
    for (let num of arr) {
        total += num;
    }
    return total;
}

// 测试
console.log(sum([1, 2, 3, 4, 5])); // 15
```

### 2. 数组去重
```javascript
// 方法1: Set
function unique(arr) {
    return [...new Set(arr)];
}

// 方法2: filter + indexOf
function unique2(arr) {
    return arr.filter((item, index) => arr.indexOf(item) === index);
}

// 方法3: reduce
function unique3(arr) {
    return arr.reduce((acc, item) => {
        return acc.includes(item) ? acc : [...acc, item];
    }, []);
}

// 测试
console.log(unique([1, 2, 2, 3, 3, 3, 4])); // [1, 2, 3, 4]
```

### 3. 数组扁平化
```javascript
// 方法1: flat()
function flatten(arr) {
    return arr.flat(Infinity);
}

// 方法2: 递归
function flatten2(arr) {
    let result = [];
    for (let item of arr) {
        if (Array.isArray(item)) {
            result = result.concat(flatten2(item));
        } else {
            result.push(item);
        }
    }
    return result;
}

// 方法3: reduce
function flatten3(arr) {
    return arr.reduce((acc, item) => {
        return acc.concat(Array.isArray(item) ? flatten3(item) : item);
    }, []);
}

// 测试
console.log(flatten([1, [2, [3, [4, 5]]]])); // [1, 2, 3, 4, 5]
```

### 4. 数组最大值/最小值
```javascript
// 方法1: Math.max/min + spread
function getMax(arr) {
    return Math.max(...arr);
}

// 方法2: reduce
function getMax2(arr) {
    return arr.reduce((max, num) => num > max ? num : max, arr[0]);
}

// 方法3: 排序
function getMax3(arr) {
    return arr.sort((a, b) => b - a)[0];
}

// 测试
console.log(getMax([1, 5, 3, 9, 2])); // 9
```

### 5. 数组排序
```javascript
// 冒泡排序
function bubbleSort(arr) {
    const len = arr.length;
    for (let i = 0; i < len - 1; i++) {
        for (let j = 0; j < len - 1 - i; j++) {
            if (arr[j] > arr[j + 1]) {
                [arr[j], arr[j + 1]] = [arr[j + 1], arr[j]];
            }
        }
    }
    return arr;
}

// 快速排序
function quickSort(arr) {
    if (arr.length <= 1) return arr;

    const pivot = arr[0];
    const left = arr.filter(x => x < pivot);
    const middle = arr.filter(x => x === pivot);
    const right = arr.filter(x => x > pivot);

    return [...quickSort(left), ...middle, ...quickSort(right)];
}

// 测试
console.log(bubbleSort([64, 34, 25, 12, 22, 11, 90]));
// [11, 12, 22, 25, 34, 64, 90]
console.log(quickSort([3, 6, 8, 10, 1, 2, 1]));
// [1, 1, 2, 3, 6, 8, 10]
```

---

## 字符串处理

### 1. 反转字符串
```javascript
// 方法1: 内置方法
function reverse(str) {
    return str.split('').reverse().join('');
}

// 方法2: 循环
function reverse2(str) {
    let result = '';
    for (let i = str.length - 1; i >= 0; i--) {
        result += str[i];
    }
    return result;
}

// 方法3: 递归
function reverse3(str) {
    return str === '' ? '' : reverse3(str.substr(1)) + str[0];
}

// 测试
console.log(reverse('hello')); // 'olleh'
```

### 2. 回文字符串
```javascript
// 方法1: 反转比较
function isPalindrome(str) {
    const reversed = str.split('').reverse().join('');
    return str === reversed;
}

// 方法2: 双指针
function isPalindrome2(str) {
    let left = 0;
    let right = str.length - 1;

    while (left < right) {
        if (str[left] !== str[right]) {
            return false;
        }
        left++;
        right--;
    }
    return true;
}

// 测试
console.log(isPalindrome('racecar')); // true
console.log(isPalindrome('hello')); // false
```

### 3. 字符串中出现最多的字符
```javascript
function maxChar(str) {
    const charMap = {};
    let max = 0;
    let maxChar = '';

    // 统计字符频率
    for (let char of str) {
        charMap[char] = charMap[char] + 1 || 1;
    }

    // 找出最大频率
    for (let char in charMap) {
        if (charMap[char] > max) {
            max = charMap[char];
            maxChar = char;
        }
    }

    return { char: maxChar, count: max };
}

// 测试
console.log(maxChar('hello world')); // { char: 'l', count: 3 }
```

### 4. 字符串去空格
```javascript
// 去除所有空格
function removeSpaces(str) {
    return str.replace(/\s+/g, '');
}

// 去除首尾空格
function trimSpaces(str) {
    return str.trim();
}

// 测试
console.log(removeSpaces('hello   world')); // 'helloworld'
console.log(trimSpaces('  hello  ')); // 'hello'
```

### 5. 驼峰命名转换
```javascript
// 下划线转驼峰
function toCamelCase(str) {
    return str.replace(/_([a-z])/g, (_, letter) => letter.toUpperCase());
}

// 驼峰转下划线
function toSnakeCase(str) {
    return str.replace(/([A-Z])/g, '_$1').toLowerCase();
}

// 测试
console.log(toCamelCase('hello_world')); // 'helloWorld'
console.log(toSnakeCase('helloWorld')); // 'hello_world'
```

---

## 数学计算

### 1. 阶乘
```javascript
// 循环
function factorial(n) {
    if (n < 0) return -1;
    if (n === 0) return 1;

    let result = 1;
    for (let i = 1; i <= n; i++) {
        result *= i;
    }
    return result;
}

// 递归
function factorial2(n) {
    if (n < 0) return -1;
    if (n === 0) return 1;
    return n * factorial2(n - 1);
}

// 测试
console.log(factorial(5)); // 120
```

### 2. 斐波那契数列
```javascript
// 循环
function fibonacci(n) {
    if (n <= 1) return n;

    let prev = 0, curr = 1;
    for (let i = 2; i <= n; i++) {
        [prev, curr] = [curr, prev + curr];
    }
    return curr;
}

// 递归
function fibonacci2(n) {
    if (n <= 1) return n;
    return fibonacci2(n - 1) + fibonacci2(n - 2);
}

// 动态规划（优化）
function fibonacci3(n) {
    const dp = [0, 1];
    for (let i = 2; i <= n; i++) {
        dp[i] = dp[i - 1] + dp[i - 2];
    }
    return dp[n];
}

// 测试
console.log(fibonacci(10)); // 55
// 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55
```

### 3. 最大公约数
```javascript
// 辗转相除法
function gcd(a, b) {
    while (b !== 0) {
        [a, b] = [b, a % b];
    }
    return a;
}

// 递归
function gcd2(a, b) {
    return b === 0 ? a : gcd2(b, a % b);
}

// 测试
console.log(gcd(48, 18)); // 6
```

### 4. 判断素数
```javascript
function isPrime(n) {
    if (n < 2) return false;
    if (n === 2) return true;
    if (n % 2 === 0) return false;

    for (let i = 3; i <= Math.sqrt(n); i += 2) {
        if (n % i === 0) return false;
    }
    return true;
}

// 测试
console.log(isPrime(17)); // true
console.log(isPrime(15)); // false
```

### 5. 水仙花数
```javascript
function isNarcissistic(n) {
    const str = n.toString();
    const len = str.length;
    let sum = 0;

    for (let digit of str) {
        sum += Math.pow(parseInt(digit), len);
    }

    return sum === n;
}

// 测试
console.log(isNarcissistic(153)); // true (1³ + 5³ + 3³ = 153)
console.log(isNarcissistic(1634)); // true (1⁴ + 6⁴ + 3⁴ + 4⁴ = 1634)
```

---

## 对象操作

### 1. 深拷贝
```javascript
// 方法1: JSON
function deepClone(obj) {
    return JSON.parse(JSON.stringify(obj));
}

// 方法2: 递归
function deepClone2(obj) {
    if (obj === null || typeof obj !== 'object') {
        return obj;
    }

    if (Array.isArray(obj)) {
        return obj.map(item => deepClone2(item));
    }

    const cloned = {};
    for (let key in obj) {
        if (obj.hasOwnProperty(key)) {
            cloned[key] = deepClone2(obj[key]);
        }
    }
    return cloned;
}

// 测试
const original = { a: 1, b: { c: 2 } };
const cloned = deepClone(original);
cloned.b.c = 3;
console.log(original.b.c); // 2
```

### 2. 对象合并
```javascript
// 方法1: Object.assign
function merge(obj1, obj2) {
    return Object.assign({}, obj1, obj2);
}

// 方法2: spread operator
function merge2(obj1, obj2) {
    return { ...obj1, ...obj2 };
}

// 深度合并
function deepMerge(obj1, obj2) {
    const result = { ...obj1 };

    for (let key in obj2) {
        if (obj2.hasOwnProperty(key)) {
            if (typeof obj2[key] === 'object' && obj2[key] !== null) {
                result[key] = deepMerge(obj1[key] || {}, obj2[key]);
            } else {
                result[key] = obj2[key];
            }
        }
    }

    return result;
}

// 测试
console.log(merge({ a: 1 }, { b: 2 })); // { a: 1, b: 2 }
```

### 3. 对象键值转换
```javascript
// 键值对调
function swapObj(obj) {
    return Object.entries(obj).reduce((acc, [key, value]) => {
        acc[value] = key;
        return acc;
    }, {});
}

// 测试
console.log(swapObj({ a: 1, b: 2 })); // { 1: 'a', 2: 'b' }
```

### 4. 计算对象深度
```javascript
function getObjectDepth(obj) {
    if (typeof obj !== 'object' || obj === null) {
        return 0;
    }

    let maxDepth = 0;
    for (let key in obj) {
        if (obj.hasOwnProperty(key)) {
            const depth = getObjectDepth(obj[key]);
            maxDepth = Math.max(maxDepth, depth);
        }
    }

    return maxDepth + 1;
}

// 测试
console.log(getObjectDepth({ a: 1 })); // 1
console.log(getObjectDepth({ a: { b: { c: 1 } } })); // 3
```

---

## 搜索与排序

### 1. 二分查找
```javascript
function binarySearch(arr, target) {
    let left = 0;
    let right = arr.length - 1;

    while (left <= right) {
        const mid = Math.floor((left + right) / 2);

        if (arr[mid] === target) {
            return mid;
        } else if (arr[mid] < target) {
            left = mid + 1;
        } else {
            right = mid - 1;
        }
    }

    return -1; // 未找到
}

// 测试
console.log(binarySearch([1, 3, 5, 7, 9], 7)); // 3
console.log(binarySearch([1, 3, 5, 7, 9], 4)); // -1
```

### 2. 线性查找
```javascript
function linearSearch(arr, target) {
    for (let i = 0; i < arr.length; i++) {
        if (arr[i] === target) {
            return i;
        }
    }
    return -1;
}

// 查找多个元素
function findAll(arr, target) {
    const result = [];
    for (let i = 0; i < arr.length; i++) {
        if (arr[i] === target) {
            result.push(i);
        }
    }
    return result;
}

// 测试
console.log(linearSearch([1, 5, 3, 5, 7], 5)); // 1
console.log(findAll([1, 5, 3, 5, 7], 5)); // [1, 3]
```

### 3. 选择排序
```javascript
function selectionSort(arr) {
    const len = arr.length;

    for (let i = 0; i < len - 1; i++) {
        let minIndex = i;

        for (let j = i + 1; j < len; j++) {
            if (arr[j] < arr[minIndex]) {
                minIndex = j;
            }
        }

        if (minIndex !== i) {
            [arr[i], arr[minIndex]] = [arr[minIndex], arr[i]];
        }
    }

    return arr;
}

// 测试
console.log(selectionSort([64, 25, 12, 22, 11]));
// [11, 12, 22, 25, 64]
```

### 4. 插入排序
```javascript
function insertionSort(arr) {
    const len = arr.length;

    for (let i = 1; i < len; i++) {
        const key = arr[i];
        let j = i - 1;

        while (j >= 0 && arr[j] > key) {
            arr[j + 1] = arr[j];
            j--;
        }

        arr[j + 1] = key;
    }

    return arr;
}

// 测试
console.log(insertionSort([12, 11, 13, 5, 6]));
// [5, 6, 11, 12, 13]
```

---

## 动态规划入门

### 1. 爬楼梯问题
```javascript
// 假设你可以爬1或2个台阶，爬到n阶有多少种方法
function climbStairs(n) {
    if (n <= 2) return n;

    let dp = [0, 1, 2];
    for (let i = 3; i <= n; i++) {
        dp[i] = dp[i - 1] + dp[i - 2];
    }

    return dp[n];
}

// 优化空间
function climbStairs2(n) {
    if (n <= 2) return n;

    let prev = 1, curr = 2;
    for (let i = 3; i <= n; i++) {
        [prev, curr] = [curr, prev + curr];
    }

    return curr;
}

// 测试
console.log(climbStairs(5)); // 8
```

### 2. 零钱兑换
```javascript
// 给定不同面额硬币和总金额，计算可以凑成总金额的硬币组合数
function coinChange(coins, amount) {
    const dp = new Array(amount + 1).fill(0);
    dp[0] = 1;

    for (let coin of coins) {
        for (let i = coin; i <= amount; i++) {
            dp[i] += dp[i - coin];
        }
    }

    return dp[amount];
}

// 测试
console.log(coinChange([1, 2, 5], 5)); // 4
// 解释: 5=5, 5=2+2+1, 5=2+1+1+1, 5=1+1+1+1+1
```

### 3. 最长递增子序列
```javascript
function lengthOfLIS(nums) {
    if (nums.length === 0) return 0;

    const dp = new Array(nums.length).fill(1);

    for (let i = 1; i < nums.length; i++) {
        for (let j = 0; j < i; j++) {
            if (nums[i] > nums[j]) {
                dp[i] = Math.max(dp[i], dp[j] + 1);
            }
        }
    }

    return Math.max(...dp);
}

// 测试
console.log(lengthOfLIS([10, 9, 2, 5, 3, 7, 101, 18])); // 4
// 最长递增子序列: [2, 3, 7, 101]
```

---

## 递归与回溯

### 1. 汉诺塔问题
```javascript
function hanoi(n, from, to, aux) {
    if (n === 1) {
        console.log(`移动盘子 1 从 ${from} 到 ${to}`);
        return;
    }

    hanoi(n - 1, from, aux, to);
    console.log(`移动盘子 ${n} 从 ${from} 到 ${to}`);
    hanoi(n - 1, aux, to, from);
}

// 测试
hanoi(3, 'A', 'C', 'B');
```

### 2. 全排列
```javascript
function permute(nums) {
    const result = [];

    function backtrack(start) {
        if (start === nums.length) {
            result.push([...nums]);
            return;
        }

        for (let i = start; i < nums.length; i++) {
            [nums[start], nums[i]] = [nums[i], nums[start]];
            backtrack(start + 1);
            [nums[start], nums[i]] = [nums[i], nums[start]];
        }
    }

    backtrack(0);
    return result;
}

// 测试
console.log(permute([1, 2, 3]));
// [[1,2,3],[1,3,2],[2,1,3],[2,3,1],[3,2,1],[3,1,2]]
```

### 3. 组合求和
```javascript
function combinationSum(candidates, target) {
    const result = [];

    function backtrack(start, current, sum) {
        if (sum === target) {
            result.push([...current]);
            return;
        }

        if (sum > target) return;

        for (let i = start; i < candidates.length; i++) {
            current.push(candidates[i]);
            backtrack(i, current, sum + candidates[i]);
            current.pop();
        }
    }

    backtrack(0, [], 0);
    return result;
}

// 测试
console.log(combinationSum([2, 3, 6, 7], 7));
// [[2,2,3],[7]]
```

---

## 综合练习

### 1. 两数之和
```javascript
// 方法1: 暴力法
function twoSum(nums, target) {
    for (let i = 0; i < nums.length; i++) {
        for (let j = i + 1; j < nums.length; j++) {
            if (nums[i] + nums[j] === target) {
                return [i, j];
            }
        }
    }
    return [];
}

// 方法2: Hash Map
function twoSum2(nums, target) {
    const map = new Map();

    for (let i = 0; i < nums.length; i++) {
        const complement = target - nums[i];
        if (map.has(complement)) {
            return [map.get(complement), i];
        }
        map.set(nums[i], i);
    }

    return [];
}

// 测试
console.log(twoSum2([2, 7, 11, 15], 9)); // [0, 1]
```

### 2. 有效括号
```javascript
function isValid(s) {
    const stack = [];
    const pairs = {
        ')': '(',
        ']': '[',
        '}': '{'
    };

    for (let char of s) {
        if (pairs[char]) {
            if (stack.pop() !== pairs[char]) {
                return false;
            }
        } else {
            stack.push(char);
        }
    }

    return stack.length === 0;
}

// 测试
console.log(isValid('()')); // true
console.log(isValid('()[]{}')); // true
console.log(isValid('(]')); // false
console.log(isValid('([)]')); // false
```

### 3. 最长无重复子串
```javascript
function lengthOfLongestSubstring(s) {
    const map = new Map();
    let left = 0;
    let maxLen = 0;

    for (let right = 0; right < s.length; right++) {
        if (map.has(s[right])) {
            left = Math.max(left, map.get(s[right]) + 1);
        }
        map.set(s[right], right);
        maxLen = Math.max(maxLen, right - left + 1);
    }

    return maxLen;
}

// 测试
console.log(lengthOfLongestSubstring('abcabcbb')); // 3 ("abc")
console.log(lengthOfLongestSubstring('bbbbb')); // 1 ("b")
console.log(lengthOfLongestSubstring('pwwkew')); // 3 ("wke")
```

### 4. 链表反转（模拟）
```javascript
class ListNode {
    constructor(val, next = null) {
        this.val = val;
        this.next = next;
    }
}

function reverseList(head) {
    let prev = null;
    let curr = head;

    while (curr) {
        const next = curr.next;
        curr.next = prev;
        prev = curr;
        curr = next;
    }

    return prev;
}

// 测试
// const list = new ListNode(1, new ListNode(2, new ListNode(3)));
// const reversed = reverseList(list);
```

### 5. 二叉树遍历（模拟）
```javascript
class TreeNode {
    constructor(val, left = null, right = null) {
        this.val = val;
        this.left = left;
        this.right = right;
    }
}

// 前序遍历
function preorderTraversal(root) {
    const result = [];

    function traverse(node) {
        if (!node) return;
        result.push(node.val);
        traverse(node.left);
        traverse(node.right);
    }

    traverse(root);
    return result;
}

// 中序遍历
function inorderTraversal(root) {
    const result = [];

    function traverse(node) {
        if (!node) return;
        traverse(node.left);
        result.push(node.val);
        traverse(node.right);
    }

    traverse(root);
    return result;
}

// 后序遍历
function postorderTraversal(root) {
    const result = [];

    function traverse(node) {
        if (!node) return;
        traverse(node.left);
        traverse(node.right);
        result.push(node.val);
    }

    traverse(root);
    return result;
}

// 测试
/*
    1
   / \
  2   3
 / \
4   5
*/
// const tree = new TreeNode(1, new TreeNode(2, new TreeNode(4), new TreeNode(5)), new TreeNode(3));
// console.log(preorderTraversal(tree));  // [1, 2, 4, 5, 3]
// console.log(inorderTraversal(tree));   // [4, 2, 5, 1, 3]
// console.log(postorderTraversal(tree)); // [4, 5, 2, 3, 1]
```

---

## 💡 学习建议

### 按难度递进
1. **入门级**: 数组求和、去重、字符串反转
2. **基础级**: 排序算法、搜索算法、简单递归
3. **进阶级**: 动态规划、回溯算法、树的操作
4. **挑战级**: 图算法、高级DP、复杂递归

### 练习方法
1. **理解原理**: 先理解算法思路，不要死记代码
2. **手动推导**: 用小例子手动执行一遍
3. **代码实现**: 自己动手写，不要直接复制
4. **优化改进**: 思考时间和空间复杂度优化
5. **举一反三**: 改变条件，看看如何调整

### 常用技巧
- **双指针**: 数组、字符串处理
- **滑动窗口**: 子串、子数组问题
- **Hash Map**: 快速查找、计数
- **递归**: 树、图的遍历
- **动态规划**: 最优解、计数问题

### 刷题平台推荐
- LeetCode (力扣)
- 牛客网
- HackerRank
- CodeWars

---

**总结日期**: 2026-03-22
**题目数量**: 50+ 道经典算法题
**涵盖难度**: 入门 → 中级 → 进阶

保持每天练习，算法能力会稳步提升！💪
