// 第 5 天:enum——「只能是这几种之一」写进类型里
//
// 运行(Windows / PowerShell):
//   cd C:\project\ios\05_第五天
//   swiftc day5.swift -o day5.exe; .\day5.exe
//   或者用简写(效果一样,先编译、编译成功才运行):swr day5
// 运行(Mac):
//   cd ~/Projects/ios/05_第五天 && swift day5.swift
//
// 说明在 第五天.md。TODO 从上往下按编号做,每做完一个运行一次。
//
// 每个 TODO 的格式(和第 4 天一样):
//   【做什么】具体动作:取消注释 / 自己写 / 故意写错
//   【为什么】这一步想让你看到什么
//   【预期输出】运行后应该多出来的几行(对不上就先别往下做)
//   【讲义】卡住了去看哪一节
//
// 取消注释:选中几行后按 Ctrl + /(Mac 是 Cmd + /)

import Foundation   // 第 7 节解码 JSON 时要用

// ============================================================
// 1. 最简单的 enum
// ============================================================

// TODO: (1-a) 定义 Tab,创建、修改、打印
// 【做什么】取消下面的注释。
// 【为什么】enum(列挙型 / れっきょがた)= 「这个变量只能是下面几种之一」。
//          这个 Tab 和项目 AppState.swift 第 7 行的一模一样,是 App 底部的 4 个标签页。
//          - tab 的类型已经确定是 Tab,所以第二次赋值可以省略类型名,只写 .cart
//          - print 一个 enum,打印的就是 case 的名字
// 【预期输出】cart
// 【讲义】1.1、1.2
// enum Tab {
//     case live, products, cart, account
// }
// var tab = Tab.live
// tab = .cart
// print(tab)

// TODO: (1-b) 赋一个不存在的值 → 确认报错 → 注释回去
// 【做什么】取消下面 2 行,运行,读报错(会有两条),然后注释回去。
// 【为什么】这就是 enum 比「用字符串表示状态」强的地方:
//          Python 里 tab = "hom" 拼错了,运行到才发现(甚至发现不了);Swift 编译时就拦住。
// 【预期报错】
//   error: type 'Tab' has no member 'home'
//   error: cannot assign value of type 'String' to type 'Tab'
// 【讲义】1.2
// tab = .home
// tab = "live"

// ============================================================
// 2. switch:必须覆盖所有 case
// ============================================================

// TODO: (2-a) 用 switch 把 Tab 变成标题
// 【做什么】取消下面的注释。
// 【为什么】enum 几乎总是和 switch 一起用。注意 Swift 的 switch:
//          - 不用写 break,执行完一个 case 自动结束(不会「掉」到下一个)
//          - case 后面可以直接写 .live,因为编译器知道 t 是 Tab
// 【预期输出】购物车
// 【讲义】2.1
// func title(_ t: Tab) -> String {
//     switch t {
//     case .live: return "直播"
//     case .products: return "商品"
//     case .cart: return "购物车"
//     case .account: return "我的"
//     }
// }
// print(title(tab))

// TODO: (2-b) 漏写一个 case → 确认报错 → 恢复
// 【做什么】把 (2-a) 里 `case .account: return "我的"` 这一行注释掉,运行,读报错,然后恢复。
// 【为什么】这是今天最重要的报错。switch 一个 enum 时,漏掉任何一个 case 都编译不过。
//          以后给 enum 加一个新 case,编译器会把**所有**没处理它的 switch 都标出来——
//          项目 AppState.handle() 就是靠这个保证「每种直播事件都处理了」。
// 【预期报错】
//   error: switch must be exhaustive
//   note: add missing case: '.account'      ← 连漏了哪个都告诉你
// 【讲义】2.2

// TODO: (2-c) 用 default 代替 → 看报错消失 → 想一想 → 恢复
// 【做什么】把 (2-a) 的 `case .account: return "我的"` 换成 `default: return "其他"`,运行。
//          报错没了,输出也没变。然后恢复成 case .account。
// 【为什么】default 能让编译通过,但代价是:以后加了新的 Tab(比如 .settings),
//          它会悄悄走进 default 显示「其他」,编译器**不再提醒你**。
//          所以对自己定义的 enum,能不写 default 就不写。
// 【预期输出】购物车(和 2-a 一样)
// 【讲义】2.2

// ============================================================
// 3. 原始值(raw value):每个 case 对应一个固定的值
// ============================================================

