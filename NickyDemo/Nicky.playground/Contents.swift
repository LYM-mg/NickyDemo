import UIKit

var greeting = "Hello, playground"

var arr = [String]()
arr.last
arr.last == "123"

extension Formatter {
    public static let withSeparator: NumberFormatter = {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.groupingSeparator = ","
            formatter.decimalSeparator = "."
            formatter.groupingSize = 3
            formatter.secondaryGroupingSize = 3
            formatter.maximumFractionDigits = 2
            formatter.minimumFractionDigits = 2
            formatter.roundingMode = .halfUp
            let local = Locale(identifier: "en_HK")
            formatter.locale = local
            return formatter
        }()
    
    public func string(from: Double?, showSign: Bool = false) -> String {
        guard let from = from, let formatter = self as? NumberFormatter else { return "N/A" }
        var signString = ""
        if showSign && from > 0.0 {
            signString = "+"
        }
        if let formattedAmount = formatter.string(from: from as NSNumber) {
            return (signString + formattedAmount)
        } else {
            return (signString + String(format: "%.2f", from))
        }
    }
}
Locale.current
Locale.current.timeZone
TimeZone.current
//var data = data
let cumulatedPL: Double = 2081087.74
NumberFormatter.withSeparator.locale
let reslut = NumberFormatter.withSeparator.string(from: cumulatedPL, showSign: true)
let reslut1 = NumberFormatter.withSeparator.string(from: cumulatedPL as NSNumber)
let reslut2 = NumberFormatter.withSeparator.string(from: cumulatedPL as NSNumber)
let reslut3 = NumberFormatter.withSeparator.string(from: cumulatedPL as NSNumber)
print(reslut)

extension String {
    func toDouble() -> Double? {
        return NumberFormatter().number(from: self)?.doubleValue
    }
}

"123.00".toDouble()
"75.12".toDouble()
("75.12" as NSString).doubleValue

func regularExpression(content: String) -> [NSTextCheckingResult] {
//    var content = content.replacingOccurrences(of: "\n", with: "")
    let content = (content.trimmingCharacters(in: .whitespaces))
    let regulaStr = "((http[s]{0,1}|ftp)://[a-zA-Z0-9\\.\\-]+\\.([a-zA-Z]{2,4})(:\\d+)?(/[a-zA-Z0-9\\.\\-~!@#$%^&*+?:_/=<>]*)?)|(www.[a-zA-Z0-9\\.\\-]+\\.([a-zA-Z]{2,4})(:\\d+)?(/[a-zA-Z0-9\\.\\-~!@#$%^&*+?:_/=<>]*)?)"
    // 创建正则表达式对象
    guard let regex = try? NSRegularExpression(pattern: regulaStr, options: []) else {
        return [NSTextCheckingResult()]
    }
    // 匹配到的字符串的内容
    let results = regex.matches(in: content, options: [], range: NSRange(location: 0, length: content.count))
    // 获取链接
    // 遍历结果，获取结果[NSTextCheckingResult]
    return results
}

let content = "三端拿到了卡机:\nhttp://www.baidu.com\n这是网址案件来看受打击了卡机了,dkajskldla:\n ahjahdkjhakhttp://www.baidu.com87647826478\n876238ahdkjandkanlk\nhttp://www.taobao.com这是网址\"http://www.baidu.cn\n\"卡号的快捷键啊https://www.iconfont.cn/collections/detail?cid=2301da"
let pattern = "(?i)https?://(?:www\\.)?\\S+(?:/|\\b)"
let result: [String] = content.matches(for: pattern)

let result1 = regularExpression(content: content)
// 遍历结果，获取结果[NSTextCheckingResult]
var urls = [String]()

if result1.count > 0 {
    for result in result1 {
       let str = (content as NSString).substring(with: result.range)
       urls.append(str)
    }
}
print("\(urls)")

extension String{
    func matches(for regex: String) -> [String] {
        do {
            let regex = try NSRegularExpression(pattern: regex)
            let results = regex.matches(in: self,
                                        range: NSRange(self.startIndex..., in: self))
            return results.map {
                String(self[Range($0.range, in: self)!])
            }
        } catch let error {
            print("invalid regex: \(error.localizedDescription)")
            return []
        }
    }
}

