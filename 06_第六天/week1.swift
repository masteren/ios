// 第 6 天(周六)小作品:命令行版「直播事件解析器」
//
// 运行(Windows / PowerShell):
//   cd C:\project\ios\06_第六天
//   swiftc week1.swift -o week1.exe; .\week1.exe
//   或者用简写(效果一样,先编译、编译成功才运行):swr week1
// 运行(Mac):
//   cd ~/Projects/ios/06_第六天 && swift week1.swift
//
// 说明在 第六天.md。今天和前几天不一样:
//   - 几乎没有注释掉的答案,大部分代码要你自己写。测试数据已经准备好了(注释掉的部分)
//   - 每个 TODO 都写了【用到】:这一步用的是哪一天的哪个知识点,忘了就回去翻
//   - 按编号做,每做完一个运行一次,对照【预期输出】
//
// 完成标准:运行后的输出和 第六天.md「4. 完整的期望输出」一模一样。

import Foundation

// ============================================================
// 0. 全文件共用的 decoder(已写好,不用改)
// ============================================================
// 放在最上面,下面所有地方都用这一个——和项目 APIClient.swift 只建一个 decoder 是同一个道理。
let decoder = JSONDecoder()
decoder.keyDecodingStrategy = .convertFromSnakeCase


// ============================================================
// 1. 商品:struct + Codable + 解码失败的处理
// ============================================================
print("--- 1. 解码商品 ---")

// TODO: (1-a) 定义 struct Product
// 【做什么】自己写 struct Product: Codable,5 个属性:
//            id: Int / name: String / originalPrice: Int / stock: Int / imageUrl: String?
//          想一想每个该用 let 还是 var:只有一个会在 App 运行中被改。
// 【用到】第 3 天 3(let / var)、第 4 天 2.1(Codable)、第 4 天 4.3(哪些字段写成 Optional)
// 【预期输出】这一步没有新输出,编译通过就行。


// TODO: (1-b) 写函数 tryDecode(_ label: String, _ json: String)
// 【做什么】自己写。把 json 解码成 Product:
//          - 成功:打印 "✅ 正常: T恤 库存 5 图片 /static/products/shirt.png"
//                  imageUrl 是 nil 时,「图片」后面打印 "(无)"
//          - 失败:分 3 种错误各打印一句话,再加一个兜底的 catch
//              keyNotFound   → "❌ 没有 stock: 缺字段 stock"
//              typeMismatch  → "❌ stock 是字符串: 类型不对,要 Int,位置 ["stock"]"
//              valueNotFound → "❌ stock 是 null: 值是 null,位置 ["stock"]"
// 【用到】第 4 天 2.3(do-catch)、4.2(catch DecodingError.xxx)、第 2 天(??)
//        第 5 天 8.2(为什么 catch 能这样写:DecodingError 是带关联值的 enum)
// 【提示】第 4 天 day4.swift 的 (4-a) 几乎就是答案。先试着不看,写不出来再看。


// TODO: (1-c) 测试 6 种 JSON
// 【做什么】取消下面的注释。
// 【为什么】这 6 种就是 1.md 小作品要求里的 6 种。先在纸上预测每行是 ✅ 还是 ❌,再运行。
// 【预期输出】
//   ✅ 正常: T恤 库存 5 图片 /static/products/shirt.png
//   ✅ 没有 image_url: T恤 库存 5 图片 (无)
//   ❌ 没有 stock: 缺字段 stock
//   ❌ stock 是字符串: 类型不对,要 Int,位置 ["stock"]
//   ❌ stock 是 null: 值是 null,位置 ["stock"]
//   ✅ 多一个字段: T恤 库存 5 图片 (无)
// tryDecode("正常", #"{"id":1,"name":"T恤","original_price":3000,"stock":5,"image_url":"/static/products/shirt.png"}"#)
// tryDecode("没有 image_url", #"{"id":1,"name":"T恤","original_price":3000,"stock":5}"#)
// tryDecode("没有 stock", #"{"id":1,"name":"T恤","original_price":3000}"#)
// tryDecode("stock 是字符串", #"{"id":1,"name":"T恤","original_price":3000,"stock":"5"}"#)
// tryDecode("stock 是 null", #"{"id":1,"name":"T恤","original_price":3000,"stock":null}"#)
// tryDecode("多一个字段", #"{"id":1,"name":"T恤","original_price":3000,"stock":5,"audio_pending":true}"#)


// ============================================================
// 2. 值语义
// ============================================================
print("--- 2. 值语义 ---")

// TODO: (2-a) 改副本 vs 用下标改
// 【做什么】自己写:
//          ① var products = 两个商品的数组:
//               id 1 / "T恤" / 原价 3000 / 库存 5 / 没有图片
//               id 2 / "帽子" / 原价 1500 / 库存 3 / 没有图片
//             (变量名一定要叫 products,第 5 部分要用)
//          ② var copy = products[0],把 copy.stock 改成 0,打印 products[0].stock
//          ③ 用下标把 products[0].stock 改成 4,再打印 products[0].stock
// 【用到】第 3 天 5(赋值 = 复制)、6(用下标改数组元素)
//        「没有图片」怎么传给 imageUrl?它是 String?,所以传 nil。
// 【预期输出】
//   改副本后,数组里的 stock = 5
//   用下标改后,数组里的 stock = 4


