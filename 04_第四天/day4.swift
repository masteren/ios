// 第 4 天:Codable 和 JSON——把服务器发来的 JSON 变成 struct
//
// 运行(Windows / PowerShell):
//   cd C:\project\ios\04_第四天
//   swiftc day4.swift -o day4.exe; .\day4.exe
//   或者用简写(效果一样,先编译、编译成功才运行):swr day4
// 运行(Mac):
//   cd ~/Projects/ios/04_第四天 && swift day4.swift
//
// ⚠️ Windows 上 `swift day4.swift` 会报「JIT session error: Symbols not found」。
//    这不是你的代码错了,是 Windows 版 Swift 的脚本模式(JIT)有问题:
//    用到数组、Foundation(今天开始有 import Foundation)等就会失败。用上面的 swiftc 两步走就行。
//
// 说明在 第四天.md。TODO 从上往下按编号做,每做完一个运行一次。
//
// 每个 TODO 的格式:
//   【做什么】具体动作:取消注释 / 自己写 / 故意写错
//   【为什么】这一步想让你看到什么
//   【预期输出】运行后应该多出来的几行(对不上就先别往下做)
//   【讲义】卡住了去看哪一节
//
// 取消注释:选中几行后按 Ctrl + /(Mac 是 Cmd + /)

import Foundation   // JSONDecoder、JSONEncoder、Data 都在 Foundation 里。第 1〜3 天没用到,所以没写

// ============================================================
// 1. JSON 在 Swift 里是什么
// ============================================================

// TODO: (1-a) 把 JSON 字符串变成 Data
// 【做什么】取消下面 3 行的注释。
// 【为什么】JSON 本身只是一段文字。JSONDecoder 不吃 String,只吃 Data(一串字节)。
//          Data(字符串.utf8) = 「把这段文字按 UTF-8 编码成字节」,相当于 Python 的 s.encode("utf-8")。
//          #"..."# 是 raw string:里面的 " 不用写成 \",写 JSON 很方便(≈ Python 的 r"...")。
// 【预期输出】40
//          ← 这是字节数,不是字符数。「恤」这种中文字在 UTF-8 里占 3 个字节。
// 【讲义】1.1、1.2
// let itemJSON = #"{"id": 1, "name": "T恤", "price": 3000}"#
// let itemData = Data(itemJSON.utf8)
// print(itemData.count)

// TODO: (1-b) 不用 raw string 写同一段 JSON → 对比
// 【做什么】取消下面 2 行。对比 itemJSON 和 escaped 的写法:引号前面要加 \。
// 【为什么】让你亲眼看到为什么项目和讲义里写 JSON 都用 #"..."#。
// 【预期输出】true   ← 两种写法得到的是同一个字符串
// 【讲义】1.2
// let escaped = "{\"id\": 1, \"name\": \"T恤\", \"price\": 3000}"
// print(escaped == itemJSON)

// ============================================================
// 2. Codable:声明「能和 JSON 互相转换」
// ============================================================

struct Item {
    let id: Int
    let name: String
    let price: Int
}

// TODO: (2-a) 给上面的 struct Item 加上 Codable
// 【做什么】把上面的 `struct Item {` 改成 `struct Item: Codable {`。只改这一处,这里没有要取消注释的代码。
// 【为什么】`: Codable` 是告诉编译器「请帮我自动生成 JSON ↔ Item 的转换代码」。
//          你不用写任何转换逻辑——条件是每个属性的类型本身也是 Codable(Int、String、数组……都是)。
//          这和 Pydantic 的 class Item(BaseModel) 是同一个意思。
// 【预期输出】这一步没有新输出,编译通过就行。(2-b) 才会用到它。
// 【讲义】2.1

// TODO: (2-b) 用 JSONDecoder 解码
// 【做什么】取消下面的注释。
// 【为什么】这是今天最核心的一句:decoder.decode(类型.self, from: data)。
//          - Item.self:「Item 这个类型本身」,告诉 decoder 要变成什么。不能只写 Item(见 2.2)
//          - try:decode 可能失败(JSON 格式不对、缺字段……),Swift 要求你在调用处明确写出 try
//          - do { } catch { }:≈ Python 的 try: ... except Exception as error: ...
//            catch 里自动有一个叫 error 的变量
// 【预期输出】
//   Item(id: 1, name: "T恤", price: 3000)
//   T恤 3000
// 【讲义】2.2、2.3
// let plain = JSONDecoder()
// do {
//     let item = try plain.decode(Item.self, from: itemData)
//     print(item)
//     print(item.name, item.price)
// } catch {
//     print("解码失败:", error)
// }

