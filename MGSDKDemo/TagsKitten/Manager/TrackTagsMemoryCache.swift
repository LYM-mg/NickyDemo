//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import UIKit

public class TrackTagsMemoryCache<T: Hashable, U> {
    public lazy var cache = NSCache<NSString, AnyObject>()

    public var config: TrackTagsMemoryCacheConfig?

//    public var delegate: NSCacheDelegate? {
//        get {
//            cache.delegate
//        }
//        set {
//            cache.delegate = newValue
//        }
//    }
//
//    public var name: String {
//        get {
//            cache.name
//        }
//        set {
//            cache.name = newValue
//        }
//    }

//    public var evictsObjectsWithDiscardedContent: Bool {
//        get {
//            cache.evictsObjectsWithDiscardedContent
//        }
//        set {
//            cache.evictsObjectsWithDiscardedContent = newValue
//        }
//    }

    public var totalCostLimit: Int {
        get {
            cache.totalCostLimit
        }
        set {
            cache.totalCostLimit = newValue
        }
    }

    public var countLimit: Int {
        get {
            cache.countLimit
        }
        set {
            cache.countLimit = newValue
        }
    }

    public init(_ config: TrackTagsMemoryCacheConfig) {
        self.config = config
        totalCostLimit = config.maxMemoryCost
        countLimit = config.maxMemoryCount
        cache.totalCostLimit = totalCostLimit
        cache.countLimit = countLimit
    }

    public func objectForKey(_ key: T) -> U? {
        let key: AnyObject = replaceKeyIfNeccessary(key)

        let value = cache.object(forKey: key as! NSString) as? U
            ?? (cache.object(forKey: key as! NSString) as? Container<U>)?.content

        return value
    }

    public func setObject(obj: U, forKey key: T) {
        let object: AnyObject = obj as? AnyObject ?? Container(content: obj)

        setObject(object as! U, forKey: key, cost: 0)
    }

    public func setObject(_ obj: U, forKey key: T, cost g: Int) {
        let newKey: AnyObject = replaceKeyIfNeccessary(key)

        cache.setObject(obj as AnyObject, forKey: newKey as! NSString, cost: g)
    }

    public func removeObjectForKey(key: T) {
        let key: AnyObject = replaceKeyIfNeccessary(key)
        cache.removeObject(forKey: key as! NSString)
    }

    public func removeAllObjects() {
        cache.removeAllObjects()
    }

//    public subscript(key: T) -> U? {
//        get {
//            objectForKey(key)
//        }
//        set(newValue) {
//            if let newValue = newValue {
//                setObject(obj: newValue, forKey: key)
//            }
//        }
//    }

    // MARK: Wrapping Value Types into Reference Type Containers

    /*
     NSCache can only store types that conform to AnyObject. It compares keys by object identity.    To allow value types as keys, NSCacheSwift requires keys to conform to Hashable.    NSCacheSwift then creates an NSObject for each unique value (as determined by equality) that acts as the key in NSCache.
     */
    private var keyReplacers = [T: NSObject]()

    private func replaceKeyIfNeccessary(_ originalKey: T) -> AnyObject {
        let key: AnyObject? = originalKey as? AnyObject ?? keyReplacers[originalKey]

        if let key: AnyObject = key {
            return key
        } else {
            let container = NSObject()
            keyReplacers[originalKey] = container

            return container
        }
    }
}

private class Container<T> {
    private(set) var content: T

    init(content: T) {
        self.content = content
    }
}