// ============================================================
// 3. 直播事件:带关联值的 enum + 「先解码成 Raw,再 switch」
// ============================================================
print("--- 3. 解析直播消息 ---")

// TODO: (3-a) struct PurchaseItem
// 【做什么】自己写 struct PurchaseItem: Codable,两个属性 name: String、quantity: Int。
// 【为什么】purchase 消息里的 items 是 [{"name":"T恤","quantity":2}] 这样的数组。
// 【用到】第 4 天 6.1(嵌套)


// TODO: (3-b) enum LiveEvent 的 4 个 case
// 【做什么】自己写 enum LiveEvent,4 个 case:
//            viewers(Int)
//            comment(nickname: String, text: String)
//            hostAudio(id: String, audioUrl: String)
//            purchase(nickname: String, items: [PurchaseItem], stocks: [String: Int])
//          先只写 case,编译通过后再做 (3-c)。
// 【用到】第 5 天 5.1(关联值)
// 【对照】项目 Models.swift 第 81〜89 行(项目有 7 个 case,我们只做 4 个)


// TODO: (3-c) 在 enum LiveEvent **里面**写 private struct Raw: Decodable
// 【做什么】在 (3-b) 的 enum 的 {} 里面,case 下面,写一个 struct Raw: Decodable:
//            type: String               ← 唯一的必填字段
//            id、count、nickname、text、audioUrl、items、stocks   ← 全部 Optional
//          类型分别是 String? / Int? / String? / String? / String? / [PurchaseItem]? / [String: Int]?
// 【为什么】4 种消息的字段各不相同。先用一个「除了 type 全是 Optional」的大口袋把任何一种都接住,
//          第 (3-d) 步再按 type 挑出需要的字段。
//          写在 enum 里面 + private = 「这个 Raw 只是 LiveEvent 内部的工具,外面看不到,也不该用」。
// 【用到】第 4 天 4.1(Optional 字段缺了是 nil,不会失败)、第五天.md 10 的提示 3
// 【对照】项目 Models.swift 第 92〜104 行


// TODO: (3-d) 在 enum LiveEvent 里面写 static func decode(_ json: String) -> LiveEvent?
// 【做什么】自己写,写在 Raw 的下面(还是在 enum 的 {} 里):
//          ① guard let r = try? decoder.decode(Raw.self, from: Data(json.utf8)) else { return nil }
//             ——不是 JSON、连 type 都没有 → nil
//          ② switch r.type:
//               "viewers"    → .viewers(r.count ?? 0)                    缺了当 0
//               "comment"    → nickname、text 缺了都用 ""
//               "host_audio" → id 和 audioUrl 缺一个就 return nil         用 guard let
//               "purchase"   → nickname 缺了用 "",items 缺了用 [],stocks 缺了用 [:]
//               default      → nil                                        不认识的 type
// 【为什么】static = 「属于 LiveEvent 这个类型本身」,调用时写 LiveEvent.decode(...),不需要先有一个事件。
//          这里要写 default:r.type 是服务器发来的字符串,不可能列全(第 5 天 8.2)。
//          host_audio 用 guard 而 viewers 用 ??,理由见 第六天.md 3.3。
// 【用到】第 2 天(??、guard let)、第 4 天 2.4(try?)、第 5 天 8.2(什么时候写 default)
// 【对照】项目 Models.swift 第 106〜123 行


// TODO: (3-e) 函数 describe(_ ev: LiveEvent) -> String
// 【做什么】自己写,写在 enum 的**外面**。switch ev,**不写 default**:
//            viewers   → "👀 观众 12 人"
//            comment   → "💬 ren: 这个多少钱?"
//            hostAudio → "🔊 发言 r42 的音声 /static/tts/r42.wav"
//            purchase  → "🛒 ren 买了 T恤×2,库存 ["1": 3]"
//                         items 有多个时用「、」连接。stocks 直接放进 \( ) 打印就是 ["1": 3]
// 【为什么】不写 default:以后给 LiveEvent 加第 5 个 case,编译器会逼你来这里处理。
// 【用到】第 5 天 5.2(取出关联值)、2.2(不写 default)
// 【提示】items 拼成字符串:
//          var parts: [String] = []
//          for item in items { parts.append("\(item.name)×\(item.quantity)") }
//          parts.joined(separator: "、")