struct Money: Codable {
    let amount: Decimal
    let currency: String
}

let json = "{\"amount\": 9021.234891 ,\"currency\": \"CNY\"}"
let jsonData = json.data(using: .utf8)!
let decoder = JSONDecoder()
let money = try! decoder.decode(Money.self, from: jsonData)
print(money.amount)
print(String.init(format: "%ld", money.amount as CVarArg))

extension Dictionary where Key == String, Value == Any? {
    func intValue(forKey key: String) -> Int? {
        if let value = self[key] {
            if let intValue = value as? Int {
                return intValue
            } else if let stringValue = value as? String, let intValue = Int(stringValue) {
                return intValue
            }
        }
        return nil
    }
    
    func stringValue(forKey key: String) -> String? {
        if let value = self[key] {
            if let stringValue = value as? String {
                return stringValue
            } else if let intValue = value as? Int {
                return String(intValue)
            }
        }
        return nil
    }
}

public extension Dictionary {
    func intValue1(forKey key: String) -> Int? {
        if let value = self[key as! Key] {
            if let intValue = value as? Int {
                return intValue
            } else if let stringValue = value as? String, let intValue = Int(stringValue) {
                return intValue
            }
        }
        return nil
    }

    func stringValue1(forKey key: String) -> String? {
        if let value = self[key as! Key] {
            if let stringValue = value as? String {
                return stringValue
            } else if let intValue = value as? Int {
                return String(intValue)
            }
        }
        return nil
    }
}

let dictJson: [String: Any?] = ["amount": 9021.234891 ,"currency": "CNY", "price": "123.12"]
dictJson.intValue1(forKey: "price")
dictJson.stringValue1(forKey: "amount")
dictJson.intValue(forKey: "price")
dictJson.stringValue(forKey: "amount")

extension RangeExpression where Bound == String.Index  {
    func nsRange<S: StringProtocol>(in string: S) -> NSRange { .init(self, in: string) }
}

extension StringProtocol {
    func nsRange<S: StringProtocol>(of string: S, options: String.CompareOptions = [], range: Range<Index>? = nil, locale: Locale? = nil) -> NSRange? {
        self.range(of: string,
                   options: options,
                   range: range ?? startIndex..<endIndex,
                   locale: locale ?? .current)?
            .nsRange(in: self)
    }
    
    func nsRanges<S: StringProtocol>(of string: S, options: String.CompareOptions = [], range: Range<Index>? = nil, locale: Locale? = nil) -> [NSRange] {
        var start = range?.lowerBound ?? startIndex
        let end = range?.upperBound ?? endIndex
        var ranges: [NSRange] = []
        while start < end,
            let range = self.range(of: string,
                                   options: options,
                                   range: start..<end,
                                   locale: locale ?? .current) {
            ranges.append(range.nsRange(in: self))
            start = range.lowerBound < range.upperBound ? range.upperBound :
            index(range.lowerBound, offsetBy: 1, limitedBy: endIndex) ?? endIndex
        }
        return ranges
    }
}

//let coverQuantity = "Cover Quantity  (Stock was transferred from Stock Accounts)"
//let coverQuantityTip = "Stock was transferred from Stock Accounts"
let coverQuantity = "備兌股數 (股票由股票戶口提取)"
let coverQuantityTip = "(股票由股票戶口提取)"
let text = coverQuantity + " " + coverQuantityTip
let nsRanges = text.nsRange(of: coverQuantityTip)
print(nsRanges)
let attributes = [NSAttributedString.Key.foregroundColor: UIColor.red, NSAttributedString.Key.backgroundColor: UIColor.blue]
let attributedText = NSMutableAttributedString(string: text)
let range = text.nsRange(of: coverQuantityTip)
if let range = range {
    attributedText.addAttributes(attributes, range: range)
}
let lb = UILabel(frame: CGRectMake(0, 0,240, 40))
lb.numberOfLines = 0
lb.attributedText = attributedText

