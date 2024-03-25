//
//  Double+Extensions.swift
//  NickyDemo
//
//  Created by 刘远明 on 3/21/24.
//

import UIKit

extension Double {
    public func withCommas () -> String? {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = NumberFormatter.Style.decimal
        return numberFormatter.string(from: NSNumber(value:self));
    }
    
    public func roundToDecimalPlaces(_ places:Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
    
    public func roundUp(_ places:Int) -> Double {
        let factor = roundFactor(places)
        var temp = self
        temp = temp * factor
        temp = ceil(temp)
        temp = temp / factor
        return temp
    }
    
    public func roundDown(_ places:Int) -> Double{
        let factor = roundFactor(places)
        var temp = self
        temp = temp * factor
        temp = floor(temp)
        temp = temp / factor
        return temp
    }
}

private func roundFactor (_ places : Int) -> Double {
    var factor = 1.0
    var temp = places
    if (places < 0)
    {
        temp = -1 * places;
        for _ in 0..<temp
        {
            factor = factor / 10.0;
        }
    }
    else
    {
        for _ in 0..<temp
        {
            factor = factor * 10.0;
        }
    }
    return factor
}

extension Double {
    func reduceScale(to places: Int) -> Double {
        let multiplier = pow(10, Double(places))
        let newDecimal = multiplier * self // move the decimal right
        let truncated = Double(Int(newDecimal)) // drop the fraction
        let originalDecimal = truncated / multiplier // move the decimal back
        return originalDecimal
    }
}


func formatNumber(_ n: Int) -> String {
    let num = abs(Double(n))
    let sign = (n < 0) ? "-" : ""

    switch num {
        case 1_000_000_000_000...:
            var formatted = num / 1_000_000_000_000
            formatted = formatted.reduceScale(to: 1)
            return "\(sign)\(formatted)T"
        case 1_000_000_000...:
            var formatted = num / 1_000_000_000
            formatted = formatted.reduceScale(to: 1)
            return "\(sign)\(formatted)B"

        case 1_000_000...:
            var formatted = num / 1_000_000
            formatted = formatted.reduceScale(to: 1)
            return "\(sign)\(formatted)M"

        case 1_000...:
            var formatted = num / 1_000
            formatted = formatted.reduceScale(to: 1)
            return "\(sign)\(formatted)K"

        case 0...:
            return "\(n)"

        default:
            return "\(sign)\(n)"
    }
}

extension Double {
    
//    public func formatttedAbbrDoubleChinessLocalizedString(doubleValue d: Double, formatter :NumberFormatter, _locale :CXLocalizable) -> String {
//        var newWord: String = ""
//        if (d / 100_000_000) >= 1 {
//            if let word = formatter.string(from: NSNumber(value: d / 100_000_000)) {
//                newWord = word + _locale.localizedString("100M")
//            }
//        } else if (d / 10_000_000) >= 1 {
//            if let word = formatter.string(from: NSNumber(value: d / 10_000_000)) {
//                newWord = word + _locale.localizedString("10M")
//            }
//        } else if (d / 1_000_000) >= 1 {
//            if let word = formatter.string(from: NSNumber(value: d / 1_000_000)) {
//                newWord = word + _locale.localizedString("M")
//            }
//        } else if (d / 10_000) >= 1 {
//            if let word = formatter.string(from: NSNumber(value: d / 10_000)) {
//                newWord = word + _locale.localizedString("10K")
//            }
//        }
//        return newWord
//    }
    
//    public func formatttedAbbrDoubleEnLocalizedString(doubleValue d: Double, formatter :NumberFormatter, _locale :CXLocalizable) -> String {
//        var newWord: String = ""
//        if (d / 1_000_000_000_000) >= 1 {
//            if let word = formatter.string(from: NSNumber(value: d / 1_000_000_000_000)) {
//                newWord = word + _locale.localizedString("T")
//            }
//        } else if (d / 1_000_000_000) >= 1 {
//            if let word = formatter.string(from: NSNumber(value: d / 1_000_000_000)) {
//                newWord = word + _locale.localizedString("B")
//            }
//        } else if (d / 1_000_000) >= 1 {
//            if let word = formatter.string(from: NSNumber(value: d / 1_000_000)) {
//                newWord = word + _locale.localizedString("M")
//            }
//        } else if (d / 1_000) >= 1 {
//            if let word = formatter.string(from: NSNumber(value: d / 1_000)) {
//                newWord = word + _locale.localizedString("K")
//            }
//        }
//        return newWord
//    }
    
