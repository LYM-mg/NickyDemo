//
//  String+Extension.swift
//  NickyDemo
//
//  Created by 刘远明 on 3/21/24.
//

import UIKit

public extension String {
    func toDouble(digit: Int) -> Double {
        if !isEmpty {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.usesGroupingSeparator = true
            formatter.groupingSeparator = ","
            formatter.groupingSize = 3
            formatter.maximumFractionDigits = digit
            formatter.minimumFractionDigits = digit
            formatter.locale = Locale(identifier: "en_HK")
            if let s = formatter.number(from: removeSpecialCharater()) {
                return s.doubleValue
            }
        }
        return 0
    }

    /// remove Special Character except .+-
    private func removeSpecialCharater() -> String {
        let allowedCharset = CharacterSet
            .decimalDigits
            .union(CharacterSet(charactersIn: ".+-"))

        return String(unicodeScalars.filter(allowedCharset.contains))
    }
}


// MARK: - ChiefX Use
extension String {
    func toNumber() -> NSNumber {
        var str = self
        str = str.replace(",", "")
        str = str.replace("%", "")
        let formatter = NumberFormatter()
        formatter.usesGroupingSeparator = false
        formatter.currencySymbol = ""
        formatter.numberStyle = .decimal
        formatter.locale = Locale(identifier: "en_HK")
        return formatter.number(from: str) ?? 0
    }
    
    //TODO: Rename toDouble
    /// this default digit is 3.(warning)
    func getDoubleValueFromString(digit: Int = 3) -> Double {
        if !isEmpty {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.usesGroupingSeparator = true
            formatter.groupingSeparator = ","
            formatter.groupingSize = 3
            formatter.maximumFractionDigits = digit
            formatter.minimumFractionDigits = digit
            formatter.locale = Locale(identifier: "en_HK")
            if let s = formatter.number(from: (removeSpecialCharater())) {
                return s.doubleValue
            }
        }
        return 0
    }
    
    func getDecimalValueFromString(digit: Int = 3) -> Decimal {
        if !isEmpty {
            return Decimal(string: getDoubleValueFromString(digit: digit).description) ?? 0
        }
        return 0
    }
    
    func trimLeadingZeroForSymbol() -> String {
        let characterSet: CharacterSet = CharacterSet(charactersIn: "0")
        guard let index = firstIndex(where: { !CharacterSet(charactersIn: String($0)).isSubset(of: characterSet) }) else {
            return self
        }
        
        return String(self[index...])
    }
    
    func trimingLeadingSpaces(using characterSet: CharacterSet = .whitespacesAndNewlines) -> String {
        guard let index = firstIndex(where: { !CharacterSet(charactersIn: String($0)).isSubset(of: characterSet) }) else {
            return self
        }
        
        return String(self[index...])
    }
    
    func padLeadingZeroForSymbol() -> String {
        if count < 5 {
            let tempStr = "00000"
            return tempStr.replacingCharacters(in: Range(NSMakeRange(5 - count, count), in: tempStr)!, with: self)
        } else {
            return self
        }
    }
    
    func priceStyle(decimalFontSize : CGFloat,pointFontSize : CGFloat) -> NSMutableAttributedString{
        let mutableAttributedString : NSMutableAttributedString = NSMutableAttributedString.init()
        let decimalContent: String  = components(separatedBy: ".")[0]  // 小數點前內容
        let pointContent: String  = "."+components(separatedBy: ".")[1] // 小數點後內容
        mutableAttributedString.append(NSAttributedString.init(string: decimalContent.getDoubleValueFromString().getDisplayQuantityWithDigits(), attributes:[kCTFontAttributeName as NSAttributedString.Key:UIFont.systemFont(ofSize: decimalFontSize)]))
        mutableAttributedString.append(NSAttributedString.init(string: pointContent, attributes:[kCTFontAttributeName as NSAttributedString.Key:UIFont.systemFont(ofSize: pointFontSize)]))
        return mutableAttributedString
    }
    
