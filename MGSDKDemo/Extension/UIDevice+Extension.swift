//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import UIKit

extension UIDevice {
    // 设备类型
    public enum DeviceKind {
        case iPhone4
        case iPhone5
        case iPhone6
        case iPhone6Plus
        case iPad
        case unknown
    }

    public var kind: DeviceKind {
        guard userInterfaceIdiom == .phone else {
            return .iPad
        }

        let result: DeviceKind

        switch UIScreen.main.nativeBounds.height {
        case 960:
            result = .iPhone4
        case 1136:
            result = .iPhone5
        case 1334:
            result = .iPhone6
        case 2208:
            result = .iPhone6Plus
        default:
            result = .unknown
        }
        return result
    }

    public static func isPhone() -> Bool {
        UIDevice().userInterfaceIdiom == .phone
    }

    public static func isPad() -> Bool {
        UIDevice().userInterfaceIdiom == .pad
    }

    public static func isSimulator() -> Bool {
        Simulator.isRunning
    }
}

// 判断平台是在模拟器还是真机
struct Platform {
    static let isSimulator: Bool = {
        var isSim = false
        #if targetEnvironment(simulator)
            isSim = true
        #endif
        return isSim
    }()
}

public struct Simulator {
    public static var isRunning: Bool = {
        #if targetEnvironment(simulator)
            return true
        #else
            return false
        #endif
//        #if (arch(i386) || arch(x86_64)) && os(iOS)
//            return true
//        #else
//            return false
//        #endif
    }()
}

struct DeviceTools {
    static let isIphoneX: Bool = {
        var isIphoneSeries = false
        if UIDevice.isPhone(), #available(iOS 11,*) {
            if getCurrentWindow()?.safeAreaInsets.bottom ?? 0 > 0 {
                isIphoneSeries = true
                return isIphoneSeries
            }
        }

        return isIphoneSeries
    }()
}
