//
//  BaseView.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/26/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

open class BaseView: UIView {
    open override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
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

open class BaseLabel: UILabel {
    open override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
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

open class BaseButton: UIButton {
    open override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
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