/*
class CoverCallFunctionTool: NSObject {
    public static func loadJsonAndDecode<T: Decodable>(from file: String, to type: T.Type) -> T? {
        guard let bundlePath = Bundle.main.path(forResource: "CoverCall", ofType: "bundle"),
              let bundle = Bundle(path: bundlePath) else {
            return nil
        }
        guard let url =
                bundle.url(forResource: file, withExtension: "json") else { return nil }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            return try decoder.decode(type.self, from: data)
        } catch {
            print("Error decoding JSON: \(error)")
            return nil
        }
    }
    
    static func getRecords<T: Decodable>(to type: T.Type) -> T? {
        let jsonStr =
        """
        {
                "Result": "1",
                "Count": 52,
                "Records": [
                    {
                        "Syb": "CKH80.00I2",
                        "SybClass": "CKH",
                        "SybNo": "00001",
                        "StrPx": 80,
                        "DecInStrikePrice": 2,
                        "DecInPremium": 2,
                        "TickSize": 0.01,
                        "ContractSize": 500,
                        "CCY": "HKD",
                        "Name": "长和 2022-09 80.00 认购",
                        "ExpiryDate": "20220929",
                        "CallPut": "C",
                        "Exchange": "HKG"
                    },
                    {
                        "Syb": "CKH80.00U2",
                        "SybClass": "CKH",
                        "SybNo": "00001",
                        "StrPx": 80,
                        "DecInStrikePrice": 2,
                        "DecInPremium": 2,
                        "TickSize": 0.01,
                        "ContractSize": 500,
                        "CCY": "HKD",
                        "Name": "长和 2022-09 80.00 认沽",
                        "ExpiryDate": "20220929",
                        "CallPut": "P",
                        "Exchange": "HKG"
                    },
                    {
                        "Syb": "CKH82.50I2",
                        "SybClass": "CKH",
                        "SybNo": "00001",
                        "StrPx": 82.5,
                        "DecInStrikePrice": 2,
                        "DecInPremium": 2,
                        "TickSize": 0.01,
                        "ContractSize": 500,
                        "CCY": "HKD",
                        "Name": "长和 2022-09 82.50 认购",
                        "ExpiryDate": "20220929",
                        "CallPut": "C",
                        "Exchange": "HKG"
                    },
                    {
                        "Syb": "CKH82.50U2",
                        "SybClass": "CKH",
                        "SybNo": "00001",
                        "StrPx": 82.5,
                        "DecInStrikePrice": 2,
                        "DecInPremium": 2,
                        "TickSize": 0.01,
                        "ContractSize": 500,
                        "CCY": "HKD",
                        "Name": "长和 2022-09 82.50 认沽",
                        "ExpiryDate": "20220929",
                        "CallPut": "P",
                        "Exchange": "HKG"
                    }
                ]
            }
        """

        guard let jsonData = jsonStr.data(using: .utf8) else { return nil
        }
          
        let decoder = JSONDecoder()
        do {
            let json = try? JSONSerialization.jsonObject(with: jsonData, options: []) as? [String: Any]
            if let userData = try? JSONSerialization.data(withJSONObject: json, options: JSONSerialization.WritingOptions.fragmentsAllowed) {
                let user = try decoder.decode(type.self, from: userData)
                return user
            }
            return nil
        } catch {
            return nil
            print("Error decoding JSON: \(error)")
        }
        return nil
    }
}
*/

public struct StockOptionSearchGetOptionMasterResponse: Codable, Equatable {
    let result, symbolClass: String?
    let lv2: [Lv2]?
    let lv3: [StockOptionOrderEntryHKGOptionMasterRecord]?
}

// MARK: - Lv2
public struct Lv2: Codable, Equatable {
    let expiryDate: String?
}

// MARK: - Lv3
public struct StockOptionOrderEntryHKGOptionMasterRecord: Codable, Equatable {
    let syb, sybClass, sybNo: String?
    let strPx, decInStrikePrice: Decimal?
    let decInPremium: Int?
    let tickSize: Decimal?
    let contractSize: Int?
    let CCY, name, expiryDate, callPut: String?
    let exchange: String?
}

public struct StockOptionOrderEntryHKGStkOptLv3Response: Codable {
    let result: String?
    let count: Int?
    let records: [StockOptionOrderEntryHKGOptionMasterRecord]?
}


