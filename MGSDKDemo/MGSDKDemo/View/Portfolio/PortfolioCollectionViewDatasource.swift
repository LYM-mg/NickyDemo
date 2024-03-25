//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import UIKit

private let kEditIconWidth = CGFloat(20)
private let kGainLossViewEditViewPadding = CGFloat(10)
private let kEditViewRightPadding = CGFloat(5)
private let kSortingImageViewWidth = CGFloat(9)
private let kNormalSectionTitleLeftPadding = CGFloat(5)

protocol PortfolioCollectionViewDatasourceDelegate: AnyObject {
    func portfolioCollectionViewDatasource(_ dataSource: PortfolioCollectionViewDatasource, requiresToDeleteIndexPath deleteIndexPath: IndexPath?, andInsertIndexPath insertIndexPath: IndexPath?)
    func portfolioCollectionViewDatasourceRequestSections(_ dataSource: PortfolioCollectionViewDatasource) -> [PortfolioInfo.Section]
    func portfolioCollectionViewDatasourceRequestIsLandscape(_ dataSource: PortfolioCollectionViewDatasource) -> Bool
}

class PortfolioCollectionViewDatasource: NSObject, UICollectionViewDataSource {
    // States
//    let isLandscape: Bool
//    let sections: [PortfolioInfo.Section]

    func getSections() -> [PortfolioInfo.Section] {
        delegate?.portfolioCollectionViewDatasourceRequestSections(self) ?? []
    }

    func isLandscape() -> Bool {
        delegate?.portfolioCollectionViewDatasourceRequestIsLandscape(self) ?? false
    }

    // Delegate
    weak var delegate: PortfolioCollectionViewDatasourceDelegate?
    // Models
    var sortedHoldings = [Holding]() {
        didSet {
            
        }
    }
    

    init(collectionView: UICollectionView, sortedHoldings: [Holding]) {
        self.sortedHoldings = sortedHoldings
        super.init()

        registerCellsForCollectionView(collectionView)
    }

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        let numberOfSection = getSections().count + getNumberOfHoldings()
        return numberOfSection
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if section < getSections().count {
            let aSection = getSections()[section]

            switch aSection {
            case .indexChart, .account, .market:
                return 1
            case .portfolioSectionTitle:
                return PortfolioInfo.Column.allColumns.count
            case .accountValue:
                return 1
            default:
                break
            }
        }

        var isSelected = false

//        if let idx = selectedPortfolio?.idx, idx + getSections().count == section {
//            isSelected = true
//        }

        return PortfolioInfo.Column.allColumns.count + (isSelected ? 1 : 0)
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.section < getSections().count {
            let aSection = getSections()[indexPath.section]

            switch aSection {
            case .indexChart:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                cell.backgroundColor = .red
                return cell
            case .market:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                cell.backgroundColor = .yellow
                return cell

            case .account:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                cell.backgroundColor = .orange
                return cell

            case .accountValue:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell

                cell.backgroundColor = .green
                return cell

            case .portfolioSectionTitle:
                if indexPath.item >= PortfolioInfo.Column.allColumns.count { break }
                let column = PortfolioInfo.Column.allColumns[indexPath.item]

                if column == PortfolioInfo.Column.symbol {
                    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath)
                    cell.backgroundColor = UIColor.randomColor()
                    return cell
                } else {
                    let cell: UICollectionViewCell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath)

                    cell.backgroundColor = UIColor.randomColor()
                    switch column {
                    case .quantity:
                        break
//                        cell.textLabel?.text = "user_portfolio_section_header_quantity"
//                    case .price:
//                        cell.textLabel?.text = "user_portfolio_section_header_quantity"
//                    case .marketValue:
//                        cell.textLabel?.text = "user_portfolio_section_header_quantity"
//                    case .tradableQuantity:
//                        cell.textLabel?.text = "user_portfolio_section_header_quantity"
//                    case .gainLoss:
//                        cell.textLabel?.text = "user_portfolio_section_header_quantity"
//                    case .averagePurchasePrice:
//                        cell.textLabel?.text = "user_portfolio_section_header_quantity"
                    default:
                        break
                    }

                    return cell
                }
            default:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                cell.backgroundColor = UIColor.randomColor()
                return cell
                break
            }
        } else {
            let realRow = indexPath.section - getSections().count

            if realRow < 0 {
                fatalError("Impossible happen")
            }

            if indexPath.row < PortfolioInfo.Column.allColumns.count {
                let holding = sortedHoldings[realRow]
                let column = PortfolioInfo.Column(rawValue: indexPath.row)

                switch column {
                case .symbol:
                    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell

                    cell.backgroundColor = UIColor.randomColor()
                    return cell
                case .price:
                    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell

                    cell.backgroundColor = UIColor.randomColor()
                    return cell
                case .quantity:
                    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                    cell.backgroundColor = UIColor.randomColor()
                    return cell
                case .tradableQuantity:
                    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                    cell.backgroundColor = UIColor.randomColor()
                    return cell

                case .marketValue:
                    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                    cell.backgroundColor = UIColor.randomColor()
                    return cell
                case .gainLoss:
                    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                    cell.backgroundColor = UIColor.randomColor()
                    return cell

                case .averagePurchasePrice:
                    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                    cell.backgroundColor = UIColor.randomColor()
                    return cell
                case .none:
                    break
                }
            } else {
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UICollectionViewCell", for: indexPath) as! UICollectionViewCell
                cell.backgroundColor = UIColor.randomColor()
                return cell
            }
        }

        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cells", for: indexPath)
        cell.backgroundColor = UIColor.randomColor()
        return cell
    }
}

extension PortfolioCollectionViewDatasource {
    
}

// MARK: - External helper functions

extension PortfolioCollectionViewDatasource {
    func registerCellsForCollectionView(_ collectionView: UICollectionView) {
        collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "UICollectionViewCell")
    }
}

// MARK: - Helper functions

private extension PortfolioCollectionViewDatasource {
    func getNumberOfHoldings() -> Int {
        sortedHoldings.count
    }

    func widthWithConstrainedHeight(_ text: String, height: CGFloat, font: UIFont) -> CGFloat {
        let constraintRect = CGSize(width: CGFloat.greatestFiniteMagnitude, height: height)
        let boundingBox = text.boundingRect(with: constraintRect, options: NSStringDrawingOptions.usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font], context: nil)

        return boundingBox.width
    }
}

// MARK: - Extenal Helper functions

extension PortfolioCollectionViewDatasource {
    func getHoldingsByIndexPath(_ indexPath: IndexPath) -> Holding? {
        let realRow = indexPath.section - getSections().count
        if realRow >= 0, realRow < sortedHoldings.count {
            return sortedHoldings[realRow]
        }
        return nil
    }

    func getIndicesHeaderIndexPath() -> IndexPath? {
        if let section = getSections().index(of: PortfolioInfo.Section.indexChart) {
            return IndexPath(item: 0, section: section)
        }
        return nil
    }
}
