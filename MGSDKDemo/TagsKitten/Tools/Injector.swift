//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import UIKit

public class Injector {
    // component
    var tagsKittenComponent: TagsKittenComponent?

    /// register config
    /// - Parameters:
    ///   - analyticsModule: Configuration of tealium callback
    ///   - configModule: Parameter configuration of each project
    public static func modules(analyticsModule: AnalyticsAdaptable, configModule: ConfigAdaptable) {
        let tagsKittenComponent = TagsKittenComponent(analyticsModule: analyticsModule, configModule: configModule)

        Resolver.register { tagsKittenComponent }.scope(.unique)
    }
}