// CoverCallFunctionTool.getRecords(to: StockOptionOrderEntryHKGStkOptLv3Response.self)

////Directly extend a method to Array
//extension Array {
//   //The parameter filterCall of this function is a closure with a return value. The model T is passed in and an E type is returned.
//    func handleFilter<E: Equatable>(_ filterCall: (T) -> E) -> [T] {
//       var temp = [T]()
//       for model in self {
//           //Call filterCall to obtain the attribute E that needs to be used for judgment.
//           let identifer = filterCall(model)
//           //The map function is used here to convert the model type array into an E type array to determine
//           // Does identifer already exist? If not, add model to temp.
//           if !temp.map( { filterCall($0) } ).contains(identifer) {
//               temp.append(model)
//           }
//       }
//       return temp
//    }
//}

struct Product: Hashable {
    let name: String
    let price: Int
}
  
let products = [
    Product(name: "Apple", price: 1),
    Product(name: "Banana", price: 2),
    Product(name: "Cherry", price: 1),
    Product(name: "Date", price: 3),
    Product(name: "Elderberry", price: 2)
]
  
let uniquePrices = Dictionary(grouping: products, by: { $0.price })
print(uniquePrices)

let products1 = [
 Product(name: "Product 1", price: 10),
 Product(name: "Product 2", price: 20),
 Product(name: "Product 3", price: 10),
 Product(name: "Product 4", price: 30),
 Product(name: "Product 5", price: 20)
]

let sortedProducts = products1.sorted { $0.price < $1.price }
print(sortedProducts)

let uniqueArray = Set(sortedProducts).compactMap { $0.price }
print(uniqueArray)

//Directly extend a method to Array
extension Array where Element: Codable{
   //The parameter filterCall of this function is a closure with a return value. The model T is passed in and an E type is returned.
    func handleFilter<T: Equatable>(_ filterCall: (T) -> T) -> [T] {
       var temp = [T]()
       for model in self {
           //Call filterCall to obtain the attribute E that needs to be used for judgment.
           let identifer = filterCall(model as! T)
           //The map function is used here to convert the model type array into an E type array to determine
           // Does identifer already exist? If not, add model to temp.
           if !temp.map( { filterCall($0) } ).contains(identifer) {
               temp.append(model as! T)
           }
       }
       return temp
    }
}
//let filterArray = models.handleFilter({$0.price })

struct Model: Codable, Hashable {
 let name: String
 let price: Double
}

let models = [
 Model(name: "Model 1", price: 10.0),
 Model(name: "Model 2", price: 20.0),
 Model(name: "Model 3", price: 30.0),
 Model(name: "Model 4", price: 40.0),
 Model(name: "Model 5", price: 50.0)
]

let models1 = [
 Model(name: "Model 8", price: 10.0),
 Model(name: "Model 6", price: 10.0),
// Model(name: "Model 7", price: 20.0),
// Model(name: "Model 9", price: 90.0),
// Model(name: "Model 10", price: 100.0)
]

Loop1: for model1 in models1 {
    print("----")
    Loop2: for model in models {
        print("model1")
        if model.price == model1.price {
            print(model.price)
            continue Loop1
        }
       
    }
}

let shortLot = "1000"
let shortLotValue = Decimal(string: shortLot)

let array1: [String] = ["String","li"]
print(array1.indices)


let dateFormatter = DateFormatter()
dateFormatter.dateFormat = "HHmm"
dateFormatter.locale = Locale(identifier: "en_HK")
dateFormatter.timeZone = TimeZone(abbreviation: "UTC+08:00")

dateFormatter.date(from: "2024-01-2514点附近生产技术科地方看见林峰可来电是风口浪尖的深刻理解sadjkjkjkl")

class EmthInvSymbolInfoModel: NSObject, Codable {
    
    public var Currency : String!
    public var Exchange : String!
    public var Name1 : String!
    public var Name2 : String!
    public var Symbol : String!
    public var SymbolName : String!
    
    public init(record: NSDictionary) {
        self.Currency = record["Currency"] as? String
        self.Exchange = record["Exchange"] as? String
        self.Name1 = record["Name1"] as? String
        self.Name2 = record["Name2"] as? String
        self.Symbol = record["Symbol"] as? String
        self.SymbolName = record["SymbolName"] as? String
    }
    
