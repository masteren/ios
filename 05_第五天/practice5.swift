// 第 5 天练习:订单状态 + 直播间通知
//
// 运行(Windows / PowerShell):
//   cd C:\project\ios\05_第五天
//   swiftc practice5.swift -o practice5.exe; .\practice5.exe
//   或者用简写(效果一样,先编译、编译成功才运行):swr practice5
// 运行(Mac):
//   cd ~/Projects/ios/05_第五天 && swift practice5.swift
//
// 说明在 第五天.md「10. 今日练习」。TODO 从上往下按编号做,每做完一个运行一次。
// 这次是练习:1、4 区只有提示,没有注释掉的答案,要自己写。

import Foundation

// ============================================================
// 1. 订单状态 OrderStatus(原始值 + 计算属性 + mutating)
// ============================================================

// TODO: (1-a) 定义 enum OrderStatus
// 【做什么】在下面自己写:
//          enum OrderStatus: String, CaseIterable, Codable,5 个 case:
//            pending(待支付)/ paid(已支付)/ shipped(已发货)/ delivered(已送达)/ cancelled(已取消)
//          原始值用 case 名本身就行(不用写 = "...")。
// 【为什么】订单状态是典型的「只能是这几种之一」。用 String 的话,"canceled" 和 "cancelled"
//          拼法不同就是两种状态,编译器发现不了。
// 【讲义】第五天.md 3.1、4.2、7.1

// TODO: (1-b) 计算属性 label(日语显示名)
// 【做什么】在 OrderStatus 里加 var label: String,用 switch self 返回:
//            pending → 支払い待ち / paid → 支払い済み / shipped → 発送済み
//            delivered → 配達済み / cancelled → キャンセル
// 【为什么】和项目 PaymentMethod.label 一样:原始值给服务器看,label 给用户看。两者分开,
//          以后改显示文字不会影响和服务器的通信。
// 【讲义】第五天.md 4.1

// TODO: (1-c) 计算属性 canCancel
// 【做什么】在 OrderStatus 里加 var canCancel: Bool:pending 和 paid 能取消(true),其他不能(false)。
//          要求:用 switch self,而且**一个 case 写多个值**:case .pending, .paid: return true
// 【为什么】多个 case 结果一样时,用逗号写在一起,比写 5 行短。
//          还是不要用 default——以后加了新状态(比如 refunded),编译器会逼你决定它能不能取消。
// 【讲义】第五天.md 2.3

// TODO: (1-d) mutating 方法 advance()
// 【做什么】在 OrderStatus 里加 mutating func advance(),把自己变成「下一个状态」:
//            pending → paid → shipped → delivered
//            delivered 和 cancelled 保持不变
//          在 enum 的方法里,用 self = .paid 这样的写法改变自己。
// 【为什么】enum 和 struct 一样是值类型,方法里要改自己就得写 mutating(第 3 天第 4 节)。
// 【讲义】第五天.md 4.3


// ============================================================
// 2. 使用 OrderStatus
// ============================================================

// TODO: (2-a) 列出所有状态
// 【做什么】取消下面的注释。
// 【预期输出】
//   pending → 支払い待ち(可取消)
//   paid → 支払い済み(可取消)
//   shipped → 発送済み
//   delivered → 配達済み
//   cancelled → キャンセル
// 【讲义】第五天.md 4.2
// for s in OrderStatus.allCases {
//     print("\(s.rawValue) → \(s.label)\(s.canCancel ? "(可取消)" : "")")
// }

// TODO: (2-b) 状态一步步往前走
// 【做什么】取消下面的注释。
// 【为什么】确认 advance() 写对了,尤其是走到 delivered 之后再 advance 不会出问题。
//          status 必须是 var——对 let 调用 mutating 方法会报错(第 3 天 4-e)。
// 【预期输出】
//   pending
//   paid
//   shipped
//   delivered
//   delivered
// 【讲义】第五天.md 4.3
// var status = OrderStatus.pending
// print(status)
// for _ in 1...4 {
//     status.advance()
//     print(status)
// }

