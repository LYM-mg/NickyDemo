//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import UIKit

public class TagsComponentTools {
    /// Filter fields
    @discardableResult
    public static func excludeKeys(
        tagMap: [String: String],
        excludeKeys: [String]
    ) -> [String: String] {
        var tagMap = tagMap
        for key in excludeKeys {
            if tagMap.keys.contains(key) {
                tagMap.removeValue(forKey: key)
            }
        }
        return tagMap
    }

    /// Filter nil And Null
    @discardableResult
    public static func removeValueIsNilAndNull(
        tagMap: [String: Any?]
    ) -> [String: Any] {
        tagMap.removeNilAndNull
    }

    /// load local json
    @discardableResult
    public static func loadLocalJsonFile(_ bundleID: String, _ fileName: String?) throws -> NSDictionary? {
        guard let bundle = Bundle(identifier: bundleID),
            let jsonPath = bundle.path(forResource: fileName, ofType: "json") else {
            debugPrint("Missing File: \(String(describing: fileName)).json")
            return nil
        }
        let jsonURL = URL(fileURLWithPath: jsonPath)
        do {
            let data = try Data(contentsOf: jsonURL)
            let result = try JSONSerialization.jsonObject(with: data, options: .mutableContainers)
            return (result as? NSDictionary)
        } catch {
            debugPrint("\(String(describing: fileName)).json transformFail: \(error)")
            return nil
        }
    }
}

extension Array where Element == Any? {
    var removeNilAndNull: [Any] {
        var newArray = [Any]()
        for item in self {
            if let item = item as? [Any?] {
                newArray.append(contentsOf: item.removeNilAndNull)
            } else if item is NSNull || item == nil {
                // skip
                continue
            } else if let item = item, (item as? [String: Any?]) != nil {
                newArray.append((item as! [String: Any?]).removeNilAndNull)
            } else if let item = item {
                newArray.append(item)
            }
        }
        return newArray
    }
}

extension Dictionary where Key == String, Value == Any? {
    var removeNilAndNull: [Key: Any] {
        compactMapValues { v in
            if let dic = v as? [String: Any?] {
                return dic.removeNilAndNull
            } else if let _ = v as? NSNull {
                return nil
            } else if let array = v as? [Any?] {
                return array.removeNilAndNull
            } else {
                return v
            }
        }
    }
}
