// 第 3 天:struct 和值语义
// 运行(Windows / PowerShell):cd C:\project\ios\03_第三天; swiftc day3.swift -o day3.exe; .\day3.exe
//      或者用简写(效果一样,先编译、编译成功才运行):swr day3
//      ⚠️ Windows 上不能用 swift day3.swift:脚本模式(JIT)用到数组就报「JIT session error」,
//         不是代码的问题。一律用 swiftc 先编译再运行。
// 运行(Mac):cd ~/Projects/ios/03_第三天 && swift day3.swift
// 说明在 第三天.md。TODO 从上往下按编号做,每做完一个运行一次。
//
// 从 (4-e) 开始,TODO 改成了和第 4 天一样的详细格式:
//   【做什么】具体动作:取消注释 / 自己写 / 故意写错
//   【为什么】这一步想让你看到什么
//   【预期输出】/【预期报错】运行后应该看到什么(对不上就先别往下做)
//   【讲义】卡住了去看 第三天.md 的哪一节

// ------------------------
// 商品 struct
// ------------------------
struct Product {
    let id: Int
    let name: String
    let price: Int
    var stock: Int

    // TODO: (2-a) 计算属性 isSoldOut
    var isSoldOut: Bool {
        stock == 0
    }

    // TODO: (2-b) 计算属性 priceWithTax
    // 含税价格 = price * 110 / 100
        var priceWithTax: Int {
            return price * 110 / 100
        }
    // TODO: (2-c) 方法 label()
    func label() -> String {
        if isSoldOut {
            return "\(name)(售罄)"
        }
        return "\(name) 剩 \(stock) 件"
    }

    // TODO: (4-a) mutating 方法 sell()
    mutating func sell(_ count: Int) {
    //     // TODO: (4-c) 库存检查:不够时 print("库存不足") 然后 return(guard)
        guard stock >= count else {
            print("库存不足")
            return
        }
        stock -= count
    }

    // TODO: (4-d) mutating 方法 restock()
    // 补货:stock 加上 count
    mutating func restock(_ count: Int) {
        stock += count
    }
}

// ------------------------
// 1. 创建实例
// ------------------------
// TODO: (1-a) 创建实例 shirt
let shirt = Product(id: 1, name: "T恤", price: 3000, stock: 5)
print(shirt.name, shirt.price, shirt.stock)

// TODO: (1-b) 创建实例 cap
// id: 2 / name: "帽子" / price: 1500 / stock: 0 → 打印 name 和 stock
let cap = Product(id:2, name: "帽子", price: 1500, stock: 0)
print(cap.name, cap.stock)
// TODO: (1-c) 参数顺序写反 → 确认报错 → 注释回去
// let wrong = Product(name: "包", id: 3, price: 5000, stock: 1)

// ------------------------
// 2. 计算属性和方法
// ------------------------
// TODO: (2-a) 读取 isSoldOut
print(shirt.isSoldOut)
print(cap.isSoldOut)

// TODO: (2-b) 读取 priceWithTax
// shirt → 3300
print(shirt.priceWithTax)
// TODO: (2-c) 调用 label()
print(shirt.label())
print(cap.label())

// ------------------------
// 3. let / var
// ------------------------
// TODO: (3-a) var 实例的修改
var bag = Product(id: 3, name: "包", price: 5000, stock: 3)
bag.stock = 2
print(bag.stock)

// TODO: (3-b) 修改 let 属性 → 确认报错 → 注释回去
// bag.name = "钱包"

// TODO: (3-c) 修改 let 实例 → 确认报错 → 注释回去
// shirt.stock = 0

// ------------------------
// 4. mutating
// ------------------------
// TODO: (4-b) 调用 sell()
bag.sell(2)
print(bag.label())

// TODO: (4-c) 确认库存不足
bag.sell(10)
print(bag.stock)

// TODO: (4-d) 调用 restock()
// bag 补货 5 件 → 打印 stock
bag.restock(5)
print(bag.stock)
// TODO: (4-e) let 实例调用 mutating 方法 → 确认报错 → 注释回去
// 【做什么】取消下面 1 行,运行,读报错,然后注释回去。
// 【为什么】shirt 是 let。sell() 会改 stock,等于「换掉 shirt 这个值」,而 let 的值不能换。
//          和 (3-c) 的 shirt.stock = 0 是同一个道理,只是这次「改」藏在方法里面。
// 【预期报错】error: cannot use mutating member on immutable value: 'shirt' is a 'let' constant
//          ← 'shirt' 是 let 的是「实例」。mutating member = 带 mutating 的方法
// 【讲义】第三天.md 4
// shirt.sell(1)