// TODO: (3-f) 解析 7 条消息
// 【做什么】取消下面的注释。
// 【为什么】这 7 条的格式来自 Python 后端 main.py 第 134〜142 行。后 3 条是「坏数据」:
//          缺字段的、不认识的、根本不是 JSON 的——都要「忽略」而不是崩溃。
//          成功的事件存进 events 数组,第 5 部分要用。
// 【预期输出】
//   👀 观众 12 人
//   💬 ren: 这个多少钱?
//   🔊 发言 r42 的音声 /static/tts/r42.wav
//   (忽略){"type":"host_audio","id":"r43"}
//   🛒 ren 买了 T恤×2,库存 ["1": 3]
//   (忽略){"type":"something_new","foo":1}
//   (忽略)这不是 JSON
// let messages = [
//     #"{"type":"viewers","count":12}"#,
//     #"{"type":"comment","nickname":"ren","text":"这个多少钱?"}"#,
//     #"{"type":"host_audio","id":"r42","audio_url":"/static/tts/r42.wav"}"#,
//     #"{"type":"host_audio","id":"r43"}"#,
//     #"{"type":"purchase","nickname":"ren","items":[{"name":"T恤","quantity":2}],"stocks":{"1":3}}"#,
//     #"{"type":"something_new","foo":1}"#,
//     "这不是 JSON",
// ]
// var events: [LiveEvent] = []
// for m in messages {
//     if let ev = LiveEvent.decode(m) {
//         print(describe(ev))
//         events.append(ev)
//     } else {
//         print("(忽略)\(m)")
//     }
// }

// TODO: (3-g) 验证「不写 default」的价值 → 恢复
// 【做什么】① 在 enum LiveEvent 里加一个 case productsChanged
//          ② 运行 → 读报错:哪个 switch 被点名了?decode 里的那个被点名了吗?为什么?
//          ③ 删掉 productsChanged,恢复原样
// 【预期报错】error: switch must be exhaustive
//          note: add missing case: '.productsChanged'
//          ← 出现在 describe 里(如果你已经做了第 5 部分,LiveRoom.handle 也会被点名)
//          decode 里的 switch r.type 不受影响:它 switch 的是 String,有 default
// 【用到】第 5 天 2.2、8.2


// ============================================================
// 4. 支付方式:带原始值的 enum
// ============================================================
print("--- 4. 支付方式 ---")

// TODO: (4-a) enum PaymentMethod
// 【做什么】自己写 enum PaymentMethod: String, CaseIterable,3 个 case:
//            creditCard → "credit_card" / convenienceStore → "convenience_store" / paypay(原始值就是 "paypay")
//          然后:
//            ① 遍历 allCases,每个打印 "creditCard → credit_card" 这样的一行(print(m, "→", m.rawValue))
//            ② 打印 PaymentMethod(rawValue: "paypay") 和 PaymentMethod(rawValue: "bitcoin")(都加 as Any)
// 【用到】第 5 天 3.1、3.2、4.2
// 【预期输出】
//   creditCard → credit_card
//   convenienceStore → convenience_store
//   paypay → paypay
//   Optional(week1.PaymentMethod.paypay)
//   nil


// ============================================================
// 5. 加分:把事件应用到「直播间状态」——迷你版 AppState.handle
// ============================================================
print("--- 5. 加分:把事件应用到直播间状态 ---")

// TODO: (5-a) struct LiveRoom + mutating func handle
// 【做什么】自己写 struct LiveRoom:
//            var viewers = 0
//            var products: [Product]
//            var chat: [String] = []
//            mutating func handle(_ ev: LiveEvent),switch ev(不写 default):
//              viewers   → 更新 viewers
//              comment   → chat 里加一行 "ren: 这个多少钱?"
//              hostAudio → 什么都不做(break)
//              purchase  → chat 里加一行 "お知らせ: renさんが購入しました"
//                          然后用 stocks 更新 products 的库存(⚠️ 用下标,不能用 for p in products)
// 【为什么】这就是项目 AppState.swift 第 189〜224 行 handle() 的缩小版。
//          做完这一步,你就从头到尾走了一遍 App 收到一条 WebSocket 消息之后发生的所有事:
//          字符串 → Raw → LiveEvent → switch → 改状态。
// 【用到】第 3 天 4(mutating)、6(下标改数组,项目真实代码那张表)、第 5 天 5.2
// 【提示】库存那段就是项目原文:
//          for i in products.indices {
//              if let s = stocks[String(products[i].id)] { products[i].stock = s }
//          }

// TODO: (5-b) 跑一遍
// 【做什么】取消下面的注释。
// 【为什么】最后一行是个小考验:room 里的 products 改了,原来的 products 变没变?先预测再运行。
// 【预期输出】
//   观众: 12
//   T恤 库存 3
//   帽子 库存 3
//   ren: 这个多少钱?
//   お知らせ: renさんが購入しました
//   原来的 products[0].stock = 4
// var room = LiveRoom(products: products)
// for ev in events {
//     room.handle(ev)
// }
// print("观众:", room.viewers)
// for p in room.products {
//     print(p.name, "库存", p.stock)
// }
// for line in room.chat {
//     print(line)
// }
// print("原来的 products[0].stock =", products[0].stock)

print("✅ week1.swift 运行结束")
