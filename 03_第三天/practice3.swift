// 第 3 天练习:购物车(カート / cart)
//
// 运行(Windows / PowerShell):
//   cd C:\project\ios\03_第三天
//   swiftc practice3.swift -o practice3.exe; .\practice3.exe
//   或者用简写(效果一样,先编译、编译成功才运行):swr practice3
//   ⚠️ Windows 上不能用 swift practice3.swift(脚本模式会报 JIT session error,不是代码的问题)
// 运行(Mac):
//   cd ~/Projects/ios/03_第三天 && swift practice3.swift
//
// 说明在 第三天.md「9. 今日练习」。TODO 从上往下按编号做,每做完一个运行一次。
// 这次是练习:1、2 区只有提示,没有注释掉的答案,要自己写。
// 写不出来时先看 第三天.md 第 9 节的「卡住时的提示」,最后再看参考答案。
//
// 每个 TODO 的格式:
//   【做什么】具体动作
//   【为什么】这一步想让你练到什么
//   【预期输出】/【预期报错】运行后应该看到什么
//   【讲义】卡住了去看哪一节

// ------------------------
// 商品(已写好,不用改)
// ------------------------
struct Product {
    let id: Int
    let name: String
    let price: Int
    var stock: Int
}

// ------------------------
// 1. 购物车的一行 CartItem
// ------------------------
struct CartItem {
    // TODO: (1-a) 属性 product、quantity
    // 【做什么】在这里写两个属性:
    //            product: Product,用 let(商品放进购物车后,这一行对应哪个商品不会变)
    //            quantity: Int,用 var(同一个商品再加一次,数量要变)
    // 【为什么】练习「哪个该 let、哪个该 var」。struct 的属性也可以是另一个 struct(Product),这叫嵌套。
    // 【预期输出】编译通过就行。(3-a) 才会用到。
    // 【讲义】第三天.md 1、3

    // TODO: (1-b) 计算属性 subtotal
    // 【做什么】在这里写 var subtotal: Int { ... },返回「单价 × 数量」。
    //          单价在 product 里面:product.price
    // 【为什么】计算属性不存数据,每次读的时候现算。quantity 变了,subtotal 自动跟着变,不用手动更新。
    // 【讲义】第三天.md 2
}

// ------------------------
// 2. 购物车 Cart
// ------------------------
struct Cart {
    // TODO: (2-a) 属性 items
    // 【做什么】写 var items: [CartItem] = []
    // 【为什么】= [] 是默认值。所有属性都有默认值时,可以直接写 Cart() 创建空购物车,不用传任何参数。
    //          用 var:加商品、删商品都要改它。
    // 【讲义】第三天.md 9「2. Cart」的表

    // TODO: (2-b) 计算属性 total
    // 【做什么】写 var total: Int { ... },返回所有行 subtotal 的合计。
    //          在 { } 里:var sum = 0 → for item in items { sum += item.subtotal } → return sum
    // 【为什么】这里用 for item in items 没问题——只是**读** subtotal,不改 item。
    //          (对比 2-c:要改的时候就不能这样写了)
    // 【讲义】第三天.md 2、6

    // TODO: (2-c) mutating 方法 add(_ product: Product, quantity: Int)
    // 【做什么】写一个方法,逻辑是:
    //          ① 遍历 items,找有没有 product.id 相同的那一行
    //          ② 找到了 → 把那一行的 quantity 加上 quantity,然后 return(不再往下走)
    //          ③ 循环结束都没找到 → items.append(CartItem(product: product, quantity: quantity))
    // 【为什么】今天最重要的两个点都在这里:
    //          - 方法要改 items,所以必须写 mutating(第 4 节)
    //          - 改数组里某一行的 quantity,必须用下标:for i in items.indices { items[i].quantity += ... }
    //            用 for item in items 的话,item 是 let 副本,改不了(第 6 节)。(5-c) 会让你亲眼看到报错
    // 【讲义】第三天.md 4、6;卡住看第 9 节「提示 1」

    // TODO: (2-d) mutating 方法 remove(id: Int)
    // 【做什么】写一个方法,删掉 product.id 等于 id 的那一行。一行就能写完:
    //            items.removeAll { $0.product.id == id }
    // 【为什么】{ $0.product.id == id } 是「判断要不要删」的条件,$0 代表每一行。
    //          这是闭包的写法,第 2 周细讲,现在照抄就行。会改 items,所以也要 mutating。
    // 【讲义】第三天.md 9「2. Cart」的表
}

