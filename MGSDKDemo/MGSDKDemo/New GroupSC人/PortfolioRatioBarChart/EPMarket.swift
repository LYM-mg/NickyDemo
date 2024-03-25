//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import UIKit

public enum EPMarket: String, Codable {
    case hongKong = "HK"
    case china = "CN"
    case shangHai = "SH"
    case shenZhen = "SZ"
    case america = "US"
    case all = "ALL"
}

extension EPMarket: Equatable {
    public static func == (lhs: EPMarket, rhs: EPMarket) -> Bool {
        lhs.rawValue == rhs.rawValue
    }
}

public class EPMarketHelper {
    public static func getMarketApiValue(_ makret: EPMarket?) -> String {
        switch makret {
        case .hongKong:
            return "HK"
        case .all:
            return "ALL"
        case .china:
            return "CN"
        case .shangHai:
            return "CN"
        case .shenZhen:
            return "CN"
        case .america:
            return "US"
        default:
            return "HK"
        }
    }
}
