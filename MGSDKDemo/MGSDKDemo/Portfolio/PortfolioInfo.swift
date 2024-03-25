//
//  PortfolioInfo.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2022/5/5.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class PortfolioInfo {
    enum Column: Int {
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
    
    enum Section
    {
        case indexChart
        case account
        case market
        case accountValue
        case portfolioSectionTitle
        case portfolioValue
    }
}

extension PortfolioInfo.Column
{
    static var allColumns: [PortfolioInfo.Column] {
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
    
    static func widthWithColumns(_ columns: [PortfolioInfo.Column],dynamicFontType:DynamicFontType = DynamicFontType.currentType()) -> CGFloat {
        let width = columns
            .map { $0.getWidth(dynamicFontType) }
            .reduce(0, { $0 + $1 })
        return width
    }
}

extension PortfolioInfo.Section
{
    static var allSections: [PortfolioInfo.Section] {
        // .portfolioValue will be ignored. It needs to be handled separately.
        return [.indexChart, .account, .market, .accountValue, .portfolioSectionTitle]
//        return [.accountValue, .portfolioSectionTitle]
    }
    
    static var landscapeSections: [PortfolioInfo.Section] {
        return [.accountValue, .portfolioSectionTitle]
    }
    
    func getHeight(_ dynamicFontType:DynamicFontType = DynamicFontType.currentType()) -> CGFloat {
        switch self {
        case .indexChart:               return 110
        case .market:                   return 40
        case .account:
            switch dynamicFontType {
            case .large, .extraLarge:
                return 65
            case .small, .regular:
                return 55
            }
            
        case .accountValue:             return 50
        case .portfolioSectionTitle:    return 35
        case .portfolioValue:
            switch dynamicFontType {
            case .large, .extraLarge:
                return 70
            case .small, .regular:
                return 60
            }
        }
    }
    
    static func stablelHeightWithNumberOfPortfolio(dynamicFontType:DynamicFontType = DynamicFontType.currentType()) -> CGFloat {
        let height = allSections
            .map { $0.getHeight(dynamicFontType) }
            .reduce(0, { $0 + $1 })
        return height
    }
    
    static func totalHeightWithNumberOfPortfolio(_ numberOfPortfolio: Int, dynamicFontType:DynamicFontType = DynamicFontType.currentType(), sections: [PortfolioInfo.Section]) -> CGFloat {
        
        var height = sections
            .map { $0.getHeight(dynamicFontType) }
            .reduce(0, { $0 + $1 })
        
        height += PortfolioInfo.Section.portfolioValue.getHeight(dynamicFontType) * CGFloat(numberOfPortfolio)
        
        height -= PortfolioInfo.Section.accountValue.getHeight(dynamicFontType)
        
        return height
    }
    
    static func heightForSections(_ sections: [PortfolioInfo.Section], numberOfAccountValue: Int = 0, numberOfPortfolio: Int = 0, dynamicFontType:DynamicFontType = DynamicFontType.currentType()) -> CGFloat
    {
        var aSections = sections
        var height = CGFloat(0)
        
        if aSections.contains(.accountValue) {
            aSections.removeItem(.accountValue)
//            height += CGFloat(numberOfAccountValue) * PortfolioInfo.Section.accountValue.height
        }
        
        if aSections.contains(.portfolioValue) {
            aSections.removeItem(.portfolioValue)
            height += CGFloat(numberOfPortfolio) * PortfolioInfo.Section.portfolioValue.getHeight(dynamicFontType)
        }
        
        height += aSections
            .map { $0.getHeight(dynamicFontType) }
            .reduce(0, { $0 + $1 })
        
        return height
    }
    
    static func sectionsBeforeSection(_ section: PortfolioInfo.Section, inSections sections: [PortfolioInfo.Section]) -> [PortfolioInfo.Section] {
        var previousSections: [PortfolioInfo.Section] = []
        
        if let index = sections.firstIndex(of: section) {
            for i in 0..<index {
                previousSections.append(sections[i])
            }
        }
        
        return previousSections
    }
}