// ------------------------
// 3. 测试
// ------------------------
// TODO: (3-a) 添加商品
// 【做什么】1、2 区都写完后,取消下面的注释,运行。
// 【为什么】shirt 加了两次。如果 add 写对了,应该合并成「T恤 × 2」**一行**,而不是两行「T恤 × 1」。
//          行数是 2 不是 3,就说明「找到同 id 就加数量」那段逻辑生效了。
// 【预期输出】
//   T恤 × 2 = 6000 日元
//   帽子 × 2 = 3000 日元
//   合计: 9000
//   行数: 2
// 【讲义】第三天.md 9「3. 测试」
// let shirt = Product(id: 1, name: "T恤", price: 3000, stock: 5)
// let hat = Product(id: 2, name: "帽子", price: 1500, stock: 3)
//
// var cart = Cart()
// cart.add(shirt, quantity: 1)
// cart.add(hat, quantity: 2)
// cart.add(shirt, quantity: 1)
//
// for item in cart.items {
//     print("\(item.product.name) × \(item.quantity) = \(item.subtotal) 日元")
// }
// print("合计:", cart.total)
// print("行数:", cart.items.count)

// TODO: (3-b) 删除商品
// 【做什么】取消下面 2 行,运行。
// 【预期输出】删掉帽子后合计: 6000
// 【讲义】第三天.md 9「3. 测试」
// cart.remove(id: 2)
// print("删掉帽子后合计:", cart.total)

// ------------------------
// 4. 值语义
// ------------------------
// TODO: (4-a) 保存一份旧购物车
// 【做什么】自己写 3 行:
//          ① let saved = cart          ← 存一份「现在的购物车」
//          ② cart.add(hat, quantity: 5)
//          ③ print 出 saved.total 和 cart.total
//          **先在纸上预测两个数字,再运行。**
// 【为什么】Cart 是 struct,saved 是 cart 当时的**副本**。之后往 cart 里加东西,saved 不受影响。
//          这就是「购物车的快照」——比如结算前存一份,用户反悔时可以恢复。
// 【预期输出】答案在 第三天.md 第 9 节「提示 2」,先预测再看。
// 【讲义】第三天.md 5、9「4. 值语义」


// ------------------------
// 5. 读报错
// ------------------------
// 每一题都是:改 → 运行 → 读报错 → **恢复原样**。
// 建议把看到的报错关键词抄在题目下面,用注释写下来。

// TODO: (5-a) 删掉 add 的 mutating → 确认报错 → 恢复
// 【做什么】把 (2-c) 的 `mutating func add` 改成 `func add`,运行,读报错,恢复。
// 【为什么】没有 mutating,方法里的 self 就是只读的,改 items 的两处都会被点名。
// 【预期报错】(两条)
//   error: left side of mutating operator isn't mutable: 'self' is immutable       ← items[i].quantity += ...
//   error: cannot use mutating member on immutable value: 'self' is immutable      ← items.append(...)
// 【讲义】第三天.md 4

// TODO: (5-b) var cart 改成 let cart → 确认报错 → 恢复
// 【做什么】把 (3-a) 的 `var cart = Cart()` 改成 `let cart = Cart()`,运行,读报错,恢复。
// 【为什么】对比 (5-a):这次 add 本身没问题,问题在调用方——let 的值不能调用会改变自己的方法。
//          注意看报错里被点名的是谁:(5-a) 是 'self',这里是 'cart'。
// 【预期报错】error: cannot use mutating member on immutable value: 'cart' is a 'let' constant
//          (cart.add 和 cart.remove 的每一行都会报一次)
// 【讲义】第三天.md 4

// TODO: (5-c) 在 add 里用 for item in items 改数量 → 确认报错 → 恢复
// 【做什么】把 (2-c) 里的下标循环临时改成:
//            for item in items {
//                if item.product.id == product.id {
//                    item.quantity += quantity
//                    return
//                }
//            }
//          运行,读报错,然后改回下标的写法。
// 【为什么】这就是第三天.md 第 6 节说的「从 Python 转过来最常犯的错」。Python 里这样写能生效。
// 【预期报错】error: left side of mutating operator isn't mutable: 'item' is a 'let' constant
//          ← 被点名的是 'item':for-in 拿到的是 let 副本
// 【讲义】第三天.md 6

// ------------------------
// 6. 加分
// ------------------------
// TODO: (6-a) 把 Cart 改成 class → 再跑 (4-a)
// 【做什么】① 把这个文件复制一份,叫 practice3_class.swift(在资源管理器里 Ctrl+C / Ctrl+V 再改名)
//          ② 在新文件里:把 struct Cart 改成 class Cart
//          ③ 在 class Cart 里加一个空的 init() { }(items 有默认值,所以 init 里什么都不用写)
//          ④ 删掉 Cart 里所有的 mutating(class 的方法不需要,写了反而报错)
//          ⑤ 编译运行:swr practice3_class
//             (= swiftc practice3_class.swift -o practice3_class.exe; .\practice3_class.exe)
// 【为什么】对比 (4-a) 的 saved.total:class 赋值是共享同一个对象,
//          saved 和 cart 是同一个购物车的两张标签,往 cart 里加东西,saved 也会跟着变。
//          这就是为什么项目里的数据(Product、CartItem)用 struct。
// 【预期输出】saved.total 和 cart.total 一样。具体数字见 第三天.md 第 9 节「提示 2」
// 【讲义】第三天.md 8、9「6. 加分」

print("✅ practice3.swift 运行结束")