// ------------------------
// 5. 值语义
// ------------------------
// TODO: (5-a) 赋值 = 复制
// 【做什么】取消下面 3 行的注释。
// 【为什么】今天最重要的一节。var copy = bag 不是「给 bag 起个别名」,而是复制出一个独立的新值。
//          改 copy,bag 不受影响。Python 里同样的写法,两个名字指向同一个对象,bag 也会变。
//          做到这里时 bag.stock 是 5:(3-a) 改成 2 → (4-b) 卖掉 2 件变 0 → (4-c) 库存不足没变 → (4-d) 补货 5 件。
// 【预期输出】5 0
//          ← bag 还是 5,只有 copy 变成了 0
// 【讲义】第三天.md 5
var copy = bag
copy.stock = 0
print(bag.stock, copy.stock)

// TODO: (5-b) 反过来:改原来的 bag
// 【做什么】自己写 2 行:把 bag.stock 改成 99,然后打印 bag.stock 和 copy.stock(写法照抄 5-a 的 print)。
// 【为什么】(5-a) 证明了「改副本不影响原来的」,这一步证明反方向也一样:两个盒子完全独立。
// 【预期输出】99 0
// 【讲义】第三天.md 5 的那张图
bag.stock = 99
print(bag.stock, copy.stock)
print("-------------------------")
// ------------------------
// 6. 数组里的 struct
// ------------------------
// TODO: (6-a) 商品数组
// 【做什么】取消下面的注释。这一步没有输出。
// 【为什么】接下来 (6-b)〜(6-e) 都要用这个数组。注意它是 var——数组里的元素要能改,数组本身必须是 var。
// 【讲义】第三天.md 6
var products = [
    Product(id: 1, name: "T恤", price: 3000, stock: 5),
    Product(id: 2, name: "帽子", price: 1500, stock: 3),
]

// TODO: (6-b) 用 for-in 修改 → 确认报错 → 注释回去
// 【做什么】取消下面 1 行,运行,读报错,然后注释回去。
// 【为什么】for p in products 的 p,是把数组元素**复制**出来的一个 let 常量。
//          Python 写惯了 for p in products: p.stock = 0 的人,第一次都会在这里卡住。
// 【预期报错】error: cannot assign to property: 'p' is a 'let' constant
// 【讲义】第三天.md 6
// for p in products { p.stock = 0 }

// TODO: (6-c) 用 for var 修改 → 确认「编译过了,但没用」
// 【做什么】取消下面 2 行,运行。
// 【为什么】for var p 让 p 变成可以改的 var,所以编译通过了。但 p 依然是副本,
//          改完这一轮就扔掉了,数组里的元素根本没动。这比 (6-b) 更危险:不报错,结果却是错的。
// 【预期输出】5 3
//          ← 和原来一模一样,什么都没清零
// 【讲义】第三天.md 6
// for var p in products { p.stock = 0 }
// print(products[0].stock, products[1].stock)

// TODO: (6-d) 用下标修改
// 【做什么】取消下面 2 行,运行。
// 【为什么】products.indices 是「所有下标」(这里是 0、1)。products[i].stock = 0 直接改数组里的那一个,
//          不经过副本。这是改数组里 struct 的标准写法。
// 【预期输出】0 0
// 【讲义】第三天.md 6
for i in products.indices { products[i].stock = 0 }
print(products[0].stock, products[1].stock)

// TODO: (6-e) 自己写:更新服务器发来的库存(照项目 AppState.swift 的写法)
// 【做什么】自己写:
//          ① let stocks = ["1": 4]     ← 服务器说「id 为 1 的商品,库存变成 4」
//          ② 用 for i in products.indices 遍历,在字典里找这个商品的新库存,有就更新
//          ③ 再用 for p in products 打印每个商品:print("\(p.name): \(p.stock)")
// 【为什么】这就是项目 AppState.swift 第 208〜209 行,直播中有人买了东西时执行的代码。
//          写出来,你就能看懂第三天.md 第 6 节那张「逐个拆开」的表。
//          ③ 这里用 for p in 没问题:只是读,不改。
// 【预期输出】
//   T恤: 4
//   帽子: 0          ← 字典里没有 "2",帽子保持 (6-d) 清零后的 0
// 【提示】字典的 key 是 String,id 是 Int:stocks[String(products[i].id)] 得到的是 Int?(第 2 天),
//        所以要 if let s = stocks[...] { products[i].stock = s }
// 【讲义】第三天.md 6「项目里的真实代码」
let stocks = ["1": 4]
for i in products.indices {
    if let s = stocks[String(products[i].id)] {products[i].stock = s}
}
for p in products {
    print("\(p.name): \(p.stock)")
}
print("----------------------")
// ------------------------
// 7. 函数参数
// ------------------------
// TODO: (7-a) 在函数里修改参数 → 确认报错 → 注释回去
// 【做什么】取消下面 3 行,运行,读报错,然后注释回去。
// 【为什么】传进函数的 struct 也是一份副本,而且参数默认是 let。
//          所以函数不可能偷偷改掉调用方手里的值——这正是值语义带来的安全感。
// 【预期报错】error: cannot assign to property: 'p' is a 'let' constant
//          ← 和 (6-b) 一字不差。for-in 的 p 和函数参数的 p,本质都是「复制出来的 let」
// 【讲义】第三天.md 7
// func clearStockWrong(_ p: Product) {
//     p.stock = 0
// }