// ============================================================
// 3. 从 JSON 解码订单状态
// ============================================================

// TODO: (3-a) 订单列表
// 【做什么】取消下面的注释。
// 【为什么】status 的类型是 OrderStatus,JSON 里的 "paid" 会直接变成 .paid。
// 【预期输出】
//   #1 支払い済み
//   #2 発送済み
// 【讲义】第五天.md 7.1
// struct Order: Codable {
//     let id: Int
//     let status: OrderStatus
// }
// let decoder = JSONDecoder()
// let ordersJSON = #"[{"id":1,"status":"paid"},{"id":2,"status":"shipped"}]"#
// let orders = try! decoder.decode([Order].self, from: Data(ordersJSON.utf8))
// for o in orders {
//     print("#\(o.id) \(o.status.label)")
// }

// TODO: (3-b) 服务器新加了一种状态
// 【做什么】取消下面的注释。
// 【为什么】服务器加了 "refunded"(已退款),App 还没更新。因为 status 是 OrderStatus,
//          一条 refunded 的订单让整个数组解码失败——这就是第五天.md 7.2 说的风险。
// 【预期输出】❌ 整个列表失败: Cannot initialize OrderStatus from invalid String value refunded
// 【讲义】第五天.md 7.2
// let newJSON = #"[{"id":1,"status":"paid"},{"id":3,"status":"refunded"}]"#
// do {
//     _ = try decoder.decode([Order].self, from: Data(newJSON.utf8))
// } catch DecodingError.dataCorrupted(let ctx) {
//     print("❌ 整个列表失败:", ctx.debugDescription)
// } catch {
//     print(error)
// }

// TODO: (3-c) 自己写:宽容的版本
// 【做什么】自己写 struct SafeOrder: Codable:
//            let id: Int
//            let status: String                       ← 原样收字符串,解码不会失败
//            var knownStatus: OrderStatus? { ... }     ← 计算属性:用 OrderStatus(rawValue:) 转
//          然后用 decoder 解码 newJSON 成 [SafeOrder],每个订单打印:
//            认识的状态 → 打印 label;不认识 → 打印 "未知状态(refunded)"
// 【为什么】这就是项目 Models.swift 里 Order 的做法(paymentMethod、status 都是 String)。
//          外来数据宽容,用的时候再转成 enum。
// 【预期输出】
//   #1 支払い済み
//   #3 未知状态(refunded)
// 【提示】if let s = o.knownStatus { ... } else { ... }


// ============================================================
// 4. 直播间通知 Notice(关联值)
// ============================================================

// TODO: (4-a) 定义 enum Notice
// 【做什么】在下面自己写 enum Notice,4 个 case,每个带不同的关联值:
//            sale(product: String, percent: Int)        打折
//            restock(product: String, count: Int)       补货
//            soldOut(product: String)                   售罄
//            message(String)                            主播的一句话(不给名字)
// 【为什么】同样是「通知」,每种需要的数据不同。用 struct 的话要写一堆 Optional 字段
//          (percent: Int?、count: Int?……),用 enum 每种只带自己的数据,而且一定有值。
// 【讲义】第五天.md 5.1

// TODO: (4-b) 函数 render(_ n: Notice) -> String
// 【做什么】自己写,switch 里不写 default,按下面的格式返回:
//            sale     → "🏷 T恤 打 7 折"     ← percent 是折扣比例 30,显示「打 (100 - 30) / 10 折」
//            restock  → "📦 帽子 补货 10 件"
//            soldOut  → "🈚 包 已售罄"
//            message  → "📣 今天全场包邮!"
// 【讲义】第五天.md 5.2

