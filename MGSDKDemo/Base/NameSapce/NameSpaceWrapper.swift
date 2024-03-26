//
//  NameSpaceWrapper.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/26/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

#if os(macOS)
import AppKit
public typealias Image = NSImage
public typealias View = NSView
public typealias Color = NSColor
public typealias ImageView = NSImageView
public typealias Button = NSButton
#else
import UIKit
public typealias Image = UIImage
public typealias Color = UIColor
#if !os(watchOS)
public typealias ImageView = UIImageView
public typealias View = UIView
public typealias Button = UIButton
#else
import WatchKit
#endif
#endif

// MARK: -
// MARK: - MG
public struct MGNameSpaceWrappable<Base>: MGNameSpaceWrapperProtocol {
    public let base: Base
    init(_ base: Base) {
        self.base = base
    }
}

public protocol MGNameSpaceWrapperProtocol {

}

public extension MGNameSpaceWrapperProtocol {
     var mg: MGNameSpaceWrappable<Self> {
        get {
            return MGNameSpaceWrappable(self)
        }
        set {
            
        }
    }
}

// MARK: -
// MARK: - LYM
public protocol LYMNamespacePotocol {
    associatedtype WrapperType
    var lym: WrapperType { get  set }
    static var lym: WrapperType.Type { get }
}

public extension LYMNamespacePotocol {
    var lym: LYMNamespaceWrapper<Self> {
        get {
            return LYMNamespaceWrapper(value: self)
        }
        set {
            
        }
    }

    static var lym: LYMNamespaceWrapper<Self>.Type {
        return LYMNamespaceWrapper.self
    }
}

public protocol  LYMTypeWrapperProtocol {
    associatedtype WrappedType
    var base: WrappedType { get }
    init(value: WrappedType)
}

public struct LYMNamespaceWrapper<T>:  LYMTypeWrapperProtocol {
    public let base: T
    public init(value: T) {
        self.base = value
    }
}
