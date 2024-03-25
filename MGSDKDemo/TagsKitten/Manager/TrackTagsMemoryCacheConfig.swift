//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import Foundation

public class TrackTagsMemoryCacheConfig {
    static let defaultConifg = TrackTagsMemoryCacheConfig()
    /**
     * The maximum "total cost" of the in-memory image cache. The cost function is the bytes size held in memory.
     * @note The memory cost is bytes size in memory, but not simple pixels count. For common ARGB8888 image, one pixel is 4 bytes (32 bits).
     * Defaults to 0. Which means there is no memory cost limit.
     */
    public var maxMemoryCost: Int = 0

    /**
     * The maximum number of objects in-memory image cache should hold.
     * Defaults to 0. Which means there is no memory count limit.
     */
    public var maxMemoryCount: Int = 0

    public init(maxMemoryCost: Int = 0, maxMemoryCount: Int = 0) {
        self.maxMemoryCost = maxMemoryCost
        self.maxMemoryCount = maxMemoryCount
    }
}