// TODO: (4-c) 测试 render
// 【做什么】取消下面的注释(要先做完 4-a、4-b)。
// 【预期输出】
//   🏷 T恤 打 7 折
//   📦 帽子 补货 10 件
//   🈚 包 已售罄
//   📣 今天全场包邮!
//   🏷 袜子 打 9 折
// 【讲义】第五天.md 5.2
// let notices: [Notice] = [
//     .sale(product: "T恤", percent: 30),
//     .restock(product: "帽子", count: 10),
//     .soldOut(product: "包"),
//     .message("今天全场包邮!"),
//     .sale(product: "袜子", percent: 10),
// ]
// for n in notices {
//     print(render(n))
// }

// TODO: (4-d) 自己写:找出打折力度大的商品
// 【做什么】自己写:遍历 notices,用 if case 找出 percent >= 30 的 sale,打印商品名。
// 【为什么】if case 也能加条件,但写法和 switch 不太一样:用逗号接条件(不是 where)。
//            if case .sale(let p, let pct) = n, pct >= 30 { ... }
// 【预期输出】大促: T恤
// 【讲义】第五天.md 6.1、6.2


// ============================================================
// 5. 读报错
// ============================================================

// TODO: (5-a) 删掉 render 里的一个 case → 确认报错 → 恢复
// 【做什么】把 render 的 switch 里 .soldOut 那个 case 删掉(或注释掉),运行,读报错,恢复。
// 【预期报错】error: switch must be exhaustive
//          note: add missing case: '.soldOut(product: let product)'
//          ← 关联值的 case,提示里连「取出关联值」的写法都帮你写好了,可以直接照抄

// TODO: (5-b) 给 Notice 加一个新 case → 看编译器把你带到哪 → 处理它
// 【做什么】① 在 enum Notice 里加一个 case liveStart(host: String)(直播开始)
//          ② 运行 → 编译器会指出 render 的 switch 不完整
//          ③ 在 render 里加上:liveStart → "🔴 ハナ 开播了"
//          ④ 在 (4-c) 的 notices 数组最后加 .liveStart(host: "ハナ"),运行
// 【为什么】这就是「自己的 enum 不写 default」的回报:加了新 case,编译器替你找出所有要改的地方。
//          项目里给 LiveEvent 加 hostAudio 的时候(学习笔记 18),AppState.handle 就是这样被编译器「点名」的。
// 【预期输出】(4-c) 的输出最后多一行:🔴 ハナ 开播了
//          (4-d) 不受影响,因为 if case 只关心 sale

// ============================================================
// 6. 加分:把 JSON 变成 Notice(明天小作品的预习)
// ============================================================

// TODO: (6-a) 先解码成「大口袋」,再 switch type
// 【做什么】自己写:
//          ① struct RawNotice: Decodable,属性:type: String(必填),
//             product: String? / percent: Int? / count: Int? / text: String?(全部 Optional)
//          ② func parse(_ json: String) -> Notice?
//             - 用 try? 解码成 RawNotice,失败返回 nil
//             - switch raw.type:
//                 "sale"     → 需要 product 和 percent 都有,缺一个返回 nil(用 guard let)
//                 "sold_out" → 需要 product
//                 "message"  → text 缺了就用 ""
//                 其他       → nil(这里要写 default:type 是外来的字符串,不可能列全)
//          ③ 取消下面的注释测试
// 【为什么】这就是项目 LiveEvent.decode 的套路,明天的小作品会完整做一遍。
// 【预期输出】
//   🏷 T恤 打 8 折
//   🈚 包 已售罄
//   📣 ありがとう!
//   (忽略){"type":"sale","product":"帽子"}
//   (忽略){"type":"unknown"}
//   (忽略)坏掉的数据
// 【讲义】第五天.md 10 的提示 3
// let raws = [
//     #"{"type":"sale","product":"T恤","percent":20}"#,
//     #"{"type":"sold_out","product":"包"}"#,
//     #"{"type":"message","text":"ありがとう!"}"#,
//     #"{"type":"sale","product":"帽子"}"#,
//     #"{"type":"unknown"}"#,
//     "坏掉的数据",
// ]
// for r in raws {
//     if let n = parse(r) {
//         print(render(n))
//     } else {
//         print("(忽略)\(r)")
//     }
// }

print("✅ practice5.swift 运行结束")
