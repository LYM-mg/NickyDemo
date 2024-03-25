//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import UIKit

struct ProtfolioMarketAssetInfo {
    let assetName: String
    let assetShare: Double
    let displayAssetShare: String
    let color: UIColor

    init(assetName: String, assetShare: Double, displayAssetShare: String, color: UIColor) {
        self.assetName = assetName
        self.assetShare = assetShare
        self.color = color
        self.displayAssetShare = displayAssetShare
    }

    static func createAssetInfo(
        holdings: [EPTotalInformation],
        market: EPMarket
    ) -> [ProtfolioMarketAssetInfo] {
        if holdings.count == 1, let holding = holdings.first {
            return [ProtfolioMarketAssetInfo(
                assetName: "",
                assetShare: 100,
                displayAssetShare: "100.00%",
                color: holding.indicatorColor
            )]
        }

        var assets: [ProtfolioMarketAssetInfo] = []
        var sum = 0.0
        let maxCount = PortfolioRatioBarChartConstants.INITIAL_STATE_MAX_VISIBLE_HOLDINGS_CELLS_COUNT
        for (index, value) in holdings.enumerated() {
            if index >= maxCount {
                break
            }
            var share = value.productHoldingMarketValuePercentFilterField

            var displayShare = share.toStringValue(
                decimalPlace: 2,
                options: [.showMinusSign, .showPercent],
                market: market
            )
            if holdings.count > maxCount, index == maxCount - 1 {
                share = 100 - sum
                displayShare = share.toStringValue(
                    decimalPlace: 2,
                    options: [.showMinusSign, .showPercent],
                    market: market
                )
            }

            // Passing assetName as empty string as it is no longer used
            let asset = ProtfolioMarketAssetInfo(
                assetName: "",
                assetShare: share,
                displayAssetShare: displayShare,
                color: value.indicatorColor
            )
            assets.append(asset)
            sum += share
        }
        return assets
    }
}