// TODO: (3-a) 主播的表情 Emotion
// 【做什么】取消下面的注释。
// 【为什么】`enum Emotion: String` = 每个 case 背后有一个 String。不写 = "..." 时,原始值就是 case 名本身。
//          服务器发来的 emotion 是 "normal"、"happy" 这样的字符串(项目 Models.swift 的 HostReply.emotion),
//          项目的立绘图片文件名正好是 hana_normal.png、hana_happy.png……(Resources 文件夹)
//          用 rawValue 拼出文件名,就是 Theme.swift 第 76 行做的事。
// 【预期输出】
//   happy
//   hana_happy
// 【讲义】3.1
// enum Emotion: String {
//     case normal, happy, excited, shy, troubled
// }
// let mood = Emotion.happy
// print(mood.rawValue)
// print("hana_\(mood.rawValue)")

// TODO: (3-b) 从字符串变回 enum:结果是 Optional
// 【做什么】取消下面的注释。
// 【为什么】Emotion(rawValue: "shy") 可能失败——服务器可能发一个你不认识的 "angry"。
//          所以它返回 Emotion?(第 2 天的 Optional 又来了)。
//          打印 Optional 的 enum 会带上文件名 day5.,不用在意。
// 【预期输出】
//   Optional(day5.Emotion.shy)
//   nil
// 【讲义】3.2
// print(Emotion(rawValue: "shy") as Any)
// print(Emotion(rawValue: "angry") as Any)

// TODO: (3-c) 自己写:不认识的表情就用 normal
// 【做什么】自己写:把 Emotion(rawValue: "angry") 的结果用 ?? 兜底成 .normal,存进 let face,
//          然后打印 face 和对应的图片名。
// 【为什么】项目 Theme.swift 第 76 行:UIImage(named: "hana_\(emotion)") ?? UIImage(named: "hana_normal")
//          ——找不到对应表情的图片,就用普通表情。你写的是同一个思路,只是用 enum 实现。
// 【预期输出】normal hana_normal
// 【提示】let face = Emotion(rawValue: "angry") ?? .normal


// TODO: (3-d) 不写原始值 → 确认报错 → 注释回去
// 【做什么】取消下面的注释,运行,读报错,然后注释回去。
// 【为什么】(1-a) 的 Tab 没有写 `: String`,它就没有原始值,也就没有 rawValue。
// 【预期报错】error: value of type 'Tab' has no member 'rawValue'
// 【讲义】3.1
// print(Tab.live.rawValue)

// ============================================================
// 4. enum 里也能写计算属性和方法 + CaseIterable
// ============================================================

// TODO: (4-a) 支付方式 PaymentMethod
// 【做什么】取消下面的注释。
// 【为什么】这几乎就是项目 Models.swift 第 52〜64 行的 PaymentMethod。三个新东西:
//          ① case creditCard = "credit_card":Swift 里叫 creditCard,对应服务器的 "credit_card"
//          ② CaseIterable:自动得到 allCases(所有 case 的数组)。结算画面的支付方式选项就是遍历它生成的(ShopViews.swift 第 140 行)
//          ③ var label 里的 switch self:self 就是「我自己是哪个 case」。和 struct 的计算属性一样,不加括号
// 【预期输出】
//   credit_card クレジット
//   convenience_store コンビニ
//   paypay PayPay
// 【讲义】4.1、4.2
// enum PaymentMethod: String, CaseIterable {
//     case creditCard = "credit_card"
//     case convenienceStore = "convenience_store"
//     case paypay
//
//     var label: String {
//         switch self {
//         case .creditCard: return "クレジット"
//         case .convenienceStore: return "コンビニ"
//         case .paypay: return "PayPay"
//         }
//     }
// }
// for m in PaymentMethod.allCases {
//     print(m.rawValue, m.label)
// }

// TODO: (4-b) 自己写:给 Emotion 加计算属性 emoji,并加上 CaseIterable
// 【做什么】① 把 (3-a) 的 `enum Emotion: String {` 改成 `enum Emotion: String, CaseIterable {`
//          ② 在 Emotion 里加 var emoji: String,用 switch self 返回:
//             normal 🙂 / happy 😊 / excited 🤩 / shy 😳 / troubled 😥
//          ③ 在这里写一个 for 循环,遍历 Emotion.allCases,打印 emoji 和 rawValue
// 【为什么】把 (4-a) 的套路自己完整写一遍。写完故意删掉一个 case,确认 switch self 也会报 exhaustive。
// 【预期输出】
//   🙂 normal
//   😊 happy
//   🤩 excited
//   😳 shy
//   😥 troubled
// 【讲义】4.1、4.2


