//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import UIKit

extension UINavigationController {
    override open func present(_ viewControllerToPresent: UIViewController, animated flag: Bool, completion: (() -> Void)? = nil) {
        super.present(viewControllerToPresent, animated: flag) {
            Logger.sharedManager.showLogButton()
            completion?()
        }
    }
}

extension BaseViewController {
    override open func present(_ viewControllerToPresent: UIViewController, animated flag: Bool, completion: (() -> Void)? = nil) {
        super.present(viewControllerToPresent, animated: flag) {
            Logger.sharedManager.showLogButton()
            completion?()
        }
    }
}
