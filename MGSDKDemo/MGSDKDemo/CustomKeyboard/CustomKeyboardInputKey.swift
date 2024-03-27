//
//  CustomKeyboardViewInputKey.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/27/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

public enum CustomKeyboardInputKey {
    case key(text: String)
    case keyClear
    case keyDelete
}

protocol CustomKeyboardInputDelegate: AnyObject {
    func didPressKeyboardInputKey(didTapKey key: CustomKeyboardInputKey)
}

