//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import Foundation

public protocol ConfigAdaptable: AnyObject {
    /**
     * suggest to use project BundleID
     */
    func bundleID() -> String

    /**
     * suggest to use project name as unique name
     */
    func projectName() -> String

    /**
     * exclude field (Parameters that do not need to be printed)
     */
    func excludeKey() -> [String]

    /**
     * commomkeyValue (Commom parameters, will be printed every time)
     */
    func commomkeyValue() -> [String: String]
}
