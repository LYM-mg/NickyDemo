//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import Foundation

public protocol AnalyticsAdaptable: AnyObject {
    func trackView(data: [String: String])

    func trackEvent(data: [String: String])
}

// extension AnalyticsAdaptable {
//    func trackView(data: [String: String]) {}
//
//    func trackEvent(data: [String: String]) {}
// }
