//
//  UIView.swift
//  NickyDemo
//
//  Created by 刘远明 on 3/21/24.
//

import UIKit

// MARK: - 尺寸frame
public extension UIView {
    
    /// 上下左右  ///
    /** 控件底部 */
    var bottom: CGFloat {
        get {
            return self.frame.origin.y + self.frame.size.height
        } set {
            var newframe = self.frame;
            newframe.origin.y = newValue - self.frame.size.height;
            self.frame = newframe;
        }
    }
    
     /** 控件顶部 */
    var top: CGFloat {
        get {
            return self.frame.origin.y
        } set {
            var newframe = self.frame;
            newframe.origin.y = newValue
            self.frame = newframe;
        }
    }
    
    /** 控件左边 */
    var left: CGFloat {
        get {
            return self.frame.origin.x
        } set {
            var newframe = self.frame;
            newframe.origin.x = newValue
            self.frame = newframe;
        }
    }
    
    
    /**  控件右边 */
    var right: CGFloat! {
        get {
            return self.frame.origin.x + self.frame.size.width
        } set {
            var newframe = self.frame;
            newframe.origin.x = newValue - self.frame.size.width
            self.frame = newframe;
        }
    }
    
    // ——————————————————————————————————————————————————————————————————
    
    
    /** origin的X */
    var mg_x: CGFloat! {
        get {
            return self.frame.origin.x
        }
        set {
            var tmpFrame : CGRect = frame
            tmpFrame.origin.x     = newValue
            frame                 = tmpFrame
        }
    }
    
    /** origin的Y */
    var mg_y: CGFloat! {
        get {
            return self.frame.origin.y
        }
        set {
            var tmpFrame : CGRect = frame
            tmpFrame.origin.y     = newValue
            frame                 = tmpFrame
        }
    }
    
    /** 中心点的X */
    var mg_center: CGPoint {
        get {
            return center
        }
        set {
            var tmpCenter : CGPoint = center
            tmpCenter               = newValue
            center                  = tmpCenter
        }
    }

    
    /** 中心点的X */
    var mg_centerX: CGFloat! {
        get {
            return self.center.x
        }
        set {
            var tmpCenter : CGPoint = center
            tmpCenter.x             = newValue
            center                  = tmpCenter
        }
    }
    
    /** 中心点的Y */
    var mg_centerY: CGFloat! {
        get {
            return self.center.y
        }
        set {
            var tmpCenter : CGPoint = center
            tmpCenter.y             = newValue
            center                  = tmpCenter
        }
    }
    
    /** 控件的宽度 */
    var mg_width: CGFloat! {
        get {
            return self.frame.size.width
        }
        set {
            var tmpFrame : CGRect = frame
            tmpFrame.size.width   = newValue
            frame                 = tmpFrame
        }
    }

    /** 控件的高度 */
    var mg_height: CGFloat! {
        get {
            return self.frame.size.height
        }
        set {
            var tmpFrame : CGRect = frame
            tmpFrame.size.height  = newValue
            frame                 = tmpFrame
        }
    }
    
    /** 控件的尺寸 */
    var mg_size: CGSize! {
        get {
            return self.frame.size
        }
        set {
            var tmpFrame : CGRect = frame
            tmpFrame.size         = newValue
            frame                 = tmpFrame
        }
    }
    
    /** 控件的origin */
    var mg_origin: CGPoint! {
        get {
        return self.frame.origin
        }
        set {
            var tmpFrame : CGRect = frame
            tmpFrame.origin       = newValue
            frame                 = tmpFrame
        }
    }
    
    var mg_rect: CGRect! {
        return self.frame
    }
    
    /// MARK: - Layer相关属性方法圆角方法
    @IBInspectable var cornerRadius: CGFloat {
        get {
            return self.layer.cornerRadius
        } set {
            layer.cornerRadius = newValue
            layer.masksToBounds = newValue > 0
        }
    }
    
    @IBInspectable var borderWidth: CGFloat {
        get {
            return self.layer.borderWidth
        } set {
            self.layer.borderWidth = newValue
        }
    }
    
    @IBInspectable var borderColor: UIColor? {
        get {
            if let borderColor = self.layer.borderColor {
                return UIColor(cgColor: borderColor)
            }
            return nil
        } set {
            self.layer.borderColor = newValue?.cgColor
        }
    }
    
    @IBInspectable var shadowOffset: CGSize {
        get {
            return self.layer.shadowOffset
        } set {
            self.layer.shadowOffset = newValue
        }
    }
    
    @IBInspectable var shadowColor: UIColor? {
        get {
            if let shadowColor = self.layer.shadowColor {
                return UIColor(cgColor: shadowColor)
            }
            return nil
        } set {
            self.layer.shadowColor = newValue?.cgColor
        }
    }
    
