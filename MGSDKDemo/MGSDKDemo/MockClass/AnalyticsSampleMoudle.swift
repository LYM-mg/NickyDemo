//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import Foundation
import TagsKitten

open class AnalyticsSampleMoudle: AnalyticsAdaptable {
    public func trackView(data: [String: String]) {
        debugPrint(data)
        Logger.log(tagParams: data, prefix: .page)
    }

    public func trackEvent(data: [String: String]) {
        debugPrint(data)
        Logger.log(tagParams: data, prefix: .event)
    }
}
