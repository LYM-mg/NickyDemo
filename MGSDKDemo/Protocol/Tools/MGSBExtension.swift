//
//  MGSBExtension.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2021/1/25.
//  Copyright © 2021 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class SBTools: NSObject {
    class func loadControllerFromSB<T>(_ SBName: String) -> T {
        return UIStoryboard(name: SBName, bundle: nil).instantiateInitialViewController() as! T
    }
    
    class func loadControllerFromSBWithID<T>(_ SBName: String,_ SBId: String) -> T {
        return UIStoryboard(name: SBName, bundle: nil).instantiateViewController(withIdentifier: SBId) as! T
    }
    
    public static func loadViewFromNib<T>() -> T {
        return Bundle.main.loadNibNamed("\(T.self)", owner: nil, options: nil)?.last! as! T
    }
}

public func getCurrentWindow() -> UIWindow? {
    if #available(iOS 14.0, *) {
        if let window = UIApplication.shared.connectedScenes.map({$0 as? UIWindowScene}).compactMap({$0})
            .first?.windows.first {
            return window
        }else if let window = UIApplication.shared.delegate?.window {
            return window
        }else{
            return nil
        }
    } else if #available(iOS 13.0, *) {
        if let window = UIApplication.shared.connectedScenes
            .filter({$0.activationState == .foregroundActive})
            .map({$0 as? UIWindowScene})
            .compactMap({$0})
            .first?.windows
            .filter({$0.isKeyWindow}).first{
            return window
        }else if let window = UIApplication.shared.delegate?.window {
            return window
        }else{
            return nil
        }
    }else{
        if let window = UIApplication.shared.delegate?.window {
            return window
        }else{
            return nil
        }
    }
}