    @IBInspectable var shadowRadius: CGFloat {
        get {
            return self.layer.shadowRadius
        } set {
            self.layer.shadowRadius = newValue
        }
    }
    @IBInspectable var shadowOpacity: Float {
        get {
            return self.layer.shadowOpacity
        } set {
            self.layer.shadowOpacity = newValue
        }
    }
}

extension UIView {
    public func makeViewConstraints(toFitSuperView superView: UIView, edgeInsets: UIEdgeInsets = .zero) {
        
        translatesAutoresizingMaskIntoConstraints = false
        let constraints = [
            leadingAnchor.constraint(equalTo: superView.leadingAnchor, constant: edgeInsets.left),
            trailingAnchor.constraint(equalTo: superView.trailingAnchor, constant: edgeInsets.right),
            topAnchor.constraint(equalTo: superView.topAnchor, constant: edgeInsets.top),
            bottomAnchor.constraint(equalTo: superView.bottomAnchor, constant: edgeInsets.bottom)
        ]
        NSLayoutConstraint.activate(constraints)
    }
    
    public func makeViewConstraints(setHeight height: CGFloat) {
        
        translatesAutoresizingMaskIntoConstraints = false
        let heightConstraint = heightAnchor.constraint(equalToConstant: height)
        NSLayoutConstraint.activate([heightConstraint])
    }
    
    public static func fillerView() -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }
}

public extension UIView {
    func rotate(duration: CFTimeInterval = 0.5, completion: (() -> Void)? = nil) {
        let rotateAnimation = CABasicAnimation(keyPath: "transform.rotation")
        rotateAnimation.fromValue = 0.0
        rotateAnimation.toValue = CGFloat(Double.pi * 2)
        rotateAnimation.isRemovedOnCompletion = false
        rotateAnimation.duration = duration
        rotateAnimation.repeatDuration = 1
        layer.add(rotateAnimation, forKey: nil)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
            self.layer.removeAllAnimations()
            completion?()
        }
    }
}

// MARK: - find
public extension UIView {
    func allSubViewsOf<T: UIView>(type: T.Type) -> [T] {
        var all = [T]()
        func getSubview(view: UIView) {
            if let aView = view as? T {
                all.append(aView)
            }
            guard !view.subviews.isEmpty else { return }
            view.subviews.forEach { getSubview(view: $0) }
        }
        getSubview(view: self)
        return all
    }

    func getSubviewsOf<T: UIView>(view: UIView) -> [T] {
        var subviews = [T]()
        for subview in view.subviews {
            subviews += getSubviewsOf(view: subview) as [T]
            if let subview = subview as? T {
                subviews.append(subview)
            }
        }
        return subviews
    }
}

public class CustomContentEdgeLabel: UILabel {
    public var contentEdgeInsets: UIEdgeInsets = UIEdgeInsets.zero {
        didSet {
            setNeedsLayout()
        }
    }

    public override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: contentEdgeInsets))
    }

    public override var intrinsicContentSize: CGSize {
        let size = super.intrinsicContentSize
        return CGSize(width: size.width + contentEdgeInsets.left + contentEdgeInsets.right,
                      height: size.height + contentEdgeInsets.top + contentEdgeInsets.bottom)
    }
}


extension UIView {
    public func animateShowLikePresent(completion: (() -> Void)? = nil) {
        let originalY = frame.origin.y
        let height = frame.height
        isHidden = false
        transform = CGAffineTransform(translationX: 0, y: originalY + height)

        UIView.animate(withDuration: 0.5, animations: {
            self.transform = .identity
        }, completion: { _ in
            completion?()
        })
    }

    public func animateHideLikeDismiss(completion: (() -> Void)? = nil) {
        let originalY = frame.origin.y
        let height = frame.height

        UIView.animate(withDuration: 0.5, animations: {
            self.transform = CGAffineTransform(translationX: 0, y: originalY + height)
        }, completion: {_ in
            self.transform = .identity
            self.isHidden = true
            completion?()
        })
    }
}

extension UIView {
    public func addBottomSeparator(color: UIColor, height: CGFloat, distance: CGFloat) {
        let separator = UIView()
        separator.backgroundColor = color
        separator.translatesAutoresizingMaskIntoConstraints = false
        addSubview(separator)
        separator.heightAnchor.constraint(equalToConstant: height).isActive = true
        separator.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        separator.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        separator.bottomAnchor.constraint(equalTo: bottomAnchor, constant: distance).isActive = true
    }
}

extension UIView {
    public func asImage() -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: bounds.size)
        return renderer.image { rendererContext in
            layer.render(in: rendererContext.cgContext)
        }
    }
}
