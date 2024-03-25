//
//  CollectionView.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2022/5/5.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class CollectionView: UICollectionView,UIGestureRecognizerDelegate {
    
    lazy var curPoint: CGPoint = .zero
    lazy var preOffset: CGPoint = .zero
    
    // isTouchCanScrollHoritica为true并且isCanScrollHoritical为false 不能左右滚动
    lazy var isTouchCanScrollHoritica: Bool = false
    lazy var isCanScrollHoritical: Bool = false
    
//    var portfolioIndicesHeaderCell: PortfolioIndicesHeaderCollectionViewCell?
//    var portfolioAccountCell: PortfolioAccountCollectionViewCell?
//    var portfolioMarketValueCell: PortfolioMarketValueCollectionViewCell?
//    var marketTypeCell: MarketTypeCollectionViewCell?
//    lazy var watchlistColmnHeaderCellArr: [WatchlistColumnHeaderCollectionViewCell] = [WatchlistColumnHeaderCollectionViewCell]()
    
//    override func reloadData() {
//        if self.collectionViewLayout is PortfolioCollectionViewLayout {
//            watchlistColmnHeaderCellArr.removeAll()
//        }
//        super.reloadData()
//    }
//
//    override func layoutSubviews() {
//        super.layoutSubviews()
//        if  self.collectionViewLayout is PortfolioCollectionViewLayout,
//            (portfolioIndicesHeaderCell == nil ||
//            portfolioAccountCell == nil ||
//            portfolioMarketValueCell == nil ||
//            marketTypeCell == nil ||
//            watchlistColmnHeaderCellArr.count < PortfolioInfo.Column.allColumns.count)
//                {
//            for view in self.subviews {
//                if view is PortfolioIndicesHeaderCollectionViewCell {
//                    portfolioIndicesHeaderCell = view as? PortfolioIndicesHeaderCollectionViewCell
//                }else if view is PortfolioAccountCollectionViewCell {
//                    portfolioAccountCell = view as? PortfolioAccountCollectionViewCell
//                }else if view is PortfolioMarketValueCollectionViewCell {
//                    portfolioMarketValueCell = view as? PortfolioMarketValueCollectionViewCell
//                }else if view is MarketTypeCollectionViewCell {
//                    marketTypeCell = view as? MarketTypeCollectionViewCell
//                }else if view is WatchlistColumnHeaderCollectionViewCell {
//                    let cell = view as! WatchlistColumnHeaderCollectionViewCell
//                    if !watchlistColmnHeaderCellArr.contains(cell) {
//                        watchlistColmnHeaderCellArr.append(cell)
//                    }
//                }else {
//
//                }
//            }
//        }
//    }
//
//    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
//        self.judgeGesture(gestureRecognizer, otherGestureRecognizer: otherGestureRecognizer)
//        return true
//    }
//
//
//    func judgeGesture(_ gestureRecognizer: UIGestureRecognizer,otherGestureRecognizer: UIGestureRecognizer? = nil) {
//        if self.collectionViewLayout is PortfolioCollectionViewLayout  {
//            if gestureRecognizer is UIPanGestureRecognizer || otherGestureRecognizer is UIPanGestureRecognizer{
//                var pan: UIPanGestureRecognizer
//                if gestureRecognizer is UIPanGestureRecognizer{
//                    pan = gestureRecognizer as! UIPanGestureRecognizer
//                }else {
//                    pan = otherGestureRecognizer as! UIPanGestureRecognizer
//                }
//
//                let locationP = pan.location(in: self)
//                let translationP = pan.translation(in: self)
//                curPoint = locationP
//
//                isTouchCanScrollHoritica = false
//                if portfolioIndicesHeaderCell != nil,
//                    portfolioAccountCell != nil,
//                    portfolioMarketValueCell != nil,
//                    marketTypeCell != nil,
//                    watchlistColmnHeaderCellArr.count > 0 {
//
//                    if portfolioIndicesHeaderCell!.frame.contains(locationP) ||
//                        portfolioAccountCell!.frame.contains(locationP) ||
//                        portfolioMarketValueCell!.frame.contains(locationP) ||
//                        marketTypeCell!.frame.contains(locationP) {
//                        isTouchCanScrollHoritica = true
//                    }else {
//                        for item in watchlistColmnHeaderCellArr {
//                            if item.frame.contains(locationP){
//                                isTouchCanScrollHoritica = true
//                                break
//                            }
//                        }
//                    }
//                }
//
//                isCanScrollHoritical = true
//                let tx = Double(translationP.x)
//                let ty = Double(translationP.y)
//                if isTouchCanScrollHoritica && fabs(tx) >= fabs(ty) {
//                    isCanScrollHoritical = false
//                }
//            }
//        }
//    }
}
