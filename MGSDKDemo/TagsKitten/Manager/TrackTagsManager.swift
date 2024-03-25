//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import UIKit

let defaltSize = 1024 * 1024 * 8

public class TrackTagsManager {
    private var tagsKittenComponent: TagsKittenComponent {
        Resolver.resolve()
    }

    private var analyticsModule: AnalyticsAdaptable {
        tagsKittenComponent.analyticsModule
    }

    private var configModule: ConfigAdaptable {
        tagsKittenComponent.configModule
    }

    private lazy var tagsMemoryCacheDict = [String: TrackTagsMemoryCache<NSString, NSDictionary>]()
    private let memoryLock = TrackTagsRecursiveLock()
    private let tagsMemoryCacheDictLock = TrackTagsRecursiveLock()

    // MARK: - public method

    public init() {
        NotificationCenter.default.addObserver(self, selector: #selector(didReceiveMemoryWarning), name: UIApplication.didReceiveMemoryWarningNotification, object: nil)
    }

    // remove all project Cache
    public func removeAllProjectCache() {
        tagsMemoryCacheDictLock.lock()
        defer {
            tagsMemoryCacheDictLock.unlock()
        }
        tagsMemoryCacheDict.removeAll()
    }

    // remove all jsonfile.json
    public func removeAllMemoryCache() {
        tagsMemoryCacheDictLock.lock()
        defer {
            tagsMemoryCacheDictLock.unlock()
        }
        let projectNameKey = configModule.projectName()
        if tagsMemoryCacheDict.keys.contains(projectNameKey) {
            tagsMemoryCacheDict[projectNameKey]?.removeAllObjects()
            tagsMemoryCacheDict.removeValue(forKey: projectNameKey)
        }
    }

    /// remove only jsonfile.json
    public func removeModuleByName(_ moudleName: String) {
        let projectNameKey = configModule.projectName()
        if tagsMemoryCacheDict.keys.contains(projectNameKey) {
            if let tagsMemoryCache = tagsMemoryCacheDict[projectNameKey] {
                memoryLock.lock()
                tagsMemoryCache.removeObjectForKey(key: moudleName as NSString)
                memoryLock.unlock()
            }
        }
    }

    /// Tracks a new tealium
    /// - Parameters:
    ///   - moudleName: json file name
    ///   - id: row number
    ///   - overrideValues: Some variable parameters of tealium need to be obtained according to the actual situation
    public func track(
        _ moudleName: String,
        _ id: String,
        _ overrideValues: [String: String] = [:],
        _ isFilterNilAndNull: Bool = false
    ) {
        let projectNameKey = configModule.projectName()

        var tagsMemoryCache: TrackTagsMemoryCache<NSString, NSDictionary>!
        tagsMemoryCacheDictLock.lock()
        if tagsMemoryCacheDict.keys.contains(projectNameKey) {
            tagsMemoryCache = tagsMemoryCacheDict[projectNameKey]
        } else {
            tagsMemoryCache = TrackTagsMemoryCache(TrackTagsMemoryCacheConfig(maxMemoryCost: defaltSize, maxMemoryCount: defaltSize))
            tagsMemoryCacheDict[projectNameKey] = tagsMemoryCache
        }
        tagsMemoryCacheDictLock.unlock()

        if let result = tagsMemoryCache.objectForKey(moudleName as NSString) {
            getTag(projectNameKey, id, result, overrideValues, isFilterNilAndNull)
            return
        }

        // Load from json.file
        if let result = try? TagsComponentTools.loadLocalJsonFile(configModule.bundleID(), moudleName) {
            memoryLock.lock()
            tagsMemoryCache.setObject(obj: result, forKey: moudleName as NSString)
            memoryLock.unlock()
            getTag(projectNameKey, id, result, overrideValues, isFilterNilAndNull)
        }
    }

    // MARK: - private method

    @objc private func didReceiveMemoryWarning() {
        removeAllProjectCache()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
        removeAllProjectCache()
    }

    private func getTag(
        _ projectNameKey: String,
        _ eventId: String,
        _ result: NSDictionary,
        _ overrideValues: [String: String] = [:],
        _ isFilterNilAndNull: Bool = false
    ) {
        guard var tempDict = result[eventId] as? [String: Any?] else {
            return
        }
        if isFilterNilAndNull {
            tempDict = TagsComponentTools.removeValueIsNilAndNull(tagMap: tempDict)
        }
        guard var tagParams = tempDict as? [String: String] else {
            return
        }
        let commomkeyValue = configModule.commomkeyValue()
        tagParams.merge(commomkeyValue) { _, new in new }

        var overrideValuesDict = [String: String]()
        for case (let key, let value) in overrideValues {
            overrideValuesDict[key] = value
        }
        tagParams.merge(overrideValuesDict) { _, new in new }

        // Filter fields
        tagParams = TagsComponentTools.excludeKeys(tagMap: tagParams, excludeKeys: configModule.excludeKey())

        let tealiumEvent = String(tagParams["tealium_event"] ?? "")
        if tealiumEvent.elementsEqual("view") {
            analyticsModule.trackView(data: tagParams)
        } else if tealiumEvent.elementsEqual("link") {
            analyticsModule.trackEvent(data: tagParams)
        } else {
            debugPrint("missed ${EVENT_TYPE}, please check again.")
        }
    }
}

extension TrackTagsManager {
    static let resolver = Resolver()
}