// TODO: (2-c) 去掉 try → 确认报错 → 恢复
// 【做什么】把 (2-b) 里的 `try plain.decode` 改成 `plain.decode`,运行,读报错,然后把 try 加回去。
// 【为什么】Python 里任何函数都可能抛异常,看代码看不出来。
//          Swift 把「会抛错」写进了函数签名(throws),调用时不写 try 就编译不过——
//          这样读代码的人一眼就知道哪一行可能失败。
// 【预期报错】error: call can throw but is not marked with 'try'
// 【讲义】2.3

// TODO: (2-d) try?:失败就变成 nil
// 【做什么】取消下面 2 行。
// 【为什么】try? 把「成功 → 值 / 失败 → 抛错」变成「成功 → Optional(值) / 失败 → nil」。
//          第 2 天学的 Optional 又出现了。不关心为什么失败、只关心成没成功时用它,
//          项目里 LiveEvent.decode 就是这么写的(try? d.decode(Raw.self, ...))。
// 【预期输出】nil
// 【讲义】2.4
// let maybe = try? plain.decode(Item.self, from: Data("这不是 JSON".utf8))
// print(maybe as Any)

// TODO: (2-e) 解码没有 Codable 的 struct → 确认报错 → 注释回去
// 【做什么】取消下面 2 行,运行,读报错,然后注释回去。
// 【为什么】Codable 是「自愿报名」的。没写 `: Codable` 的类型,decoder 不认识它。
// 【预期报错】error: instance method 'decode(_:from:)' requires that 'NoCodable' conform to 'Decodable'
//          ← Decodable = 「能被解码」,Codable = Decodable + Encodable(能解码也能编码)
// 【讲义】2.1
// struct NoCodable { let id: Int }
// let bad = try? plain.decode(NoCodable.self, from: itemData)

// ============================================================
// 3. snake_case → camelCase
// ============================================================

// TODO: (3-a) 服务器的 JSON 是 snake_case,直接解码会失败
// 【做什么】取消下面的注释(struct Product 和后面的 do-catch 都要取消)。
// 【为什么】Python 后端发的是 original_price、image_url(snake_case),
//          Swift 的习惯是 originalPrice、imageUrl(camelCase)。名字对不上,decoder 就找不到。
//          这里故意用「什么都没设置的」plain 解码器,先让你看到失败的样子。
// 【预期输出】(一行很长的报错,关键在开头)
//   ❌ DecodingError.keyNotFound: Key 'originalPrice' not found in keyed decoding container. ...
//          ← 它在 JSON 里找 "originalPrice",但 JSON 里只有 "original_price"
// 【讲义】3.1
// struct Product: Codable {
//     let id: Int
//     let name: String
//     let price: Int
//     let originalPrice: Int
//     var stock: Int
//     let imageUrl: String?
// }
// let productJSON = #"{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":5,"image_url":"/static/products/shirt.png"}"#
// do {
//     let p = try plain.decode(Product.self, from: Data(productJSON.utf8))
//     print(p)
// } catch {
//     print("❌", error)
// }

// TODO: (3-b) 设置 convertFromSnakeCase
// 【做什么】取消下面的注释。
// 【为什么】一行 keyDecodingStrategy = .convertFromSnakeCase,decoder 就会把 JSON 里的
//          original_price 当成 originalPrice 来找。项目在 APIClient.swift 第 19〜21 行做的就是这件事,
//          而且整个 App 只建这一个 decoder,所有接口共用。
//          后面的 TODO 全部用这个 decoder,所以这一步一定要做。
// 【预期输出】
//   Product(id: 1, name: "T恤", price: 2400, originalPrice: 3000, stock: 5, imageUrl: Optional("/static/products/shirt.png"))
// 【讲义】3.1
// let decoder = JSONDecoder()
// decoder.keyDecodingStrategy = .convertFromSnakeCase
// let shirt = try! decoder.decode(Product.self, from: Data(productJSON.utf8))
// print(shirt)
// ↑ try! ≈ 强制解包 !:失败就直接崩溃。这里是自己写死的 JSON,确定能成功才这样写。真实数据别用。

