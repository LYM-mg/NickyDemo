//
//  MGSymbolizer.swift
//  MGSDK
//
//  Created by Nicky Y M LIU_SP on 2022/4/19.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import Foundation

enum MGSymbolizerError: String, LocalizedError {
    case missingApplicationVersion
    case dSymRootFolderKeyMissing
    case archiveFilePatternKeyMissing
    case xcarchiveFileNotFound
    case xcarchiveFileNotUnzippable
    case xcarchiveDoesNotContainDSYM
    case atosOutputNotReadable
    case couldntReadArchitecturesInDSYM
    case dsymFileNotFound
    case unexpectedNumberOfArchitecturesInDSYM
    case imageUUIDNotFoundInDSYM
    
    var errorDescription: String? {
        rawValue
    }
}

protocol MGSymbolizer {
    func symbolize(imageUUID: UUID, imageLoadAddress: UInt64, stackAddresses: [UInt64]) throws -> [String]
}
