// 第 4 天练习:订单历史(注文履歴 / order history)
//
// 运行(Windows / PowerShell):
//   cd C:\project\ios\04_第四天
//   swiftc practice4.swift -o practice4.exe; .\practice4.exe
//   或者用简写(效果一样,先编译、编译成功才运行):swr practice4
// 运行(Mac):
//   cd ~/Projects/ios/04_第四天 && swift practice4.swift
//
// 说明在 第四天.md「9. 今日练习」。TODO 从上往下按编号做,每做完一个运行一次。
// 这次是练习:1、2 区只有提示,没有注释掉的答案,要自己写。
// 写不出来时先看讲义的提示,最后再看参考答案。

import Foundation

// ------------------------
// 服务器返回的 JSON(已写好,不用改)
// 这是 GET /api/orders 的真实格式(对照 Python 后端的 OrderOut 和项目的 Models.swift)
// ------------------------
let ordersJSON = #"""
[
  {
    "id": 1, "nickname": "ren", "total": 6300,
    "payment_method": "credit_card", "status": "paid",
    "created_at": "2026-11-26 20:15:03",
    "items": [
      {"product_name": "T恤", "unit_price": 2400, "quantity": 2},
      {"product_name": "帽子", "unit_price": 1500, "quantity": 1}
    ]
  },
  {
    "id": 2, "nickname": "ren", "total": 3000,
    "payment_method": "paypay", "status": "paid",
    "created_at": "2026-11-27 21:02:44",
    "items": [
      {"product_name": "包", "unit_price": 5000, "quantity": 1}
    ]
  }
]
"""#

// ============================================================
// 1. 定义类型
// ============================================================

// TODO: (1-a) struct OrderItem(订单里的一行)
// 【做什么】在下面自己写 struct OrderItem,要能解码,所以记得 `: Codable`。
//          属性(全部 let,订单生成后不会变):
//            productName: String / unitPrice: Int / quantity: Int
// 【为什么】JSON 里是 product_name、unit_price,但你在 Swift 里写 camelCase。
//          名字的转换交给 (2-a) 的 decoder 去做,struct 里不用管。
// 【讲义】第四天.md 2.1、3.1

// TODO: (1-b) 给 OrderItem 加计算属性 subtotal
// 【做什么】在 OrderItem 里面加:var subtotal: Int { 单价 × 数量 }
// 【为什么】想一想:JSON 里没有 subtotal,解码会不会因此失败?
//          答案:不会。计算属性不存数据,Codable 只看「存储属性」(let / var 后面直接跟类型的那些)。
// 【讲义】第三天.md 2、第四天.md 2.1

// TODO: (1-c) struct Order(一个订单)
// 【做什么】在下面自己写 struct Order: Codable,属性全部 let:
//            id: Int / nickname: String / total: Int / paymentMethod: String
//            status: String / createdAt: String / items: [OrderItem]
// 【为什么】items 是「数组里装 struct」的嵌套,和 day4 的 CartItem 一样,OrderItem 是 Codable 就行。
//          createdAt 用 String,不用 Date——项目里也是这样,因为 App 只拿来显示。
// 【讲义】第四天.md 6.1


// ============================================================
// 2. 解码和使用
// ============================================================

// TODO: (2-a) 解码并打印每个订单的概要
// 【做什么】自己写:
//          ① 建一个 JSONDecoder,设置 .convertFromSnakeCase(变量名就叫 decoder,后面要用)
//          ② 用 try! 把 ordersJSON 解码成 [Order],存进 let orders
//          ③ for-in 遍历,每个订单打印一行
// 【预期输出】
//   订单 #1 | ren | 6300 日元 | credit_card | paid
//   订单 #2 | ren | 3000 日元 | paypay | paid
// 【提示】print("订单 #\(order.id) | \(order.nickname) | ...")
// 【讲义】第四天.md 3.1、5.1


// TODO: (2-b) 打印每个订单里的商品
// 【做什么】改写 (2-a) 的循环(或者另写一个):打印订单概要之后,再遍历 order.items,每个商品缩进打印一行。
// 【为什么】练习两层循环 + 计算属性 subtotal。
// 【预期输出】
//   订单 #1 | ren | 6300 日元 | credit_card | paid
//     T恤 2400 × 2 = 4800
//     帽子 1500 × 1 = 1500
//   订单 #2 | ren | 3000 日元 | paypay | paid
//     包 5000 × 1 = 5000
// 【讲义】第三天.md 6(只读不改,for-in 就够)


// TODO: (2-c) 校验金额
// 【做什么】自己写:对每个订单,把 items 的 subtotal 加起来,和 order.total 比较。
//          相等打印 "✅ #1 金额一致",不等打印 "⚠️ #2 金额对不上:total=3000,明细合计=5000"
// 【为什么】JSON 里的数据「格式对」不代表「内容对」。Codable 只管格式,内容要你自己检查。
//          订单 #2 是故意放的错误数据。
// 【预期输出】
//   ✅ #1 金额一致
//   ⚠️ #2 金额对不上:total=3000,明细合计=5000


// TODO: (2-d) 统计
// 【做什么】自己写:算出所有订单 total 的合计、所有商品的件数(quantity 的合计)。
// 【预期输出】
//   订单数: 2
//   总金额: 9300 日元
//   商品件数: 4


// ============================================================
// 3. 字段缺失
// ============================================================

// TODO: (3-a) 有一个订单没有 created_at
// 【做什么】取消下面的注释,运行。
// 【为什么】假设某个旧订单的数据里没有 created_at。因为 createdAt 是 String(必填),
//          这一条坏了 → 整个数组解码失败 → 订单历史画面一条都显示不出来。
// 【预期输出】❌ 订单解码失败:缺字段 createdAt,位置 ["Index 0"]
// 【讲义】第四天.md 4.1、5.2
// let brokenJSON = #"[{"id":3,"nickname":"ren","total":1500,"payment_method":"paypay","status":"paid","items":[]}]"#
// do {
//     let list = try decoder.decode([Order].self, from: Data(brokenJSON.utf8))
//     for o in list {
//         print("订单 #\(o.id) 时间:", o.createdAt)
//     }
// } catch DecodingError.keyNotFound(let key, let ctx) {
//     print("❌ 订单解码失败:缺字段 \(key.stringValue),位置 \(ctx.codingPath.map(\.stringValue))")
// } catch {
//     print("❌", error)
// }

// TODO: (3-b) 让 createdAt 允许缺失
// 【做什么】① 把 (1-c) 里的 createdAt 改成 String?
//          ② 运行:不再报错了,但输出是「订单 #3 时间: nil」,而且编译时多了一个
//             warning: expression implicitly coerced from 'String?' to 'Any'
//             (意思是:你把一个 Optional 直接塞给了 print,它只能原样打印 nil)
//          ③ 把 (3-a) 里的 print 改成:o.createdAt ?? "时间未知",再运行一次
// 【为什么】这就是项目里 imageUrl 写成 String? 的理由:「可能缺」的字段写成 Optional,
//          一个字段缺了不会拖累整个列表。代价是用的时候每次都要处理 nil。
// 【预期输出】订单 #3 时间: 时间未知
//          (2-a)〜(2-d) 的输出不变
// 【讲义】第四天.md 4.3


// ============================================================
// 4. 编码:发请求
// ============================================================

// TODO: (4-a) 加入购物车的请求体
// 【做什么】自己写:
//          ① struct AddToCart: Codable,属性 productId: Int、quantity: Int
//          ② 建 JSONEncoder,设置 .convertToSnakeCase 和 .sortedKeys
//          ③ 编码 AddToCart(productId: 1, quantity: 2),打印成字符串
// 【为什么】项目的 APIClient.addToCart 发的就是这个 JSON(它是手写字典 ["product_id": ...],
//          你这里用 struct + Encoder 实现同样的东西,而且 key 不会拼错)。
// 【预期输出】{"product_id":1,"quantity":2}
// 【讲义】第四天.md 7.1、7.2


// ============================================================
// 5. 加分:解码错误响应
// ============================================================

// TODO: (5-a) 把服务器的错误信息拿出来
// 【做什么】自己写:
//          ① struct ErrorBody: Codable,只有一个属性 detail: String
//          ② func errorMessage(_ json: String) -> String
//             能解码出 detail 就返回它,不能就返回 "通信错误"
//             (一行就能写完:try? 解码 → 得到 ErrorBody? → ?.detail → ?? "通信错误")
//          ③ 用下面 3 个输入测试(取消注释)
// 【为什么】FastAPI 出错时返回 {"detail": "..."}。但 422(参数校验失败)时 detail 是一个**数组**,
//          服务器挂了时可能返回 HTML。三种情况都不能让 App 崩溃。
//          项目的 APIClient.errorMessage 做的是同一件事(它用的是 JSONSerialization,看懂意思就行)。
// 【预期输出】
//   ログインしてください
//   通信错误
//   通信错误
// 【讲义】第四天.md 9 的提示 3
// print(errorMessage(#"{"detail":"ログインしてください"}"#))
// print(errorMessage(#"{"detail":[{"loc":["body","quantity"],"msg":"must be >= 1"}]}"#))
// print(errorMessage("<html>502 Bad Gateway</html>"))

print("✅ practice4.swift 运行结束")
