//
//  PortfolioCollectionViewLayout.swift
//  HSBC_StockTrading_iOS
//
//  Created by Fafa Fung on 22/7/2016.
//  Copyright © 2016 HSBC HOLDINGS PLC. All rights reserved.
//

import UIKit

let moreMenuHeight: CGFloat = 70

protocol PortfolioCollectionViewLayoutDelegate: class {
    func portfolioCollectionViewLayoutRequestSelectedIndex(_ layout: PortfolioCollectionViewLayout) -> Int?
    func portfolioCollectionViewLayoutRequestAccountValueHeight(_ layout: PortfolioCollectionViewLayout) -> CGFloat
    func portfolioCollectionViewLayoutRequestFooterHeight(_ layout: PortfolioCollectionViewLayout) -> CGFloat
}

class PortfolioBackgroundDecorationView: UICollectionReusableView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = UIColor.white
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.backgroundColor = UIColor.white
    }
}

class PortfolioCollectionViewLayout: UICollectionViewLayout {
    fileprivate var attributes = [[UICollectionViewLayoutAttributes]]()
    fileprivate var supplementAttributes: [IndexPath: UICollectionViewLayoutAttributes]?
    
    // Cache for calculation
    fileprivate let sections: [PortfolioInfo.Section]
    
    weak var delegate: PortfolioCollectionViewLayoutDelegate?
    
    // Init
    init(sections: [PortfolioInfo.Section]) {
        self.sections = sections
        
        super.init()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func shouldInvalidateLayout(forBoundsChange newBounds: CGRect) -> Bool {
        return true
    }
    
    // Calculations
    override var collectionViewContentSize : CGSize
    {
        guard let collectionView = self.collectionView else { return CGSize.zero }
        
        let numberOfPortfolio = collectionView.numberOfSections - self.sections.count
        let isSelected = self.delegate?.portfolioCollectionViewLayoutRequestSelectedIndex(self) != nil
        
        let width = PortfolioInfo.Column.getTotalWidth()
        var height = PortfolioInfo.Section.totalHeightWithNumberOfPortfolio(numberOfPortfolio, sections: self.sections)
        
        height += self.accountValueCellHeight()
        
        if isSelected {
            height += moreMenuHeight
        }
        
        let footerHeight: CGFloat = self.delegate?.portfolioCollectionViewLayoutRequestFooterHeight(self) ?? 0
        height += footerHeight
        
        let size = CGSize(width: width, height: height)
        return size
    }
    
    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]?
    {
        let itemAttributes = (self.attributes
            .flatMap { $0 }
            .filter { rect.intersects($0.frame) }) 
        
        let supplementAttributes = (self.supplementAttributes?
            .map { $1 }
            .filter { rect.intersects($0.frame) }) ?? []
        
        return itemAttributes + supplementAttributes
    }
    
    override func layoutAttributesForItem(at indexPath: IndexPath) -> UICollectionViewLayoutAttributes?
    {
        guard indexPath.section < self.attributes.count else { return nil }
        
        let sectionAttributes = self.attributes[indexPath.section]
        guard indexPath.row < sectionAttributes.count else { return nil }
        
        return sectionAttributes[indexPath.row]
    }
    
    override func layoutAttributesForSupplementaryView(ofKind elementKind: String, at indexPath: IndexPath) -> UICollectionViewLayoutAttributes?
    {
        return self.supplementAttributes?[indexPath]
    }
}

extension PortfolioCollectionViewLayout
{
    fileprivate func accountValueCellHeight() -> CGFloat
    {
        let minHeight = PortfolioInfo.Section.accountValue.getHeight()
        
        guard let height = self.delegate?.portfolioCollectionViewLayoutRequestAccountValueHeight(self) else {
            return minHeight
        }
        
        return max(minHeight, height)
    }
    
