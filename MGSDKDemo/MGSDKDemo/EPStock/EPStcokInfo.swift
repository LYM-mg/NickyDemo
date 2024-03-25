//
//  EPStcokInfo.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2022/6/13.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

public class EPStcokInfo: NSObject {
    static public let EPContentOffsetXNotiName = "EPScrollView.contentOffset.x"
    
    public enum Column: Int {
        case symbol = 0
        case price
        case quantity
        case tradableQuantity
        case marketValue
        case gainLoss
        case averagePurchasePrice
        
        init?(stringValue: String) {
            switch stringValue {
            case "Symbol":
                self = .symbol
            case "Price":
                self = .price
            case "Quantity":
                self = .quantity
            case "TradableQuantity":
                self = .tradableQuantity
            case "MarketValue":
                self = .marketValue
            case "GainLoss":
                self = .gainLoss
            case "AveragePurchasePrice":
                self = .averagePurchasePrice
            default:
                return nil
            }
        }
        
        func getStringValue() -> String {
            switch self {
            case .symbol:
                return "Symbol"
            case .price:
                return "Price"
            case .quantity:
                return "Quantity"
            case .tradableQuantity:
                return "TradableQuantity"
            case .marketValue:
                return "MarketValue"
            case .gainLoss:
                return "GainLoss"
            case .averagePurchasePrice:
                return "AveragePurchasePrice"
            }
        }
    }
}

extension EPStcokInfo.Column {
    static var allColumns: [EPStcokInfo.Column] {
            return [.symbol, .price, .quantity, .tradableQuantity, .marketValue, .gainLoss, .averagePurchasePrice]
    }
    
    func getWidth(_ dynamicFontType:DynamicFontType = DynamicFontType.currentType()) -> CGFloat {
        switch dynamicFontType {
        case .large, .extraLarge:
            switch self {
            case .symbol:       return 135
            case .price:        return 140
            case .quantity:     return 90
            case .tradableQuantity: return 90
            case .marketValue:  return 110
            case .gainLoss:     return 175
            case .averagePurchasePrice: return 110
            }
        case .regular, .small:
            switch self {
            case .symbol:       return 135
            case .price:        return 135
            case .quantity:     return 75
            case .tradableQuantity: return 75
            case .marketValue:  return 100
            case .gainLoss:     return 145
            case .averagePurchasePrice: return 100
            }
        }
    }
    
    func getPreviousWidth(_ dynamicFontType:DynamicFontType = DynamicFontType.currentType()) -> CGFloat {
        let previousColumns = PortfolioInfo.Column.allColumns
            .map { $0.rawValue }
            .filter { $0 < self.rawValue }
            .map { PortfolioInfo.Column(rawValue: $0)! }
        return PortfolioInfo.Column.widthWithColumns(previousColumns,dynamicFontType: dynamicFontType)
    }
    
    static func getTotalWidth(_ dynamicFontType:DynamicFontType = DynamicFontType.currentType()) -> CGFloat {
        return self.widthWithColumns(self.allColumns)
    }
    
    static func widthWithColumns(_ columns: [EPStcokInfo.Column],dynamicFontType:DynamicFontType = DynamicFontType.currentType()) -> CGFloat {
        let width = columns
            .map { $0.getWidth(dynamicFontType) }
            .reduce(0, { $0 + $1 })
        return width
    }
}
