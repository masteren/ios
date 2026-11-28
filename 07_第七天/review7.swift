// 第 7 天(周日)复习:12 道小题,覆盖第 1〜6 天
//
// 运行(Windows / PowerShell):
//   cd C:\project\ios\07_第七天
//   swiftc review7.swift -o review7.exe; .\review7.exe
//   或者用简写(效果一样,先编译、编译成功才运行):swr review7
// 运行(Mac):
//   cd ~/Projects/ios/07_第七天 && swift review7.swift
//
// 说明在 第七天.md「4. 复习练习」。
//
// 题目有两种:
//   【预测】代码是对的。先**不运行**,在【我的预测】后面写下你认为会打印什么,
//          然后取消注释、运行、对答案。猜错了的,在旁边写一句「为什么」。
//   【修 bug】代码有问题(编译不过,或者结果不对)。取消注释 → 运行 → 读报错/看结果 → 修好。
//          修好后的输出要和【修好后的输出】一致。
//
// 每道题都包在 do { } 里:do 在这里只是「开一个新的作用域」,让每道题的变量名互不冲突
// (和 do-catch 的 do 是同一个关键字,这里没有 catch)。
// 题目之间没有依赖,哪道卡住了可以先跳过。

import Foundation

// ============================================================
// 第 1 天:let / var
// ============================================================

// TODO: (1) 【修 bug】累加
// 【出处】第 1 天 let / var
// 【修好后的输出】合计: 6
// do {
//     let total = 0
//     for x in [1, 2, 3] {
//         total += x
//     }
//     print("合计:", total)
// }

// ============================================================
// 第 2 天:Optional
// ============================================================

// TODO: (2) 【修 bug】字典取值
// 【出处】第 2 天 ??
// 【要求】帽子不在字典里时当作 0。不要用 !
// 【修好后的输出】帽子 +1 = 1
// do {
//     let stocks = ["T恤": 5]
//     let n = stocks["帽子"] + 1
//     print("帽子 +1 =", n)
// }

// TODO: (3) 【预测】可选链 + guard
// 【出处】第 2 天 ?.、??、guard let
// 【我的预测】
// do {
//     func label(_ stock: Int?) -> String {
//         guard let stock else { return "未知" }
//         return stock == 0 ? "售罄" : "剩 \(stock) 件"
//     }
//     let name: String? = nil
//     print(name?.count ?? -1)
//     print(label(nil), label(0), label(3))
// }

// ============================================================
// 第 3 天:struct、值语义、class
// ============================================================

// TODO: (4) 【预测】数组也是值类型
// 【出处】第 3 天 5(值语义)。这题第 3 天没直接讲过:Swift 的 Array 本身就是 struct
// 【我的预测】
// do {
//     let a = [1, 2]
//     var b = a
//     b.append(3)
//     print(a.count, b.count)
// }

// TODO: (5) 【修 bug】把 id 2 的库存清零
// 【出处】第 3 天 6(for-in 拿到的是副本)
// 【修好后的输出】[5, 0]
// do {
//     struct Product { let id: Int; var stock: Int }
//     var products = [Product(id: 1, stock: 5), Product(id: 2, stock: 3)]
//     for p in products {
//         if p.id == 2 { p.stock = 0 }
//     }
//     print(products.map { $0.stock })
// }
// ↑ products.map { $0.stock } = 「把每个商品的 stock 取出来组成新数组」,第 2 周学,这里只是用来打印

// TODO: (6) 【预测】class 是共享的
// 【出处】第 3 天 8
// 【我的预测】
// do {
//     class Counter { var n = 0 }
//     let c1 = Counter()
//     let c2 = c1
//     c2.n += 1
//     print(c1.n, c1 === c2)
// }

// ============================================================
// 第 4 天:Codable
// ============================================================