    func frameAtIndexPath(_ indexPath: IndexPath) -> CGRect
    {
        let collectionViewWidth = self.collectionView?.bounds.width ?? 0
        let contentX = self.collectionView?.contentOffset.x ?? 0
        let contentY = self.collectionView?.contentOffset.y ?? 0
        
        let row = indexPath.row
        var column: PortfolioInfo.Column?  = nil
        if indexPath.row < PortfolioInfo.Column.allColumns.count {
            column = PortfolioInfo.Column(rawValue: row)
        }
        
        // iPhone X handling
        let extraLeadingPadding: CGFloat = self.collectionView?.superview?.getAdditionalInsetIfThereIsAny().left ?? 0
        
        var numberOfAccountValue = 0
        if let rawAccountValueSection = self.sections.index(of: PortfolioInfo.Section.accountValue) {
            numberOfAccountValue = self.collectionView?.numberOfItems(inSection: rawAccountValueSection) ?? 0
        }
        
        if indexPath.section < self.sections.count {
            let section = self.sections[indexPath.section]
            let height = section.getHeight()
            
            switch section {
            case .indexChart:
                return CGRect(x: contentX, y: 0, width: collectionViewWidth, height: height)
            case .account:
                return CGRect(x: contentX,
                              y: PortfolioInfo.Section.heightForSections(PortfolioInfo.Section.sectionsBeforeSection(.account, inSections: self.sections)),
                              width: collectionViewWidth,
                              height: height)
            case .market:
                return CGRect(x: contentX,
                              y: PortfolioInfo.Section.heightForSections(PortfolioInfo.Section.sectionsBeforeSection(.market, inSections: self.sections)),
                              width: collectionViewWidth,
                              height: height)
            case .accountValue:
                let rowHeight = self.accountValueCellHeight()
                var y = PortfolioInfo.Section.heightForSections(PortfolioInfo.Section.sectionsBeforeSection(.accountValue, inSections: self.sections)) + rowHeight * CGFloat(row)
                print("y=\(y), contenty = \(contentY)")
                y = max(y, contentY)
                print("y=\(y)")
                return CGRect(x: contentX,
                              y: y,
                              width: collectionViewWidth,
                              height: rowHeight)
            case .portfolioSectionTitle:
                guard let aColumn = column else { break }
                var x = aColumn.getPreviousWidth()
                var width = aColumn.getWidth()
                
                if aColumn == .symbol {
                    x += contentX
                    width += extraLeadingPadding
                }
                else {
                    x += extraLeadingPadding
                }
                
                var y = PortfolioInfo.Section.heightForSections(PortfolioInfo.Section.sectionsBeforeSection(.portfolioSectionTitle, inSections: self.sections), numberOfAccountValue: numberOfAccountValue)
                y = max(y, contentY)
                y += self.accountValueCellHeight()
                
                return CGRect(x: x,
                              y: y,
                              width: width,
                              height: height)
            default:
                break
            }
        }
            
        else
        {
            if let aColumn = column
            {
                let section = indexPath.section - self.sections.count
                var x = aColumn.getPreviousWidth()
                var width = aColumn.getWidth()
                
                if aColumn == .symbol {
                    x += contentX
                    width += extraLeadingPadding
                }
                else {
                    x += extraLeadingPadding
                }
                
                let rowHeight = PortfolioInfo.Section.portfolioValue.getHeight()
                
                var y = PortfolioInfo.Section.heightForSections(self.sections, numberOfAccountValue: numberOfAccountValue) + CGFloat(section) * rowHeight
                
                y += self.accountValueCellHeight()
                
                if let selectedIndex = self.delegate?.portfolioCollectionViewLayoutRequestSelectedIndex(self)
                {
                    let section = selectedIndex + self.sections.count
                    if indexPath.section > section {
                        y += moreMenuHeight
                    }
                }
                
                return CGRect(x: x,
                              y: y,
                              width: width,
                              height: rowHeight)
            }
            else // More Menu
            {
                let x = contentX
                let section = indexPath.section - self.sections.count
                let rowHeight = PortfolioInfo.Section.portfolioValue.getHeight()
                var y = PortfolioInfo.Section.heightForSections(self.sections, numberOfAccountValue: numberOfAccountValue) + CGFloat(section + 1) * rowHeight
                y += self.accountValueCellHeight()
                
                return CGRect(x: x,
                              y: y,
                              width: collectionViewWidth,
                              height: moreMenuHeight)
            }
        }
        
        return CGRect.zero
    }
    
    override func prepare()
    {
        super.prepare()
        
        self.attributes = [[]]
        
        guard let collectionView = self.collectionView, collectionView.numberOfSections > 0 else { return }
        
        var allAttributes = [[UICollectionViewLayoutAttributes]]()
        
        for section in 0..<collectionView.numberOfSections
        {
            var sectionAttributes = [UICollectionViewLayoutAttributes]()
            
            for row in 0..<collectionView.numberOfItems(inSection: section)
            {
                let indexPath = IndexPath(row: row, section: section)
                var column: PortfolioInfo.Column? = nil
                if indexPath.row < PortfolioInfo.Column.allColumns.count {
                    column = PortfolioInfo.Column(rawValue: row)
                }
                
                let attributes =
                    UICollectionViewLayoutAttributes(forCellWith: indexPath)
                attributes.frame = self.frameAtIndexPath(indexPath)
                
                if indexPath.section < self.sections.count {
                    let section = self.sections[indexPath.section]
                    
                    switch section {
                    case .accountValue:
                        attributes.zIndex = 110
                    case .portfolioSectionTitle:
                        guard let aColumn = column else { break }
                        
                        if aColumn == .symbol {
                            attributes.zIndex = 102
                        }
                        else {
                            attributes.zIndex = 101
                        }
                    default:
                        break
                    }
                }
                
                else
                {
                    if let aColumn = column
                    {
                        if aColumn == .symbol {
                            attributes.zIndex = 89
                        }
                        else {
                            attributes.zIndex = 88
                        }
                    }
                    else {
                        attributes.zIndex = 95
                    }
                }
                
                sectionAttributes.append(attributes)
            }
            
            allAttributes.append(sectionAttributes)
        }
        
        self.attributes = allAttributes
        
        
        // Supplementary View Attribute
        guard collectionView.dataSource != nil else { return }
        let numberOfPortfolio = collectionView.numberOfSections - self.sections.count
        let isSelected = self.delegate?.portfolioCollectionViewLayoutRequestSelectedIndex(self) != nil
        
        var y = self.sections
            .filter { $0 != .portfolioValue && $0 != .accountValue }
            .map { $0.getHeight() }
            .reduce(0, { $0 + $1 })
        
        y += self.accountValueCellHeight()
        
        y += (CGFloat(numberOfPortfolio) * PortfolioInfo.Section.portfolioValue.getHeight())
        
        if isSelected {
            y += moreMenuHeight
        }
        
        let height = self.delegate?.portfolioCollectionViewLayoutRequestFooterHeight(self) ?? 0
        
        let indexPath = IndexPath(row: 0, section: 0)
        let frame = CGRect(x: collectionView.contentOffset.x,
                           y: y,
                           width: collectionView.bounds.width,
                           height: height)
        
        let footerAttributes = UICollectionViewLayoutAttributes(forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter, with: indexPath)
        footerAttributes.frame = frame
        self.supplementAttributes = [indexPath: footerAttributes]
    }
}
