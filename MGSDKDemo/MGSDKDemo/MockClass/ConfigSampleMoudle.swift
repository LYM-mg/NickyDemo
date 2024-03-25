//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import Foundation
import TagsKitten

open class ConfigSampleMoudle: ConfigAdaptable {
    static var DEFAULT_REGIST_NAME = "MGSDKDemo"

    public func projectName() -> String {
        ConfigSampleMoudle.DEFAULT_REGIST_NAME
    }

    public func bundleID() -> String {
        "demo.MGSDKDemo"
    }

    public func excludeKey() -> [String] {
        Array()
    }

    public func commomkeyValue() -> [String: String] {
        ["name": "Ming", "age": "26"]
    }
}
