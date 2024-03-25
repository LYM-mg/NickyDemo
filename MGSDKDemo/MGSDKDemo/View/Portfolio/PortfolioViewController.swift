//
//  PortfolioViewController.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2022/5/5.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class PortfolioViewController: UIViewController {

    // UI
    weak var collectionViewLayout: PortfolioCollectionViewLayout!
    weak var collectionView: CollectionView!
    internal var accountValueCellHeight = PortfolioInfo.Section.accountValue.getHeight()
    
    // Datasource
    internal var portfolioDatasource: PortfolioCollectionViewDatasource!
    override func viewDidLoad() {
        super.viewDidLoad()

        self.view.backgroundColor = .white
        // Collection view layout
        let layout = PortfolioCollectionViewLayout(sections: sectionsForCurrentView())
        layout.delegate = self
        collectionViewLayout = layout

        // Collection view
        let collectionView = CollectionView(frame: CGRect.zero, collectionViewLayout: layout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.alwaysBounceVertical = true
        collectionView.contentInsetAdjustmentBehavior = .automatic
        collectionView.delegate = self
        collectionView.isDirectionalLockEnabled = true
        collectionView.alwaysBounceVertical = false
        self.collectionView = collectionView
        view.addSubview(collectionView)
        
        var holdings: [Holding] = [Holding]()
        
        for i in 0...30 {
            holdings.append(Holding())
        }
        let portfolioDatasource = PortfolioCollectionViewDatasource(collectionView: collectionView, sortedHoldings: holdings)
       
        portfolioDatasource.delegate = self
        collectionView.dataSource = portfolioDatasource
        self.portfolioDatasource = portfolioDatasource
        
        NSLayoutConstraint.activate([
            collectionView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 0),
            collectionView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: 0),
            collectionView.topAnchor.constraint(equalTo: view.topAnchor, constant: kNavBarH),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 0)
        ])
    }
}

// MARK: - Navigation
extension PortfolioViewController: PortfolioCollectionViewLayoutDelegate {
    func portfolioCollectionViewLayoutRequestSelectedIndex(_ layout: PortfolioCollectionViewLayout) -> Int? {
        1
    }

    func portfolioCollectionViewLayoutRequestAccountValueHeight(_ layout: PortfolioCollectionViewLayout) -> CGFloat {
        accountValueCellHeight
    }

    func portfolioCollectionViewLayoutRequestFooterHeight(_ layout: PortfolioCollectionViewLayout) -> CGFloat {
        20
    }
}

// MARK: - Collection view user interaction
extension PortfolioViewController: UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
    }
}

extension PortfolioViewController {
    internal func updateAccountValueCellHeight() {
        accountValueCellHeight = 50
    }
}

extension PortfolioViewController: PortfolioCollectionViewDatasourceDelegate {
    func portfolioCollectionViewDatasource(_ dataSource: PortfolioCollectionViewDatasource, requiresToDeleteIndexPath deleteIndexPath: IndexPath?, andInsertIndexPath insertIndexPath: IndexPath?) { }
    func portfolioCollectionViewDatasourceRequestSections(_ dataSource: PortfolioCollectionViewDatasource) -> [PortfolioInfo.Section] {
        sectionsForCurrentView()
    }
    
    func portfolioCollectionViewDatasourceRequestIsLandscape(_ dataSource: PortfolioCollectionViewDatasource) -> Bool {
        return false
    }
    
    // Factory supplier
    func sectionsForCurrentView() -> [PortfolioInfo.Section] {
        return PortfolioInfo.Section.allSections
    }
}