// TODO: (7) 【修 bug】解码总是 nil
// 【出处】第 4 天 3.1(snake_case)、2.4(try? 会把错误原因吞掉)
// 【提示】先把 try? 临时改成 try + do-catch,打印 error 看看到底错在哪,找到原因后改回 try?
// 【修好后的输出】Optional(3000)
// do {
//     struct Product: Codable { let id: Int; let originalPrice: Int }
//     let decoder = JSONDecoder()
//     let p = try? decoder.decode(Product.self, from: Data(#"{"id":1,"original_price":3000}"#.utf8))
//     print(p?.originalPrice as Any)
// }

// TODO: (8) 【预测】哪几个能解码成功
// 【出处】第 4 天 4.1 的表
// 【我的预测】(写 3 个 true / false)
// do {
//     struct User: Codable { let name: String; let age: Int? }
//     let d = JSONDecoder()
//     let jsons = [
//         #"{"name":"ren"}"#,
//         #"{"age":3}"#,
//         #"{"name":"ren","age":"3"}"#,
//     ]
//     for j in jsons {
//         print((try? d.decode(User.self, from: Data(j.utf8))) != nil)
//     }
// }

// ============================================================
// 第 5 天:enum
// ============================================================

// TODO: (9) 【修 bug】default 藏住了新 case
// 【出处】第 5 天 2.2
// 【背景】信号灯原来只有 red / yellow / green,后来加了 blinking(闪烁)。
//        因为写了 default,编译器没有提醒,闪烁的灯被当成了「停」。
// 【要求】① 删掉 default → 看编译器点名 → ② 把每个 case 都写出来,blinking 返回 "注意通行"
// 【修好后的输出】停 / 慢 / 行 / 注意通行
// do {
//     enum Light { case red, yellow, green, blinking }
//     func action(_ l: Light) -> String {
//         switch l {
//         case .yellow: return "慢"
//         case .green: return "行"
//         default: return "停"
//         }
//     }
//     let all: [Light] = [.red, .yellow, .green, .blinking]
//     var results: [String] = []
//     for l in all { results.append(action(l)) }
//     print(results.joined(separator: " / "))
// }

// TODO: (10) 【预测】Int 原始值
// 【出处】第 5 天 3.1、3.2。新知识:Int 原始值只给第一个,后面的自动 +1
// 【我的预测】
// do {
//     enum Size: Int { case s = 1, m, l }
//     print(Size.l.rawValue)
//     print(Size(rawValue: 2) == .m)
//     print(Size(rawValue: 4) == nil)
// }

// TODO: (11) 【修 bug】带关联值的 enum 不能直接用 ==
// 【出处】第 5 天 6.1(if case)
// 【要求】用 if case 改写,数出有几条 viewers 事件
// 【修好后的输出】viewers 事件: 2
// do {
//     enum Ev { case viewers(Int), comment(String), productsChanged }
//     let events: [Ev] = [.viewers(3), .comment("hi"), .viewers(10), .productsChanged]
//     var count = 0
//     for ev in events {
//         if ev == .viewers { count += 1 }
//     }
//     print("viewers 事件:", count)
// }

// ============================================================
// 综合(第 2〜6 天)
// ============================================================

// TODO: (12) 【自己写】库存预警
// 【出处】第 4 天(解码数组)、第 2 天(try? + guard)、第 3 天(遍历)
// 【要求】在下面的 do { } 里写 func lowStock(_ json: String) -> [String]:
//          ① 把 json 解码成 [Item](Item 已经定义好了),失败就返回 [](用 try? + guard let)
//          ② 返回 stock <= 2 的商品名
//        然后取消测试的 3 行注释。
// 【修好后的输出】
//   ["帽子", "包"]
//   []
//   []
// do {
//     struct Item: Codable { let name: String; let stock: Int }
//
//     // 在这里写 lowStock
//
//     print(lowStock(#"[{"name":"T恤","stock":5},{"name":"帽子","stock":2},{"name":"包","stock":0}]"#))
//     print(lowStock(#"[{"name":"T恤","stock":5}]"#))
//     print(lowStock("坏掉的数据"))
// }

print("✅ review7.swift 运行结束")
