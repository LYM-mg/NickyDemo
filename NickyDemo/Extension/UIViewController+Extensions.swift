//
//  UIViewController+Extensions.swift
//  NickyDemo
//
//  Created by 刘远明 on 3/21/24.
//

import UIKit

extension UIApplication {

    @available(*, deprecated, message: "Use keyWindowPresentedController instead")
    class func topViewController(_ viewController: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {
        if let nav = viewController as? UINavigationController {
            return topViewController(nav.visibleViewController)
        }
        if let tab = viewController as? UITabBarController {
            if let selected = tab.selectedViewController {
                return topViewController(selected)
            }
        }
        if let presented = viewController?.presentedViewController {
            return topViewController(presented)
        }
        return viewController
    }

    public var keyWindowPresentedController: UIViewController? {
        var viewController = keyWindow?.rootViewController

        // If root `UIViewController` is a `UITabBarController`
        if let presentedController = viewController as? UITabBarController {
            // Move to selected `UIViewController`
            viewController = presentedController.selectedViewController
        }

        // Go deeper to find the last presented `UIViewController`
        while let presentedController = viewController?.presentedViewController {
            // If root `UIViewController` is a `UITabBarController`
            if let presentedController = presentedController as? UITabBarController {
                // Move to selected `UIViewController`
                viewController = presentedController.selectedViewController
            } else {
                // Otherwise, go deeper
                viewController = presentedController
            }
        }

        return viewController
    }

    var keyWindow: UIWindow? {
        // Get connected scenes
        return UIApplication.shared.connectedScenes
        // Keep only active scenes, onscreen and visible to the user
            .filter { $0.activationState == .foregroundActive }
        // Keep only the first `UIWindowScene`
            .first(where: { $0 is UIWindowScene })
        // Get its associated windows
            .flatMap({ $0 as? UIWindowScene })?.windows
        // Finally, keep only the key window
            .first(where: \.isKeyWindow)
    }
}

extension UIViewController {
    func dismissAll(animated: Bool, completion: (() -> Void)? = nil) {
        
        var presentingVC = presentingViewController
        
        while let pvc = presentingVC?.presentingViewController {
            presentingVC = pvc
        }
        if let navigationController = presentingVC as? UINavigationController, let _ = navigationController.viewControllers.firstIndex(of: self) {
            navigationController.popToViewController(self, animated: animated)
            return
        } else if let tabBarController = presentingVC as? UITabBarController {
            if let navigationController = tabBarController.selectedViewController as? UINavigationController {
                navigationController.popToViewController(self, animated: animated)
                return
            }
        } else if presentingVC != nil {
            presentingVC!.dismissAll(animated: animated, completion: completion)
            return
        }
        dismiss(animated: animated, completion: completion)
    }
}

public extension UIViewController {
    func isModal() -> Bool {
        if presentingViewController != nil {
            if let navigationController = self as? UINavigationController, navigationController.viewControllers.first == self {
                return true
            }

            if let tabBarController = self as? UITabBarController, tabBarController.viewControllers?.first == self {
                return true
            }

            if navigationController == nil && tabBarController == nil {
                return true
            }
        }

        if let navigationController = navigationController, navigationController.viewControllers.first == self, navigationController.presentingViewController != nil {
            return true
        }
        return false
    }
    
    var isDarkMode: Bool {
        let window = UIApplication.shared.windows.filter{ $0.isKeyWindow }.first
        if window?.overrideUserInterfaceStyle == .unspecified {
            return traitCollection.userInterfaceStyle == .dark
        } else {
            return window?.overrideUserInterfaceStyle == .dark
        }
    }
}

/// MARk: - Return z to the specified controller
public extension UIViewController {
     /**
      * Navigation bar returns to the specified controller
      * className: controller name (string)
      * animated: whether to have animation
      */
     func back(toController className: String!, animated: Bool) {
         guard let appName: String = Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String else {
             return
         }
         let classStringName = appName + "." + className
         guard let cls:AnyClass = NSClassFromString(classStringName) else {
             return;
         }

         back(toControllerClass: cls, animated: animated)
     }

     /**
      * Navigation bar returns to the specified controller
      * cls: controller class name)
      * animated: whether to have animation
      */
     func back(toControllerClass cls: AnyClass, animated: Bool) {
         if let navigationController = navigationController {
             let firstObject = navigationController.children.filter { return $0.isKind(of: cls) }.first
             if let result = firstObject {
                  navigationController.popToViewController(result, animated: animated)
             }
         }
     }
}