// ============================================================
// 5. 关联值(associated value):每个 case 带不同的数据
// ============================================================

// TODO: (5-a) 直播事件 LiveEvent
// 【做什么】取消下面的注释。这一步没有输出。
// 【为什么】这是 enum 最强大的用法。每个 case 可以带**不同类型、不同数量**的数据:
//          - viewers 带一个 Int(观众数)
//          - comment 带两个 String,而且给它们起了名字 nickname、text
//          - productsChanged 什么都不带
//          项目 Models.swift 的 LiveEvent 有 7 个 case,结构和这个一样。
//          原始值是「每个 case 固定一个值」;关联值是「每次创建时才放进去的值」,两者完全不同。
// 【讲义】5.1
// enum LiveEvent {
//     case viewers(Int)
//     case comment(nickname: String, text: String)
//     case purchase(nickname: String, items: [String])
//     case productsChanged
// }
// let events: [LiveEvent] = [
//     .viewers(12),
//     .comment(nickname: "ren", text: "多少钱?"),
//     .purchase(nickname: "ren", items: ["T恤", "帽子"]),
//     .productsChanged,
//     .viewers(150),
// ]

// TODO: (5-b) 用 switch 取出关联值
// 【做什么】取消下面的注释。
// 【为什么】case .comment(let nick, let text) 的意思是:「如果是 comment,把它带的两个值取出来,
//          分别叫 nick 和 text」。取出来的名字可以随便起,不用和 nickname/text 一样。
//          这个写法和项目 AppState.swift 第 190〜223 行的 handle() 完全一样。
// 【预期输出】
//   👀 观众 12 人
//   💬 ren: 多少钱?
//   🛒 ren 买了 T恤、帽子
//   🔄 商品列表更新
//   👀 观众 150 人
// 【讲义】5.2
// func describe(_ ev: LiveEvent) -> String {
//     switch ev {
//     case .viewers(let n): return "👀 观众 \(n) 人"
//     case .comment(let nick, let text): return "💬 \(nick): \(text)"
//     case .purchase(let nick, let items): return "🛒 \(nick) 买了 \(items.joined(separator: "、"))"
//     case .productsChanged: return "🔄 商品列表更新"
//     }
// }
// for ev in events {
//     print(describe(ev))
// }

// TODO: (5-c) 自己写:用 where 加条件
// 【做什么】在 (5-b) 的 switch 里,`case .viewers(let n)` 这一行的**上面**加一行:
//          case .viewers(let n) where n >= 100: return "🔥 观众 \(n) 人,爆满"
// 【为什么】where 给 case 加条件。switch 从上往下找第一个对上的,所以有条件的要放在前面;
//          放在后面的话,150 会先被没有条件的 .viewers(let n) 接走,永远走不到 where 那行。
//          (放反了编译器不报错,可以自己试试看输出)
// 【预期输出】最后一行变成 🔥 观众 150 人,爆满,其他不变
// 【讲义】5.3

// TODO: (5-d) 关联值的类型不对 → 确认报错 → 注释回去
// 【做什么】取消下面 1 行,运行,读报错,然后注释回去。
// 【为什么】关联值也是有类型的,viewers 只收 Int。
// 【预期报错】error: cannot convert value of type 'String' to expected argument type 'Int'
// 【讲义】5.1
// let wrong: LiveEvent = .viewers("12")

// ============================================================
// 6. if case:只关心其中一种时
// ============================================================

// TODO: (6-a) 数一数有几条观众数事件
// 【做什么】取消下面的注释。
// 【为什么】只想判断「是不是某一种」,写完整的 switch 太啰嗦(还得把其他 case 都写上)。
//          if case .viewers = ev  ≈ 「如果 ev 是 viewers 这一种」。注意这里是一个 =,不是 ==。
// 【预期输出】观众数事件: 2 条
// 【讲义】6.1
// var viewerCount = 0
// for ev in events {
//     if case .viewers = ev {
//         viewerCount += 1
//     }
// }
// print("观众数事件:", viewerCount, "条")

