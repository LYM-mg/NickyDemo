//
//  CustomKeyboardViewActionKey.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/27/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

public enum CustomKeyboardActionKey {
    case keyCollapse
    case keyConfirm
    case keyABC
    case key123
}

protocol CustomKeyboardActionKeyDelegate: AnyObject {
    func didPressKeyboardActionKey(didTapKey key: CustomKeyboardActionKey)
}