// TODO: (7-b) 返回一个新值
// 【做什么】取消下面的注释。
// 【为什么】想要「改过的版本」,正确做法是:在函数里复制一份成 var → 改 → return 出去。
//          调用方原来的 bag 不受影响,新值另外存进 cleared。
// 【预期输出】99 0
//          ← bag 还是 (5-b) 改成的 99;cleared 是清零后的新值
// 【讲义】第三天.md 7
func clearStock(_ p: Product) -> Product {
    var copy = p
    copy.stock = 0
    return copy
}
let cleared = clearStock(bag)
print(bag.stock, cleared.stock)

// TODO: (7-c) 自己写:函数 discounted()
// 【做什么】自己写 func discounted(_ p: Product) -> Product,返回一个打八折(price * 8 / 10)的新 Product。
//          然后:let sale = discounted(bag),打印 bag.price 和 sale.price。
// 【为什么】⚠️ 这题有个坑:如果照 (7-b) 写 var copy = p; copy.price = ...,会报错——
//          price 是 let 属性(第 3 节的表:let 属性不管实例是什么都不能改)。
//          所以不能「复制再改」,只能用 Product(id: ..., name: ..., price: ..., stock: ...) **新建**一个。
//          这也说明了项目为什么只把 stock 设成 var:价格不该在 App 里被改,要改就得明确地造一个新商品。
// 【预期输出】5000 4000
// 【预期报错】(如果你先试了 copy.price 的写法)
//          error: cannot assign to property: 'price' is a 'let' constant
// 【讲义】第三天.md 3、7
func discounted(_ p: Product) -> Product {
    Product(id: p.id, name: p.name, price: p.price * 8 / 10, stock: p.stock)
}
let sale = discounted(bag)
print(bag.price, sale.price)
print("------------")
// ------------------------
// 8. class
// ------------------------
// TODO: (8-a) 定义 class ProductRef
// 【做什么】取消下面的注释。这一步没有输出。
// 【为什么】对照组:同样的数据,用 class 写。和 struct 有两个肉眼可见的区别:
//          ① 开头是 class 不是 struct
//          ② 要自己写 init。self.name = name 的意思是「把参数 name 存进我自己的属性 name」
//             (≈ Python 的 def __init__(self, name): self.name = name)
// 【讲义】第三天.md 8
class ProductRef {
    let name: String
    var stock: Int

    init(name: String, stock: Int) {
        self.name = name
        self.stock = stock
    }
}

// TODO: (8-b) 赋值 = 共享
// 【做什么】先在纸上预测输出,再取消下面的注释,运行。
// 【为什么】和 (5-a) 一模一样的操作,结果完全相反:class 的 let r2 = r1 不复制,
//          r1 和 r2 是同一个对象的两张标签。改 r2 就是改 r1。这才是 Python 的行为。
//          === 判断「是不是同一个对象」(≈ Python 的 is)。
//          另外注意:r2 是 let,却能改 r2.stock——class 的 let 只锁住「指向哪个对象」,不锁对象的内容。
// 【预期输出】0 true
// 【讲义】第三天.md 8
let r1 = ProductRef(name: "T恤", stock: 5)
let r2 = r1
r2.stock = 0
print(r1.stock, r1 === r2)

// TODO: (8-c) 删掉 init → 确认报错 → 恢复
// 【做什么】把 (8-a) 里 init 那 4 行(init 开头到它的 })注释掉,运行,读报错,然后恢复。
// 【为什么】struct 会自动生成初始化器(1.2 节),class 不会。
//          属性没有默认值、又没有 init,编译器不知道创建对象时这些属性从哪来。
// 【预期报错】error: class 'ProductRef' has no initializers
// 【讲义】第三天.md 8 的对比表

// TODO: (8-d) 给 let 的 r2 赋另一个对象 → 确认报错 → 注释回去
// 【做什么】取消下面 1 行,运行,读报错,然后注释回去。
// 【为什么】和 (8-b) 对照着看:r2.stock = 0 能改(改对象的内容),
//          r2 = 另一个对象 不能改(换「指向哪个对象」,这才是 let 锁住的东西)。
// 【预期报错】error: cannot assign to value: 'r2' is a 'let' constant
//          ← 注意是 assign to value,不是 assign to property
// 【讲义】第三天.md 8「最容易糊涂的一行」
// r2 = ProductRef(name: "帽子", stock: 1)

print("✅ day3.swift 运行结束")