    // if language == en, localizedString just T/B/M/K
    // if language == zh-Hant/zh-Hans, localizedString just 萬/百萬/千萬/億
//    public func formatttedAbbrDoubleLocalizedString(_ locale :CXLocalizable = LocalizationManager.shared, decimalPlaces: Int = 2, hadAbbr: Bool = true, showSign: Bool = false, defaultString: String = "") -> String {
//        
//        if isNaN {
//            return defaultString
//        }
//        
//        let formatter = NumberFormatter()
//        formatter.usesGroupingSeparator = true
//        formatter.numberStyle = .none
//        formatter.roundingMode = .halfUp
//        formatter.maximumFractionDigits = decimalPlaces
//        formatter.minimumFractionDigits = decimalPlaces
//        formatter.currencySymbol = ""
//        formatter.groupingSeparator = ","
//        formatter.groupingSize = 3
//        formatter.locale = Locale(identifier: "en_HK")
//
//        var d = self
//        var newWord: String = ""
//        var isNegative: Bool = false
//        if d < 0 {
//            isNegative = true
//            d = d * -1
//        }
//
//        if hadAbbr {
//            let _locale = locale as! LocalizationManager
//            switch _locale.getCurrentLocale() {
//            case "zh-Hans", "zh-Hant":
//                newWord = formatttedAbbrDoubleChinessLocalizedString(doubleValue: d, formatter: formatter, _locale: _locale)
//            default:
//                newWord = formatttedAbbrDoubleEnLocalizedString(doubleValue: d, formatter: formatter, _locale: _locale)
//            }
//        }
//
//        if newWord.isEmpty {
//            newWord = formatter.string(from: NSNumber(value: d)) ?? ""
//        }
//        
//        if newWord.isEmpty {
//            return defaultString
//        }
//        
//        if isNegative {
//            return "-" + newWord
//        } else {
//            return showSign ? "+" : "" + newWord
//        }
//    }
    
}


// MARK: - Double+CHFDouble migrate ChiefX
public extension Double {
    // MARK: - Get NSNumber

    func toNumber() -> NSNumber {
        return NSDecimalNumber(decimal: Decimal(rounded(toPlaces: 6)))
    }
    
    // MARK: - NSNumber Method
    func getFormattedString(Digits: Int = 2) -> String {
        return toNumber().getFormattedString(Digits: Digits)
    }
    
    func getFormattedString(Digits: Int = 2, showSign: Bool = false) -> String {
        return toNumber().getFormattedString(Digits: Digits, showSign: showSign)
    }
    
    func getDisplayPercentage(Digits: Int = 2 , showSign: Bool = false, zeroShowSign: Bool = true) -> String {
        return toNumber().getDisplayPercentage(Digits: Digits , showSign: showSign, zeroShowSign: zeroShowSign)
    }
    
    func getDisplayPrice(exchange: String, needDigits: Bool = false, digits: Int = 4) -> String {
        return toNumber().getDisplayPrice(exchange: exchange, needDigits: needDigits, digits: digits)
    }
    
    func getDisplayPriceChange(exchange: String) -> String {
        return toNumber().getDisplayPriceChange(exchange: exchange)
    }
    
    func getDisplayAmount() -> String {
        return toNumber().getDisplayAmount()
    }
    
    func getDisplayCeilingAmount() -> String {
        return toNumber().getDisplayCeilingAmount()
    }
    
    func getDisplayQuantity() -> String {
        return toNumber().getDisplayQuantity()
    }
    
    func getDisplayQuantityWithDigits(Digits: Int = 0) -> String {
        return toNumber().getDisplayQuantityWithDigits(Digits: Digits)
    }
    
    func getDisplayRatio() -> String {
        return toNumber().getDisplayRatio()
    }
    
    func getDisplayIndexPrice(exchange: String) -> String {
        return toNumber().getDisplayIndexPrice(exchange: exchange)
    }
    
    func getDisplayIndexPriceChange(exchange: String) -> String {
        return toNumber().getDisplayIndexPriceChange(exchange: exchange)
    }
    
    // MARK: - Double Method

    func rounded(toPlaces places:Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
    
    func roundDown(toPlaces places:Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded(.down) / divisor
    }
}
