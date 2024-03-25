//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import Foundation
import UIKit

extension Double {
    func toStringValue(
        decimalPlace: Int = 2,
        options: Set<NumberFormatOption> = [.showMinusSign],
        market: EPMarket
    ) -> String {
        let number = NSDecimalNumber(value: self)
        return number.toStringWithOptions(options: options, decimalPlace: decimalPlace, market: market) ?? ""
    }
}
