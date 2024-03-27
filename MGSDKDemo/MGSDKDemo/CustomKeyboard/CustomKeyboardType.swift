//
//  CustomKeyboardType.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/27/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

public enum CustomKeyboardType {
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
    case keyConfirm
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
        if let key = [
            .key600: "600",
            .key300: "300",
            .key000: "000",
            .key00: "00",
            .key08: "08",
            .key0: "0",
            .key1: "1",
            .key2: "2",
            .key3: "3",
            .key4: "4",
            .key5: "5",
            .key6: "6",
            .key7: "7",
            .key8: "8",
            .key9: "9",
            .keyABC: "ABC",
            .key123: "123",
            .keyDot: ".",
            .keyClear: "Clear",
            .keyConfirm: "Confirm",
            .keySpace: "Space",
            .keyDelete: "",
            .keyShief: "",
            
            .keyQ: "q",
            .keyW: "w",
            .keyE: "e",
            .keyR: "r",
            .keyT: "t",
            .keyY: "y",
            .keyU: "u",
            .keyI: "i",
            .keyO: "o",
            .keyP: "p",
            
            .keyA: "a",
            .keyS: "s",
            .keyD: "d",
            .keyF: "f",
            .keyG: "g",
            .keyH: "h",
            .keyJ: "j",
            .keyK: "k",
            .keyL: "l",
            
            .keyZ: "z",
            .keyX: "x",
            .keyC: "c",
            .keyV: "v",
            .keyB: "b",
            .keyN: "n",
            .keyM: "m",
        ][self] {
            return key
        }
        return ""
    }
}
