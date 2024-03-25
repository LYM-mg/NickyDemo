//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import UIKit

class MGConvertTools {
    func convert2Dict<T>(_ any: T) -> Any {
        let mirror = Mirror(reflecting: any)

        if let style = mirror.displayStyle {
            if style == .collection {
                var array: [Any] = []
                for (_, valueMaybe) in mirror.children {
                    let value = unwrap(valueMaybe)
                    array.append(convert2Dict(value))
                }
                return array
            } else {
                var dict: [String: Any] = [:]
                for (labelMaybe, valueMaybe) in mirror.children {
                    guard let label = labelMaybe else { continue }
                    let value = unwrap(valueMaybe)
                    dict[label] = convert2Dict(value)
                }
                return dict
            }
        } else {
            return any
        }
    }

    func unwrap<T>(_ any: T) -> Any {
        let mirror = Mirror(reflecting: any)
        guard mirror.displayStyle == .optional, let first = mirror.children.first else {
            return any
        }
        return first.value
    }
}