// TODO: (3-c) 自己写:安全地打印图片地址
// 【做什么】自己写一行 print:shirt.imageUrl 有值就打印它,是 nil 就打印 "没有图片"。
// 【为什么】imageUrl 是 String?,直接 print 会带着 Optional(...)。复习第 2 天的 ??。
// 【预期输出】/static/products/shirt.png
// 【提示】print(shirt.imageUrl ?? "...")
// 【讲义】第二天.md 的 ??


// ============================================================
// 4. 解码失败的几种情况
// ============================================================

// TODO: (4-a) 一个能告诉你「为什么失败」的函数
// 【做什么】取消下面整个 func 的注释。这一步没有输出,(4-b) 才调用它。
// 【为什么】(3-a) 里 print(error) 打出来的东西又长又乱。
//          catch 后面可以写「我只接这一种错误」,比如 catch DecodingError.keyNotFound(let key, _),
//          这样就能把错误翻译成人话。先照抄,第 5 天学完 enum 你就知道这个写法是怎么来的了。
//          ctx.codingPath 是「出错的字段在哪」,比如 ["stock"]。
// 【讲义】4.2
// func tryDecode(_ label: String, _ json: String) {
//     do {
//         let p = try decoder.decode(Product.self, from: Data(json.utf8))
//         print("✅ \(label): stock=\(p.stock) imageUrl=\(p.imageUrl as Any)")
//     } catch DecodingError.keyNotFound(let key, _) {
//         print("❌ \(label): 缺字段 \(key.stringValue)")
//     } catch DecodingError.valueNotFound(_, let ctx) {
//         print("❌ \(label): 值是 null,位置 \(ctx.codingPath.map(\.stringValue))")
//     } catch DecodingError.typeMismatch(let type, let ctx) {
//         print("❌ \(label): 类型不对,要 \(type),位置 \(ctx.codingPath.map(\.stringValue))")
//     } catch {
//         print("❌ \(label): 其他错误 \(error)")
//     }
// }

// TODO: (4-b) 先预测,再运行
// 【做什么】取消注释之前,先在每行后面用注释写下你的预测:✅ 还是 ❌?如果 ❌,是哪种?
//          然后取消注释,运行,对答案。
// 【为什么】这 8 种情况就是讲义 4.1 那张表。自己预测一遍,比看表记得牢。
//          注意 stock 是 Int(一定要有),imageUrl 是 String?(可以没有)。
// 【预期输出】答案在讲义 4.1 的表里,先别看。
// 【讲义】4.1
// tryDecode("正常", #"{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":5,"image_url":""}"#)
// tryDecode("没有 image_url", #"{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":5}"#)
// tryDecode("image_url 是 null", #"{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":5,"image_url":null}"#)
// tryDecode("没有 stock", #"{"id":1,"name":"T恤","price":2400,"original_price":3000}"#)
// tryDecode("stock 是 null", #"{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":null}"#)
// tryDecode("stock 是字符串", #"{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":"5"}"#)
// tryDecode("多一个字段", #"{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":5,"audio_pending":true}"#)
// tryDecode("不是 JSON", "hello")

// TODO: (4-c) 把 stock 临时改成 Optional → 看哪几行的结果变了 → 改回来
// 【做什么】把 (3-a) 里 struct Product 的 `var stock: Int` 改成 `var stock: Int?`,运行,
//          对比 (4-b) 的 8 行输出哪几行变了。看完改回 `var stock: Int`。
// 【为什么】体会「字段写成 Optional = 允许它缺、允许它是 null」。
//          但类型不对("5")的那一行还是失败——Optional 只管「有没有」,不管「对不对」。
// 【预期】
//   ✅ 没有 stock: stock=nil imageUrl=nil          ← 原来是 ❌,现在通过了
//   ✅ stock 是 null: stock=nil imageUrl=nil       ← 原来是 ❌,现在通过了
//   ❌ stock 是字符串: 类型不对,要 Int,位置 ["stock"] ← 还是 ❌
//   其他行的 stock=5 变成 stock=Optional(5),编译时还会多一个 warning(提醒你插值了一个 Optional)。
//   ⚠️ 这一步一定要改回来:如果你已经做了 (5-c),stock 是 Int? 时 total += p.stock 会编译失败。
// 【讲义】4.1、4.3

// ============================================================
// 5. 解码数组
// ============================================================