    func hiddenStyle1(pointFontSize : CGFloat)  -> NSMutableAttributedString{
        let mutableAttributedString : NSMutableAttributedString = NSMutableAttributedString.init()
        let content = "* * * * *"
        mutableAttributedString.append(NSAttributedString.init(string: content, attributes:[kCTFontAttributeName as NSAttributedString.Key:UIFont.systemFont(ofSize: pointFontSize)]))
        return mutableAttributedString
    }
    
    func hiddenStyle2(pointFontSize : CGFloat)  -> NSMutableAttributedString{
        let mutableAttributedString : NSMutableAttributedString = NSMutableAttributedString.init()
        let content = "* * *"
        mutableAttributedString.append(NSAttributedString.init(string: content, attributes:[kCTFontAttributeName as NSAttributedString.Key:UIFont.systemFont(ofSize: pointFontSize)]))
        return mutableAttributedString
    }

    func SizeOf_String(font: UIFont) -> CGSize {
        let fontAttribute = [NSAttributedString.Key.font: font]
        let size = self.size(withAttributes: fontAttribute)  // for Single Line
        return size;
    }

    func validateEmail() -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        var aRange = NSRange()
        
        if emailPred.evaluate(with: self) {
            if let range = (self as NSString?)?.range(of: ".", options: .backwards, range: NSRange(location: 0, length: count )) {
                aRange = range
            }
            let indexOfDot = aRange.location
            if aRange.location != NSNotFound {
                var topLevelDomain = (self as NSString?)?.substring(from: indexOfDot)
                topLevelDomain = topLevelDomain?.lowercased()
                let TLD : Set = Set([".aero", ".asia", ".biz", ".cat", ".com", ".coop", ".edu", ".gov", ".info", ".int", ".jobs", ".mil", ".mobi", ".museum", ".name", ".net", ".org", ".pro", ".tel", ".travel", ".ac", ".ad", ".ae", ".af", ".ag", ".ai", ".al", ".am", ".an", ".ao", ".aq", ".ar", ".as", ".at", ".au", ".aw", ".ax", ".az", ".ba", ".bb", ".bd", ".be", ".bf", ".bg", ".bh", ".bi", ".bj", ".bm", ".bn", ".bo", ".br", ".bs", ".bt", ".bv", ".bw", ".by", ".bz", ".ca", ".cc", ".cd", ".cf", ".cg", ".ch", ".ci", ".ck", ".cl", ".cm", ".cn", ".co", ".cr", ".cu", ".cv", ".cx", ".cy", ".cz", ".de", ".dj", ".dk", ".dm", ".do", ".dz", ".ec", ".ee", ".eg", ".er", ".es", ".et", ".eu", ".fi", ".fj", ".fk", ".fm", ".fo", ".fr", ".ga", ".gb", ".gd", ".ge", ".gf", ".gg", ".gh", ".gi", ".gl", ".gm", ".gn", ".gp", ".gq", ".gr", ".gs", ".gt", ".gu", ".gw", ".gy", ".hk", ".hm", ".hn", ".hr", ".ht", ".hu", ".id", ".ie", " No", ".il", ".im", ".in", ".io", ".iq", ".ir", ".is", ".it", ".je", ".jm", ".jo", ".jp", ".ke", ".kg", ".kh", ".ki", ".km", ".kn", ".kp", ".kr", ".kw", ".ky", ".kz", ".la", ".lb", ".lc", ".li", ".lk", ".lr", ".ls", ".lt", ".lu", ".lv", ".ly", ".ma", ".mc", ".md", ".me", ".mg", ".mh", ".mk", ".ml", ".mm", ".mn", ".mo", ".mp", ".mq", ".mr", ".ms", ".mt", ".mu", ".mv", ".mw", ".mx", ".my", ".mz", ".na", ".nc", ".ne", ".nf", ".ng", ".ni", ".nl", ".no", ".np", ".nr", ".nu", ".nz", ".om", ".pa", ".pe", ".pf", ".pg", ".ph", ".pk", ".pl", ".pm", ".pn", ".pr", ".ps", ".pt", ".pw", ".py", ".qa", ".re", ".ro", ".rs", ".ru", ".rw", ".sa", ".sb", ".sc", ".sd", ".se", ".sg", ".sh", ".si", ".sj", ".sk", ".sl", ".sm", ".sn", ".so", ".sr", ".st", ".su", ".sv", ".sy", ".sz", ".tc", ".td", ".tf", ".tg", ".th", ".tj", ".tk", ".tl", ".tm", ".tn", ".to", ".tp", ".tr", ".tt", ".tv", ".tw", ".tz", ".ua", ".ug", ".uk", ".us", ".uy", ".uz", ".va", ".vc", ".ve", ".vg", ".vi", ".vn", ".vu", ".wf", ".ws", ".ye", ".yt", ".za", ".zm", ".zw"])
                if let _topLevelDomain = topLevelDomain, TLD.contains(_topLevelDomain) {
                    return true
                }
            }
        }
        return false
    }
    
    func isAmountValid() -> Bool {
        let amount = replacingOccurrences(of: ",", with: "")
        let amountRegexPattern = "^[0-9]{1,10}(.[0-9]{1,2})?$"
        let amountRegex = try? NSRegularExpression(pattern: amountRegexPattern, options: .caseInsensitive)
        let num = amountRegex?.numberOfMatches(in: amount, options: .reportCompletion, range: NSRange(location: 0, length: amount.count)) ?? 0
        if num == 0 {
            return false
        }
        if (amount == "0") || (amount == "0.0") || (amount == "0.00") {
            return false
        }
        return true
    }
        
    func amountAttributedString(integerFont: UIFont, fractionalFont: UIFont) -> NSMutableAttributedString {
        let attrStr = NSMutableAttributedString(string: self)
        if !isAmountValid() && (self != "0.00") {
            return attrStr
        }
        let splitArray = components(separatedBy: ".")
        if splitArray.count > 1 {
            let integerLength = splitArray[0].count
            attrStr.addAttribute(.font, value: integerFont, range: NSRange(location: 0, length: integerLength))
            attrStr.addAttribute(.font, value: fractionalFont, range: NSRange(location: integerLength, length: (self as NSString).length - integerLength))
        }

        return attrStr
    }
    
    func charAt(at: Int) -> Character {
        let charIndex = index(startIndex, offsetBy: at)
        return self[charIndex]
    }
    
    func containsInvalidRegexChars() -> Bool {
        let charset = CharacterSet(charactersIn: "()[]{}")
        
        return rangeOfCharacter(from: charset) != nil
    }
    
    var htmlToAttributedString: NSMutableAttributedString? {
        guard let data = data(using: .utf8) else { return NSMutableAttributedString() }
        do {
            return try NSMutableAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding:String.Encoding.utf8.rawValue, ], documentAttributes: nil)
        } catch {
            return NSMutableAttributedString()
        }
        
    }
    var htmlToString: String {
        return htmlToAttributedString?.string ?? ""
    }
    
    func customStyleHtmlToString(textColor: UIColor) -> NSMutableAttributedString {
        let text = htmlToAttributedString
        text?.addAttributes([
            NSAttributedString.Key.foregroundColor: textColor
        ], range: NSRange.init(location: 0, length: htmlToAttributedString?.length ?? 0 ))
        return text ?? NSMutableAttributedString()
    }
    
    func customStyleHtmlToString(color: UIColor, isBold: Bool = false) -> NSMutableAttributedString {
        let text = htmlToAttributedString
        text?.addAttributes([
            NSAttributedString.Key.foregroundColor : color,
            NSAttributedString.Key.font : isBold ? UIFont.boldSystemFont(ofSize: 12) : UIFont.systemFont(ofSize: 12),
        ], range: NSRange.init(location: 0, length: htmlToAttributedString?.length ?? 0 ))
        return text ?? NSMutableAttributedString()
    }
    
    func customStyleHtmlToString(color: UIColor, font: UIFont) -> NSMutableAttributedString {
        let text = htmlToAttributedString
        text?.addAttributes([
            NSAttributedString.Key.foregroundColor: color,
            NSAttributedString.Key.font: font,
        ], range: NSRange.init(location: 0, length: htmlToAttributedString?.length ?? 0 ))
        return text ?? NSMutableAttributedString()
    }
    
    func customStyleHtmlToStringWithUnderLine(color: UIColor) -> NSMutableAttributedString {
        let text = htmlToAttributedString
        text?.addAttributes([
            NSMutableAttributedString.Key.foregroundColor : color,
            NSMutableAttributedString.Key.font : UIFont.systemFont(ofSize: 12),
            NSMutableAttributedString.Key.underlineStyle : NSUnderlineStyle.single.rawValue
        ], range: NSRange.init(location: 0, length: text?.length ?? 0 ))
        
        return text ?? NSMutableAttributedString()
    }
    
   
    
    func ShowDefaultText() -> String {
        if !isEmpty {
            return self
        }
        return "-"
    }
    
    func indexInt(of char: Character) -> Int? {
        return firstIndex(of: char)?.utf16Offset(in: self)
    }
    
    
    
    var jsonDictionary: [String: Any]? {
        if let data = data(using: .utf8) {
            do {
                return try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
            } catch {
                print(error.localizedDescription)
            }
        }
        return nil
    }
    
    func format(_ arguments: CVarArg...) -> String {
        let args = arguments.map {
            if let arg = $0 as? Int { return String(arg) }
            if let arg = $0 as? Float { return String(arg) }
            if let arg = $0 as? Double { return String(arg) }
            if let arg = $0 as? Int64 { return String(arg) }
            if let arg = $0 as? String { return String(arg) }
            if let arg = $0 as? Character { return String(arg) }
            
            return ""
            } as [CVarArg]
        
        return String.init(format: self, arguments: args)
    }
    
    func getDateFromString(format : String) -> Date{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        dateFormatter.locale = Locale(identifier: "en_HK")
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC+08:00")
        return dateFormatter.date(from: self) ?? Date.init()
    }
}

