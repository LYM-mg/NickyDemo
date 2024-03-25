//
//  MGCachingSymbolizer.swift
//  MGSDK
//
//  Created by Nicky Y M LIU_SP on 2022/4/19.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class MGCachingSymbolizer: MGSymbolizer
{
    private var wrappedSymbolizer: MGSymbolizer
    private struct CacheKey: Hashable {
        var imageUUID: UUID
        var imageLoadAddress: UInt64
        var stackAddress: UInt64
    }
    private var cache = [CacheKey: String]()
    
    init(wrappedSymbolizer: MGSymbolizer) {
        self.wrappedSymbolizer = wrappedSymbolizer
    }
    
    func symbolize(imageUUID: UUID, imageLoadAddress: UInt64, stackAddresses: [UInt64]) throws -> [String]
    {
        var symbols = [String]()
        var missingAddresses = [(Int, UInt64)]() // patch later
        for (idx, address) in stackAddresses.enumerated() {
            let key = CacheKey(imageUUID: imageUUID, imageLoadAddress: imageLoadAddress, stackAddress: address)
            if let symbol = cache[key] {
                symbols.append(symbol)
            } else {
                missingAddresses.append((idx, address))
                symbols.append("") // placeholder
            }
        }
        if !missingAddresses.isEmpty {
            let resolvedSymbols = try wrappedSymbolizer.symbolize(imageUUID: imageUUID, imageLoadAddress: imageLoadAddress, stackAddresses: missingAddresses.map { $0.1 } )
            for (i, symbol) in resolvedSymbols.enumerated() {
                let fixupIdx = missingAddresses[i].0
                symbols[fixupIdx] = symbol
                
                let cacheKey = CacheKey(imageUUID: imageUUID, imageLoadAddress: imageLoadAddress, stackAddress: missingAddresses[i].1)
                cache[cacheKey] = symbol
            }
        }
        return symbols
    }
}
