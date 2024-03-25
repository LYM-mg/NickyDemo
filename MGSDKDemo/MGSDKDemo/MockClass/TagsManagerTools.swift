//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import TagsKitten
import UIKit

class TagsManagerTools {
    static let trackManager = TrackTagsManager()
    
    public static func injector() {
        Injector.modules(analyticsModule: AnalyticsSampleMoudle(), configModule: ConfigSampleMoudle())
    }
}
