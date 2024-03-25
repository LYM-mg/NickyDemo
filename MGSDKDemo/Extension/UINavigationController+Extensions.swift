//
//  UINavigationController+Extensions.swift
//  NickyDemo
//
//  Created by 刘远明 on 3/21/24.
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

extension UINavigationController {

    public func pushViewController(viewController: UIViewController,
                                   animated: Bool,
                                   completion: (() -> Void)?) {
        CATransaction.begin()
        CATransaction.setCompletionBlock(completion)
        pushViewController(viewController, animated: animated)
        CATransaction.commit()
    }

    public func popViewController(animated: Bool, completion: @escaping () -> Void) {
        popViewController(animated: animated)

        if animated, let coordinator = transitionCoordinator {
            coordinator.animate(alongsideTransition: nil) { _ in
                completion()
            }
        } else {
            completion()
        }
    }

}

extension UINavigationController{
    @objc public func setNavigationBarBackgroundColor(with color: UIColor) {
        navigationBar.barTintColor = color
        navigationBar.isTranslucent = false
        navigationBar.alpha = 1
        navigationBar.setBackgroundImage(nil, for: .default)
        navigationBar.setValue(true, forKey: "hidesShadow")
        if #available(iOS 13.0, *) {
            let navBarAppearance = UINavigationBarAppearance()
            navBarAppearance.configureWithOpaqueBackground()
            navBarAppearance.backgroundColor = color
            navBarAppearance.shadowColor = .clear
            self.navigationBar.standardAppearance = navBarAppearance
            self.navigationBar.scrollEdgeAppearance = navBarAppearance
        }
    }
}

extension UINavigationController {
    public func setNavigationBar(_ color: UIColor) {
        let appearance = UINavigationBarAppearance()

        appearance.backgroundColor =  color
        appearance.titleTextAttributes = [.foregroundColor: color]
        appearance.largeTitleTextAttributes = [.foregroundColor: color]
        navigationBar.tintColor = .black

        navigationBar.standardAppearance = appearance
        navigationBar.compactAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
    }
    
    public func configNavigationBar(_ textAttributes: [NSAttributedString.Key: Any], backgroundColor: UIColor? ) {
        let currentAppearance = navigationController?.navigationBar.standardAppearance ?? UINavigationBarAppearance()
        currentAppearance.configureWithOpaqueBackground()
        currentAppearance.titleTextAttributes = textAttributes as [NSAttributedString.Key: Any]
        if let color = backgroundColor {
            currentAppearance.backgroundEffect = nil
            currentAppearance.backgroundColor = color
            currentAppearance.shadowImage = UIImage()
            currentAppearance.shadowColor = .clear
        }
        navigationBar.scrollEdgeAppearance = currentAppearance
        navigationBar.standardAppearance = currentAppearance
        navigationBar.compactAppearance = currentAppearance
    }
}

extension UINavigationBar {

    public func hideBottomDividingLine() {
        let shadowImg: UIImageView? = findNavLineImageViewOn(view: self)
        shadowImg?.isHidden = true
    }

    public func showBottomDividingLine() {
        let shadowImg: UIImageView? = findNavLineImageViewOn(view: self)
        shadowImg?.isHidden = false
    }

    // MARK: -
    fileprivate func findNavLineImageViewOn(view: UIView) -> UIImageView? {
        if (view.isKind(of: UIImageView.classForCoder()) && view.bounds.size.height <= 1.0) {
            return view as? UIImageView
        }
        for subView in view.subviews {
            let imageView = findNavLineImageViewOn(view: subView)
            if imageView != nil {
                return imageView
            }
        }
        return nil
    }
}


extension UINavigationController {
    
    override open var shouldAutorotate: Bool {
        get {
            if let visibleVC = visibleViewController {
                return visibleVC.shouldAutorotate
            }
            return super.shouldAutorotate
        }
    }
    
    override open var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation{
        get {
            if let visibleVC = visibleViewController {
                return visibleVC.preferredInterfaceOrientationForPresentation
            }
            return super.preferredInterfaceOrientationForPresentation
        }
    }
    
    override open var supportedInterfaceOrientations: UIInterfaceOrientationMask{
        get {
            if let visibleVC = visibleViewController {
                return visibleVC.supportedInterfaceOrientations
            }
            return super.supportedInterfaceOrientations
        }
    }
    
}
