//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import Foundation

class TagsKittenComponent {
    // modules
    public var analyticsModule: AnalyticsAdaptable!
    public var configModule: ConfigAdaptable!
    private var name: String

    init(analyticsModule: AnalyticsAdaptable, configModule: ConfigAdaptable) {
        self.analyticsModule = analyticsModule
        self.configModule = configModule
        name = configModule.projectName()
    }
}
