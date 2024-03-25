//
//  NSNumber+Extension.swift
//  NickyDemo
//
//  Created by 刘远明 on 3/21/24.
//

import UIKit
import Foundation

fileprivate extension NumberFormatter {
    static let `default`: NumberFormatter = NumberFormatter()
}

enum NumberFormatOption {
    case showPlusSign
    case showMinusSign
    case showPercent
}

extension NSNumber {
    func toStringWithOptions(options: Set<NumberFormatOption>, decimalPlace: Int?, market: EPMarket, roundMode: NumberFormatter.RoundingMode = .halfUp) -> String? {
        let formatter = NumberFormatter()
        formatter.roundingMode = roundMode
        formatter.nilSymbol = ""
        formatter.notANumberSymbol = ""
        formatter.locale = Locale(identifier: "en") // market.formatterLocale

        if let dp = decimalPlace {
            formatter.minimumFractionDigits = dp
            formatter.maximumFractionDigits = dp
        }

        if options.contains(.showPercent) {
            formatter.numberStyle = .percent
            formatter.multiplier = 1
        } else {
            formatter.numberStyle = .decimal
        }

        if doubleValue > 0, options.contains(.showPlusSign) {
            formatter.positivePrefix = formatter.plusSign
        }

        if doubleValue < 0, options.contains(.showMinusSign) {
            formatter.negativePrefix = formatter.minusSign
        }

        return formatter.string(from: self)
    }
}


// MARK: - NSNumber+CHFNumber migrate ChiefX
public extension NSNumber {
    func getFormattedString(Digits: Int = 2, showSign: Bool = false) -> String {
        let formatter = NumberFormatter.default
        formatter.usesGroupingSeparator = false
        formatter.currencySymbol = ""
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = Digits
        formatter.minimumFractionDigits = Digits
        formatter.roundingMode = .halfUp
        formatter.locale = Locale(identifier: "en_HK")
        if let s = formatter.string(from:self) {
            let temp = formatter.string(from: NSNumber(value: Double(0)))
            if let temp = temp, s == "-\(temp)" {
                return "\(temp)"
            }
            if showSign {
                if doubleValue >= 0 {
                    return "+\(s)"
                } else {
                    return "\(s)"
                }
            } else {
                return "\(s)"
            }
        }
        return ""
    }
    
    func getDisplayPercentage(Digits: Int = 2, showSign: Bool = false, zeroShowSign: Bool = true) -> String {
        let formatter = NumberFormatter.default
        formatter.usesGroupingSeparator = false
        formatter.currencySymbol = ""
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = Digits
        formatter.minimumFractionDigits = Digits
        formatter.roundingMode = .halfUp
        formatter.locale = Locale(identifier: "en_HK")
        if let s = formatter.string(from: NSNumber(value: doubleValue)) {
            if showSign {
                if doubleValue > 0 {
                    return "+\(s)%"
                } else if doubleValue == 0 {
                    if zeroShowSign {
                        return "+\(s)%"
                    } else {
                        return "\(s)%"
                    }
                } else {
                    return "\(s)%"
                }
            }else{
                return "\(s)%"
            }
        }else{
            return "-"
        }
    }
    
    func getDisplayPrice(exchange: String, needDigits: Bool = false, digits: Int = 4) -> String {
        let formatter = NumberFormatter()
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = digits
        formatter.minimumFractionDigits = digits
        formatter.currencySymbol = ""
        formatter.roundingMode = .halfUp
        formatter.locale = Locale(identifier: "en_HK")
        if let s = formatter.string(from: self){
            return s
        }
        return ""
    }
    
    func getDisplayPriceChange(exchange: String) -> String {
        let formatter = NumberFormatter.default
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 3
        formatter.minimumFractionDigits = 3
        formatter.currencySymbol = ""
        formatter.locale = Locale(identifier: "en_HK")
        formatter.roundingMode = .halfUp
        if let s = formatter.string(from: self ) , !s.isEmpty{
            if doubleValue >= 0 {
                return "+\(s)"
            }else{
                return s
            }
        }
        return ""
    }
    
    func getDisplayAmount() -> String {
        let formatter = NumberFormatter.default
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        formatter.currencySymbol = ""
        formatter.locale = Locale(identifier: "en_HK")
        formatter.roundingMode = .halfUp
        if let s = formatter.string(from: self){
            return s
        }
        return ""
    }
    
    // seems DonutChartView -> SCIPieSegment -> value rounding is ceiling, so need to align with DonutChartInfoView, check ticket CTMA-712 for more detail
    func getDisplayCeilingAmount() -> String {
        let formatter = NumberFormatter()
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        formatter.roundingMode = .ceiling
        formatter.currencySymbol = ""
        formatter.locale = Locale(identifier: "en_HK")
        if let s = formatter.string(from: self) {
            return s
        }
        return ""
    }
    
    func getDisplayQuantity() -> String {
        let formatter = NumberFormatter.default
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 0
        formatter.currencySymbol = ""
        formatter.locale = Locale(identifier: "en_HK")
        formatter.roundingMode = .halfUp
        if let s = formatter.string(from: self){
            return s
        }
        return ""
    }
    
    func getDisplayQuantityWithDigits(Digits: Int = 0) -> String {
        let formatter = NumberFormatter.default
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = Digits
        formatter.minimumFractionDigits = Digits
        formatter.currencySymbol = ""
        formatter.locale = Locale(identifier: "en_HK")
        formatter.roundingMode = .halfUp
        if let s = formatter.string(from: self){
            return s
        }
        return ""
    }
    
    func getDisplayRatio() -> String {
        let formatter = NumberFormatter.default
        formatter.usesGroupingSeparator = true
        formatter.currencySymbol = ""
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 0
        formatter.minimumFractionDigits = 0
        formatter.locale = Locale(identifier: "en_HK")
        formatter.roundingMode = .halfUp
        if let s = formatter.string(from: self) {
            return s
        }else{
            return "-"
        }
    }
    
    func getDisplayIndexPrice(exchange: String) -> String {
        let formatter = NumberFormatter.default
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        formatter.currencySymbol = ""
        formatter.locale = Locale(identifier: "en_HK")
        formatter.roundingMode = .halfUp
        if let s = formatter.string(from: self) {
            return s
        }else{
            return "-"
        }
    }
    
    func getDisplayIndexPriceChange(exchange: String) -> String {
        let formatter = NumberFormatter.default
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        formatter.currencySymbol = ""
        formatter.locale = Locale(identifier: "en_HK")
        formatter.roundingMode = .halfUp
        if let s = formatter.string(from: self) {
            if !s.isEmpty && doubleValue >= 0 {
                return "+\(s)"
            }else{
                return s
            }
        }else{
            return "-"
        }
    }
}