// TODO: (5-a) 解码 [Product]
// 【做什么】取消下面的注释。
// 【为什么】GET /api/products 返回的是一个 JSON 数组。类型写 [Product].self 就行,其他不变。
//          #"""  ...  """# 是多行 raw string,适合写长 JSON。
// 【预期输出】
//   2
//   T恤 5
//   帽子 0
// 【讲义】5.1
// let listJSON = #"""
// [
//   {"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":5},
//   {"id":2,"name":"帽子","price":1500,"original_price":1500,"stock":0,"image_url":""}
// ]
// """#
// let products = try! decoder.decode([Product].self, from: Data(listJSON.utf8))
// print(products.count)
// for p in products {
//     print(p.name, p.stock)
// }

// TODO: (5-b) 数组里有一个坏的 → 整个数组都失败
// 【做什么】取消下面的注释。注意第 2 个商品没有 stock。
// 【为什么】这是 Codable 最需要记住的性质:一个元素失败,整个 decode 失败,
//          你拿不到「另外那 1 个好的」。所以在 App 里,服务器删掉一个必填字段 = 商品列表整个空白。
//          codingPath 里的 "Index 1" 意思是「数组第 1 个元素(从 0 数)」。
// 【预期输出】整个数组失败:缺 stock,位置 ["Index 1"]
// 【讲义】5.2
// let badList = #"[{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":5},{"id":2,"name":"帽子","price":1500,"original_price":1500}]"#
// do {
//     let all = try decoder.decode([Product].self, from: Data(badList.utf8))
//     print("成功", all.count)
// } catch DecodingError.keyNotFound(let key, let ctx) {
//     print("整个数组失败:缺 \(key.stringValue),位置 \(ctx.codingPath.map(\.stringValue))")
// } catch {
//     print(error)
// }

// TODO: (5-c) 自己写:总库存
// 【做什么】自己写:用 for-in 遍历 (5-a) 的 products,把 stock 加起来,打印 "总库存: 5"。
// 【为什么】解码完就是普通的 [Product],第 1〜3 天学的东西全都能用。
//          这里只是「读」stock,不是改,所以 for p in products 就够了(第 3 天第 6 节)。
// 【预期输出】总库存: 5
// 【提示】var total = 0  →  for p in products { total += ... }  →  print("总库存:", total)


// ============================================================
// 6. 嵌套:struct 里面装 struct
// ============================================================

// TODO: (6-a) 购物车:CartItem 里有一个 Product
// 【做什么】取消下面的注释。
// 【为什么】GET /api/cart 返回的每一行里嵌着一个完整的商品对象。
//          Swift 这边只要 CartItem 的 product 属性的类型是 Product,而 Product 本身是 Codable,
//          嵌套就自动处理好了。和项目 Models.swift 里的 CartItem 一样。
// 【预期输出】T恤 × 2
// 【讲义】6.1
// struct CartItem: Codable {
//     let id: Int
//     let product: Product
//     let quantity: Int
// }
// let cartJSON = #"[{"id":10,"quantity":2,"product":{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":5}}]"#
// let cart = try! decoder.decode([CartItem].self, from: Data(cartJSON.utf8))
// print(cart[0].product.name, "×", cart[0].quantity)

// TODO: (6-b) 嵌套里出错,codingPath 会告诉你完整路径
// 【做什么】取消下面的注释。注意里面的 "stock":"5" 是字符串。
// 【为什么】JSON 一深,光说「stock 类型不对」不够,你需要知道是哪一行的哪个商品。
//          以后调试真实接口时,codingPath 是你最先该看的东西。
// 【预期输出】位置 ["Index 0", "product", "stock"]
//          ← 读法:数组第 0 个 → 里面的 product → 里面的 stock
// 【讲义】6.2
// let badCart = #"[{"id":10,"quantity":2,"product":{"id":1,"name":"T恤","price":2400,"original_price":3000,"stock":"5"}}]"#
// do {
//     _ = try decoder.decode([CartItem].self, from: Data(badCart.utf8))
// } catch DecodingError.typeMismatch(_, let ctx) {
//     print("位置", ctx.codingPath.map(\.stringValue))
// } catch {
//     print(error)
// }

