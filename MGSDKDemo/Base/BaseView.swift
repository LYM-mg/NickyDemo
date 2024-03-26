//
//  BaseView.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/26/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

private var traitCollectionDidChangeToken: Int = 0

public extension UIView {
    static let swizzleTraitCollectionDidChange: Void = {
        let originalSelector = #selector(traitCollectionDidChange(_:))
        let swizzledSelector = #selector(swizzledTraitCollectionDidChange(_:))
        
        guard
            let originalMethod = class_getInstanceMethod(UIView.self, originalSelector),
            let swizzledMethod = class_getInstanceMethod(UIView.self, swizzledSelector)
        else { return }
        
        method_exchangeImplementations(originalMethod, swizzledMethod)
    }()
    
    @objc private func swizzledTraitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        // Calling the original traitCollectionDidChange method
        swizzledTraitCollectionDidChange(previousTraitCollection)
        if traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            var `self` = self
            if let borderColor = lym.borderColor,
               lym.borderWidth > 0.0 {
                self.lym.borderColor = borderColor
            }
            
            if let shadowColor = lym.shadowColor {
                self.lym.shadowColor = shadowColor
            }
        }
    }
}
