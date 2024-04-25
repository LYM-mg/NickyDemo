//
//  MGCustomKeyboardButton.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 4/5/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

open class MGCustomKeyboardButton: UIButton {
    open var numberKeyboardType: CustomKeyboardType!
    public init(_ numberKeyboardType: CustomKeyboardType) {
        self.numberKeyboardType = numberKeyboardType
        super.init(frame: .zero)
        if !numberKeyboardType.title.isEmpty {
            self.setTitle(numberKeyboardType.title, for: .normal)
        }
        
        if let image = numberKeyboardType.image {
            self.setImage(image, for: .normal)
        }
        if [.keyABC, .keyDelete, .keyClear, .keyConfirm, .keyShief, .key123, .keySpace].contains(numberKeyboardType) {
            self.setBackgroundColor(UIColor.lightGray, for: .normal)
        } else {
            self.setBackgroundColor(UIColor.white, for: .normal)
        }
        self.layer.cornerRadius = 4
        self.clipsToBounds = true
        
        self.setTitleColor(UIColor.gray, for: .normal)
        self.setBackgroundColor(UIColor.darkGray, for: .highlighted)
    }
    
    required public init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