public extension String {
    func containsCaseInsensitive(_ other: String) -> Bool {
        return range(of: other, options: .caseInsensitive) != nil
    }
}


extension String {
    public func removeSuffix(_ str: String) -> String {
        var tempStr = self
        while tempStr.hasSuffix(str) {
            tempStr.removeLast()
        }
        return tempStr
    }
    
    /// fill suffix with string
    /// e.g.
    /// 1. abc fill with 0, totalLength = 6, will return abc000
    /// 2. abcdefg fill will 0, totalLength = 6, will return abcdefg
    public func fillSuffix(with str: String, minTotalLength: Int) -> String {
        var content = self
        while content.count < minTotalLength {
            content.append(str)
        }
        return content
    }
    
    // MARK: - Date
    public func toDate(_ format: String, timeZone: TimeZone? = nil) -> Date? {
        let dateFormat = DateFormatter()
        dateFormat.dateFormat = format
        dateFormat.timeZone = timeZone
        return dateFormat.date(from: self)
    }
    
    public func toDateString(fromFormat: String, toFormat : String) -> String? {
        if let date = toDate(fromFormat) {
            let dateFormat = DateFormatter()
            dateFormat.dateFormat = toFormat
            return dateFormat.string(from: date)
        }
        return nil
    }
    
    
    // MARK: - Decimal
    
