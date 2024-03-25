//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import Foundation

// protocol Localizable: CaseIterable {
//    var rawValue: String { get }
// }

public enum Localization: String {
    case en_GB
    case en_US
    case en_SG
    // Hong Kong
    case en_HK
    case zh_Hant_HK
    case zh_Hans_HK
}

extension Localization: Localizable {
    public var locale: Locale {
        Locale(identifier: rawValue)
    }
}