// TODO: (6-b) 自己写:取出所有评论者的名字
// 【做什么】自己写:遍历 events,如果是 comment,就把 nickname 打印出来(text 不要,用 _ 忽略)。
// 【为什么】if case 也能取关联值,写法和 switch 的 case 一样。
//          项目 LiveSocket.swift 第 48 行:if case .string(let s) = message, let ev = LiveEvent.decode(s)
//          ——「如果收到的是文字消息,就取出字符串 s,再解码成事件」。
// 【预期输出】评论者: ren
// 【提示】if case .comment(let nick, _) = ev { ... }


// ============================================================
// 7. enum + Codable:JSON 里的字符串直接变成 enum
// ============================================================

// TODO: (7-a) 订单的支付方式直接解码成 enum
// 【做什么】① 把 (4-a) 的 `enum PaymentMethod: String, CaseIterable {` 改成
//             `enum PaymentMethod: String, CaseIterable, Codable {`
//          ② 取消下面的注释。
// 【为什么】有原始值的 enum 加上 Codable,解码时会拿 JSON 里的字符串去找对应的 case。
//          这样 paymentMethod 就不是「随便什么字符串」,而是「只能是这 3 种之一」。
// 【预期输出】Order(id: 1, paymentMethod: day5.PaymentMethod.paypay)
// 【讲义】7.1
// struct Order: Codable {
//     let id: Int
//     let paymentMethod: PaymentMethod
// }
// let decoder = JSONDecoder()
// decoder.keyDecodingStrategy = .convertFromSnakeCase
// print(try! decoder.decode(Order.self, from: Data(#"{"id":1,"payment_method":"paypay"}"#.utf8)))

// TODO: (7-b) 不认识的值 → 解码失败
// 【做什么】取消下面的注释。
// 【为什么】服务器某天加了一种支付方式 "bitcoin",老版本 App 的 enum 里没有 → dataCorrupted。
//          如果这是订单列表,一条新订单就让整个列表打不开(第 4 天 5.2)。
//          这正是项目 Models.swift 里 Order.paymentMethod 写成 String 而不是 PaymentMethod 的原因。
// 【预期输出】dataCorrupted: Cannot initialize PaymentMethod from invalid String value bitcoin
// 【讲义】7.2
// do {
//     _ = try decoder.decode(Order.self, from: Data(#"{"id":2,"payment_method":"bitcoin"}"#.utf8))
// } catch DecodingError.dataCorrupted(let ctx) {
//     print("dataCorrupted:", ctx.debugDescription)
// } catch {
//     print(error)
// }

// ============================================================
// 8. 揭秘:你已经用过的 enum
// ============================================================

// TODO: (8-a) Optional 其实是 enum
// 【做什么】取消下面的注释。
// 【为什么】Int? 的真身是 Optional<Int>,它就是一个 enum:
//          enum Optional<Wrapped> { case none; case some(Wrapped) }
//          nil 就是 .none,有值就是 .some(值)。所以能用 switch 把它拆开,
//          if let 只是这个 switch 的简写。
// 【预期输出】
//   有值 5
//   nil
// 【讲义】8.1
// func show(_ x: Int?) {
//     switch x {
//     case .some(let v): print("有值", v)
//     case .none: print("nil")
//     }
// }
// show(5)
// show(nil)

// TODO: (8-b) 回头看第 4 天:DecodingError 也是带关联值的 enum
// 【做什么】取消下面的注释。
// 【为什么】第 4 天「先照抄」的 catch DecodingError.keyNotFound(let key, _),
//          就是 (5-b) 学的「取出关联值」:keyNotFound 这个 case 带两个值(哪个 key、上下文),
//          let key 取第一个,_ 不要第二个。现在你能用 switch 把同一个错误再拆一遍了。
// 【预期输出】缺的是 stock
// 【讲义】8.2
// struct Mini: Codable { let stock: Int }
// do {
//     _ = try decoder.decode(Mini.self, from: Data("{}".utf8))
// } catch let e as DecodingError {
//     switch e {
//     case .keyNotFound(let key, _): print("缺的是", key.stringValue)
//     default: print("其他解码错误")
//     }
// } catch {
//     print(error)
// }
// ↑ 这里有 default,是因为 DecodingError 是 Swift 定义的,不是你的——它以后可能加 case(8.2 节)

print("✅ day5.swift 运行结束")