    /// calculate the number of decimal places
    /// - Returns: e.g. "0.001" will return 3
    public func decimalPlaces() -> Int {
        if contains("."), let places = components(separatedBy: ".").last?.count {
            return places
        } else {
            return 0
        }
    }
    
    ///  make decimal format
    /// - Parameter fractionDigits: decimal places
    /// - Returns: e.g. "1000" will retrun "1,000"
    public func toDecimalFormat(_ fractionDigits: Int = 2) -> String {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "en_HK")
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = fractionDigits
        formatter.maximumFractionDigits = fractionDigits
        if let decimal = formatter.number(from: self) {
            return formatter.string(from: decimal) ?? self
        } else {
            return self
        }
    }
    
    public func toDecimal() -> NSDecimalNumber {
        return NSDecimalNumber(string: self)
    }
    
    public var asDecimal: Decimal? {
        let `self` = self.removeSeparator()
        if let _ = Double(self), let value = Decimal(string: self)  {
            return value
            
        } else if let valueWithUnit = asDecimalWithUnit {
            return valueWithUnit
            
        } else {
            return nil
        }
    }
    
    /// e.g. 1k will be 1000
    private var asDecimalWithUnit: Decimal? {
        let multiplier: Decimal
        let strippedValue: String
        
        if hasSuffix("K") {
            multiplier = 1_000
            strippedValue = replacingOccurrences(of: "K", with: "")
            
        } else if hasSuffix("M") {
            multiplier = 1_000_000
            strippedValue = replacingOccurrences(of: "M", with: "")
            
        } else {
            return Decimal(string: self)
        }
        
        guard let _ = Double(strippedValue), let value = Decimal(string: strippedValue) else { return nil }
        return value * multiplier
    }
    
    /// remove format
    /// - Returns: e.g. "1,000" will return "1000"
    public func removeSeparator() -> String {
        replacingOccurrences(of: ",", with: "")
    }
    
    
    public func calculateTextWidth(wtih fontSize: CGFloat, isBold: Bool = false) -> CGFloat {
        var dict: NSDictionary = NSDictionary()
        if (isBold) {
            dict = NSDictionary(object: UIFont.boldSystemFont(ofSize: fontSize),forKey: NSAttributedString.Key.font as NSCopying)
        } else {
            dict = NSDictionary(object: UIFont.systemFont(ofSize: fontSize),forKey: NSAttributedString.Key.font as NSCopying)
        }
        
        let rect: CGRect = (self as NSString).boundingRect(with: CGSize(width: CGFloat(MAXFLOAT), height: fontSize),
                                                           options: [NSStringDrawingOptions.truncatesLastVisibleLine,
                                                                     NSStringDrawingOptions.usesFontLeading,
                                                                     NSStringDrawingOptions.usesLineFragmentOrigin],
                                                           attributes: dict as? [NSAttributedString.Key : Any] ,
                                                           context: nil)
        return rect.size.width
    }
    
    public func calculateTextHeight(with labelWidth: CGFloat, fontSize: CGFloat, isBold: Bool = false) -> CGFloat {
        var dict: NSDictionary = NSDictionary()
        if (isBold) {
            dict = NSDictionary(object: UIFont.boldSystemFont(ofSize: fontSize),forKey: NSAttributedString.Key.font as NSCopying)
        } else {
            dict = NSDictionary(object: UIFont.systemFont(ofSize: fontSize),forKey: NSAttributedString.Key.font as NSCopying)
        }
        
        let rect: CGRect = (self as NSString).boundingRect(with: CGSize(width: labelWidth, height: CGFloat(MAXFLOAT)),
                                                           options: [NSStringDrawingOptions.truncatesLastVisibleLine,
                                                                     NSStringDrawingOptions.usesFontLeading,
                                                                     NSStringDrawingOptions.usesLineFragmentOrigin],
                                                           attributes: dict as? [NSAttributedString.Key : Any] ,
                                                           context: nil)
        return rect.size.height
    }

    public func replaceStr(_ target: String, _ withString: String) -> String {
        return replacingOccurrences(of: target, with: withString, options: NSString.CompareOptions.literal, range: nil)
    }
}


