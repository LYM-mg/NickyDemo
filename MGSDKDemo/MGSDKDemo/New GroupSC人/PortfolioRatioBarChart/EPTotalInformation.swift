//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import UIKit

struct EPTotalInformation {
    let productName: String?
    let productDetailTitle: String?
    var holdingValueInformation: String?
    var indicatorColor: UIColor = .blue
    var productHoldingMarketValuePercent: Double?
    var productHoldingMarketValuePercentFilterField: Double {
        productHoldingMarketValuePercent ?? 0.0
    }

    init(
        productName: String,
        productDetailTitle: String,
        holdingValueInfo: String?,
        productHoldingMarketValuePercent: Double?,
        holdingBalanceTotalTypeCode: String,
        indicatorColor: UIColor = .blue
    ) {
        self.productName = productName
        self.productDetailTitle = productDetailTitle
        holdingValueInformation = holdingValueInfo ?? ""
        self.productHoldingMarketValuePercent = productHoldingMarketValuePercent
        self.indicatorColor = indicatorColor
    }

    mutating func updateIndicatorColor(color: UIColor) {
        indicatorColor = color
    }
}
