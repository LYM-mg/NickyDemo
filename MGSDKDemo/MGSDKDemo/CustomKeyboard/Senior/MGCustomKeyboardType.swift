//
//  MGCustomKeyboardType.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 4/5/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

public enum MGCustomKeyboardType {
    case key600
    case key300
    case key000
    case key00
    case key08
    case key0
    case key1
    case key2
    case key3
    case key4
    case key5
    case key6
    case key7
    case key8
    case key9
    case keyABC
    case key123
    case keyDot
    case keyClear
    case keyDelete
    case keyConfirm(text: String)
    case keySpace
    case keyShief
    
    case keyQ
    case keyW
    case keyE
    case keyR
    case keyT
    case keyY
    case keyU
    case keyI
    case keyO
    case keyP
    
    case keyA
    case keyS
    case keyD
    case keyF
    case keyG
    case keyH
    case keyJ
    case keyK
    case keyL
    
    case keyZ
    case keyX
    case keyC
    case keyV
    case keyB
    case keyN
    case keyM
    
    public var image: UIImage? {
        switch self {
            case .keyDelete:
                return UIImage(named: "15")
            case .keyShief:
                return UIImage(named: "14")
            default:
                return nil
        }
    }
    
    public var title: String {
        switch self {
        case let .keyConfirm(text):
            return text
        case .key600:
            return "600"
        case .key300:
            return "300"
        case .key000:
            return "000"
        case .key00:
            return "00"
        case .key08:
            return "08"
        case .keyABC:
            return "ABC"
        case .key123:
            return "123"
        case .keyDot:
            return "."
        case .keyClear:
            return ""
        case .keyDelete:
            return ""
        case .keySpace:
            return "Space"
        case .keyShief:
            return ""
            
        case .key0:
            return "0"
        case .key1:
            return "1"
        case .key2:
            return "2"
        case .key3:
            return "3"
        case .key4:
            return "4"
        case .key5:
            return "5"
        case .key6:
            return "6"
        case .key7:
            return "7"
        case .key8:
            return "8"
        case .key9:
            return "9"
       
        case .keyQ:
            return "q"
        case .keyW:
            return "w"
        case .keyE:
            return "e"
        case .keyR:
            return "r"
        case .keyT:
            return "t"
        case .keyY:
            return "y"
        case .keyU:
            return "u"
        case .keyI:
            return "i"
        case .keyO:
            return "o"
        case .keyP:
            return "p"
        case .keyA:
            return "a"
        case .keyS:
            return "s"
        case .keyD:
            return "d"
        case .keyF:
            return "f"
        case .keyG:
            return "g"
        case .keyH:
            return "h"
        case .keyJ:
            return "j"
        case .keyK:
            return "k"
        case .keyL:
            return "l"
        case .keyZ:
            return "z"
        case .keyX:
            return "x"
        case .keyC:
            return "c"
        case .keyV:
            return "v"
        case .keyB:
            return "b"
        case .keyN:
            return "n"
        case .keyM:
            return "m"
        }
    }
}