// MARK: strong to attributedText
public extension String {
    func convertToHighlightAttributedText(with highlight: String?,
                                          highlightColor: UIColor,
                                          normalColor: UIColor,
                                          font: UIFont,
                                          highlightFont: UIFont? = nil) -> NSMutableAttributedString {
        let attributedText = NSMutableAttributedString(string: self, attributes: [
            .foregroundColor: normalColor,
            .font: font
        ])
        
        if let highlight = highlight {
            var searchStartIndex = startIndex
            while let range = range(of: highlight, options: [], range: searchStartIndex..<endIndex) {
                let nsRange = NSRange(range, in: self)
                attributedText.addAttribute(.foregroundColor, value: highlightColor, range: nsRange)
                if let highlightFont = highlightFont {
                    attributedText.addAttribute(.font, value: highlightFont, range: nsRange)
                }
                searchStartIndex = range.upperBound
            }
        }
        
        return attributedText
    }
}

public extension String {
    
    func symbolWithPreZero() -> String? {
        var newSymbol = self
        let diffCount = 5 - count
        for _ in 0..<diffCount {
            newSymbol = "0" + newSymbol
        }
        return newSymbol
    }

    func isInteger() -> Bool {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        if let number = formatter.number(from: self) {
            let decimal = number.decimalValue
            return decimal.isInteger()
        }
        return false
    }
    