    public func filterByMipSearch(text: String) -> Bool {
        return Exchange.contains(text) || Symbol.contains(text) || SymbolName.contains(text)
    }
}

let predicate = NSPredicate(format: "symbol == %@","text")
let predicateSymbolName = NSPredicate(format: "SymbolName == %@","text")
let predicateExchange = NSPredicate(format: "Exchange == %@","text")
let combinedPredicate = NSCompoundPredicate(type: .or, subpredicates: [predicate, predicateSymbolName, predicateExchange])
//let SymbolArray = [
//    EmthInvSymbolInfoModel(record: ["Currency": "HKD", "Exchange": "HKG", "Name1": "1", "Name2": "2", "Symbol": "0001", "SymbolName": "AAAA"]),
//    EmthInvSymbolInfoModel(record: ["Currency": "HKD", "Exchange": "HKG", "Name1": "1", "Name2": "2", "Symbol": "0002", "SymbolName": "BBBB"]),
//    EmthInvSymbolInfoModel(record: ["Currency": "HKD", "Exchange": "HKG", "Name1": "1", "Name2": "2", "Symbol": "0003", "SymbolName": "CCCC"]),
//    EmthInvSymbolInfoModel(record: ["Currency": "HKD", "Exchange": "HKG", "Name1": "1", "Name2": "2", "Symbol": "0004", "SymbolName": "DDDD"]),
//    EmthInvSymbolInfoModel(record: ["Currency": "HKD", "Exchange": "HKG", "Name1": "1", "Name2": "2", "Symbol": "0005", "SymbolName": "EEEE"])
//]
//SymbolArray.filter{ combinedPredicate.evaluate(with: $0) }


func formatDecimal(_ decimal: Decimal, useFiveDecimalPlaces: Bool) -> String {
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    formatter.minimumFractionDigits = 0
    formatter.maximumFractionDigits = useFiveDecimalPlaces ? 5 : 2 // 根据条件设置小数位数
    formatter.roundingMode = .down // 根据需要设置四舍五入模式
      
    return formatter.string(for: decimal) ?? "0" // 如果格式化失败，则返回"0"
}
  

let useFracShare: Bool = true // 假设这是从某处获取的布尔值，表示是否使用碎股
  

let cumQty: Decimal = Decimal(string: "0.00000")! // 假设这是从某处获取的Decimal值

let cumQty1: Decimal = Decimal(string: "1.120000")! // 假设这是从某处获取的Decimal值

let cumQty2: Decimal = Decimal(string: "0.70300")! // 假设这是从某处获取的Decimal值
// 根据useFracShare的值来决定是否使用5位小数
let formattedCumQty = formatDecimal(cumQty, useFiveDecimalPlaces: useFracShare && cumQty > Decimal(0))
let formattedCumQty1 = formatDecimal(cumQty1, useFiveDecimalPlaces: useFracShare && cumQty1 > Decimal(0))
let formattedCumQty2 = formatDecimal(cumQty2, useFiveDecimalPlaces: useFracShare && cumQty2 > Decimal(0))
print(formattedCumQty) // 输出格式化后的字符串
print(formattedCumQty1) // 输出格式化后的字符串
print(formattedCumQty2) // 输出格式化后的字符串

decimalToString(decimal: cumQty)
decimalToString(decimal: cumQty1)
decimalToString(decimal: cumQty2)
func decimalToString(decimal: Decimal?, decimalPlace: Int = 5) -> String {
    guard let decimal = decimal else {
        return "-"
    }
    let formatter = NumberFormatter()
    formatter.locale = Locale(identifier: "en_HK")
    formatter.numberStyle = .decimal
    formatter.groupingSeparator = ","
    formatter.decimalSeparator = "."
    formatter.groupingSize = 3
    formatter.usesGroupingSeparator = true
    formatter.minimumFractionDigits = 0
    formatter.maximumFractionDigits = decimalPlace
    formatter.minimumIntegerDigits = 1
    return formatter.string(from: NSDecimalNumber(decimal: decimal)) ?? ""
}