// TODO: (6-c) 自己写:购物车合计金额
// 【做什么】自己写:遍历 cart,累加「product.price × quantity」,打印 "合计: 4800 日元"。
// 【为什么】练习一层层取值:cart[i] → .product → .price。
//          用 price(售价 2400),不是 originalPrice(原价 3000)。
// 【预期输出】合计: 4800 日元
// 【提示】和 (5-c) 一样的套路,把 stock 换成 item.product.price * item.quantity


// ============================================================
// 7. 反方向:struct → JSON(编码)
// ============================================================

// TODO: (7-a) 编码一个请求体
// 【做什么】取消下面的注释。
// 【为什么】App 发请求时要把数据变成 JSON。和解码对称:JSONEncoder + .convertToSnakeCase,
//          Swift 的 paymentMethod 会变成 JSON 里的 payment_method,正好是 Python 后端要的名字。
//          String(data:encoding:) 把 Data 变回 String,可能失败(字节不是合法 UTF-8),所以返回 String?。
// 【预期输出】{"payment_method":"paypay"}
// 【讲义】7.1
// struct CheckoutIn: Codable {
//     let paymentMethod: String
// }
// let encoder = JSONEncoder()
// encoder.keyEncodingStrategy = .convertToSnakeCase
// let body = try! encoder.encode(CheckoutIn(paymentMethod: "paypay"))
// print(String(data: body, encoding: .utf8) ?? "编码失败")

// TODO: (7-b) 好看一点的输出 + nil 的字段去哪了
// 【做什么】取消下面的注释。
// 【为什么】.prettyPrinted 换行缩进,.sortedKeys 按字母排序(每次输出顺序固定,方便对比)。
//          注意看:products[0] 的 imageUrl 是 nil,输出里**没有** image_url 这一行——
//          Optional 是 nil 时,默认直接省略这个 key,而不是写成 null。
// 【预期输出】
//   {
//     "id" : 1,
//     "name" : "T恤",
//     "original_price" : 3000,
//     "price" : 2400,
//     "stock" : 5
//   }
// 【讲义】7.2
// let pretty = JSONEncoder()
// pretty.keyEncodingStrategy = .convertToSnakeCase
// pretty.outputFormatting = [.prettyPrinted, .sortedKeys]
// print(String(data: try! pretty.encode(products[0]), encoding: .utf8) ?? "编码失败")

// TODO: (7-c) 自己写:把 Item 编码成 JSON
// 【做什么】自己写:用 encoder 编码 Item(id: 9, name: "袜子", price: 500),打印成字符串。
// 【为什么】把 (7-a) 的套路自己完整写一遍:encode → Data → String。
// 【预期输出】{"id":9,"name":"袜子","price":500}
//          (key 的顺序可能不一样,这是正常的——没加 .sortedKeys 时顺序不保证)
// 【提示】let d = try! encoder.encode(...)  →  print(String(data: d, encoding: .utf8) ?? "")


// ============================================================
// 8. CodingKeys:名字不是简单的 snake_case 时
// ============================================================

// TODO: (8-a) 用 CodingKeys 改名
// 【做什么】取消下面的注释。
// 【为什么】有时服务器的名字和你想用的名字差太远(这里 JSON 叫 desc,你想叫 summary),
//          convertFromSnakeCase 帮不上忙。这时在 struct 里写一个叫 CodingKeys 的 enum,
//          列出每个属性对应 JSON 里的哪个 key。不写 = 什么都不用改,大多数情况都不用写。
//          注意这里用的是 plain(没有 snake_case 设置)。
// 【预期输出】Review(id: 7, summary: "很好穿")
// 【讲义】8.1
// struct Review: Codable {
//     let id: Int
//     let summary: String
//     enum CodingKeys: String, CodingKey {
//         case id
//         case summary = "desc"
//     }
// }
// print(try! plain.decode(Review.self, from: Data(#"{"id":7,"desc":"很好穿"}"#.utf8)))

// TODO: (8-b) CodingKeys 漏写一个属性 → 确认报错 → 恢复
// 【做什么】把 (8-a) 里的 `case id` 这一行删掉(或注释掉),运行,读报错,然后恢复。
// 【为什么】一旦写了 CodingKeys,就要把**所有**要解码的属性都列出来。漏一个,编译器不知道 id 从哪来。
// 【预期报错】error: type 'Review' does not conform to protocol 'Decodable'
//          note: cannot automatically synthesize 'Decodable' because 'id' does not have a matching CodingKey ...
// 【讲义】8.1

print("✅ day4.swift 运行结束")