    /// extract date from string
    /// - Parameter pattern: date pattern
    /// - Returns: string
    /// e.g. if "2024-09-30T00:00:00+08:00", will return 2024-09-30
    func extractDate(withPattern pattern: String = "\\d{4}-\\d{2}-\\d{2}") -> String? {
        do {
            let regex = try NSRegularExpression(pattern: pattern, options: [])
            let range = NSRange(location: 0, length: utf16.count)
            if let match = regex.firstMatch(in: self, options: [], range: range) {
                let dateRange = match.range(at: 0)
                if let swiftRange = Range(dateRange, in: self) {
                    return String(self[swiftRange])
                }
            }
        } catch {
            print("Failed to create regex: \(error.localizedDescription)")
        }
        return nil
    }
    
    /// timestamp convert to date
    /// e.g. 1710774517651 -> 2024-09-30
    func timestampToDate() -> Date? {
        guard let timestamp = Double(self) else { return nil }
        let divisor = count > 10 ? 1000.0 : 1.0
        return Date(timeIntervalSince1970: timestamp / divisor)
    }
   
}

// MARK: - Redis channel
public extension String {
    var getOptionSymbolComponent: String? {
        let components = components(separatedBy: "_STKOP_")
        return components.last
    }
    
    var getStockSymbolComponent: String? {
        let components = components(separatedBy: "_STK_")
        return components.last
    }
}

extension String {
    public func maxLength(_ length:Int)-> String{
        if (self.count > length)
        {
            let index = self.index(self.startIndex, offsetBy: length)
            return String(self[..<index])
        }
        return self
    }
    
    public func base64Encoded() -> String? {
        return data(using: .utf8)?.base64EncodedString()
    }
    
    public func base64Decoded() -> String? {
        guard let data = Data(base64Encoded: self) else { return nil }
        return String(data: data, encoding: .utf8)
    }
    
    public func contains(_ find: String) -> Bool{
        return self.range(of: find) != nil
    }
    
    public func containsIgnoringCase(_ find: String) -> Bool{
        return self.range(of: find, options: .caseInsensitive) != nil
    }
        
    subscript(_ range: NSRange) -> String {
        let start = self.index(self.startIndex, offsetBy: range.lowerBound)
        let end = self.index(self.startIndex, offsetBy: range.upperBound)
        let subString = self[start..<end]
        return String(subString)
    }
    
    public func replace(_ target: String, _ withString: String) -> String
    {
        return self.replacingOccurrences(of: target, with: withString, options: NSString.CompareOptions.literal, range: nil)
    }
    
    public func equalsIgnoreCase(_ target: String) -> Bool {
        return self.caseInsensitiveCompare(target) == ComparisonResult.orderedSame
    }
    
    public func isTrue() -> Bool {
        return self.equalsIgnoreCase("Y") || self.equalsIgnoreCase("1") || self.equalsIgnoreCase("TRUE")
            || self.equalsIgnoreCase("YES")
    }
    
    func truncate(length: Int, trailing: String = "...") -> String {
        return (self.count > length) ? self.prefix(length) + trailing : self
    }
}
