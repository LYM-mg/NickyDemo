//
//  portfolio+Extension.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2022/5/5.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

public enum DynamicFontType {
    case small, regular, large, extraLarge
}

extension DynamicFontType {
    public init(category: UIContentSizeCategory) {
        switch category {
        case UIContentSizeCategory.extraSmall, UIContentSizeCategory.small, UIContentSizeCategory.medium:
            self = .small
        case UIContentSizeCategory.large:
            self = .regular
        case UIContentSizeCategory.extraLarge:
            self = .large
        case UIContentSizeCategory.extraExtraLarge, UIContentSizeCategory.extraExtraExtraLarge, UIContentSizeCategory.accessibilityMedium, UIContentSizeCategory.accessibilityLarge, UIContentSizeCategory.accessibilityExtraLarge, UIContentSizeCategory.accessibilityExtraExtraLarge, UIContentSizeCategory.accessibilityExtraExtraExtraLarge:
            self = .extraLarge
        default:
            self = .regular
        }
    }

    public static func currentType(_ preferredCategory: UIContentSizeCategory = UIApplication.shared.preferredContentSizeCategory) -> DynamicFontType {
        DynamicFontType(category: preferredCategory)
    }
}

extension UIView {
    func getAdditionalInsetIfThereIsAny() -> UIEdgeInsets {
        if #available(iOS 11.0, *) {
            return self.safeAreaInsets
        } else {
            return UIEdgeInsets.zero
        }
    }
}

extension Array where Element: Equatable {
    public mutating func removeItem(_ item: Element) {
        if let idx = self.index(of: item) {
            self.remove(at: idx)
        }
    }
    
    public mutating func removeItems(_ items: [Element]) {
        for item in items {
            self.removeItem(item)
        }
    }
}
