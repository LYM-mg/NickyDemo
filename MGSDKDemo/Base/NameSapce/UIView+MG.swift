//
//  UIView+MG.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/26/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

extension UIView: MGNameSpaceWrapperProtocol { }
public extension MGNameSpaceWrappable where Base: View {
    /// 上下左右  ///
    /** 控件底部 */
    var bottom: CGFloat {
        get {
            return base.frame.origin.y + base.frame.size.height
        } set {
            var newframe = base.frame;
            newframe.origin.y = newValue - base.frame.size.height;
            base.frame = newframe;
        }
    }
    
     /** 控件顶部 */
    var top: CGFloat {
        get {
            return base.frame.origin.y
        } set {
            var newframe = base.frame;
            newframe.origin.y = newValue
            base.frame = newframe;
        }
    }
    
    /** 控件左边 */
    var left: CGFloat {
        get {
            return base.frame.origin.x
        } set {
            var newframe = base.frame;
            newframe.origin.x = newValue
            base.frame = newframe;
        }
    }
    
    
    /**  控件右边 */
    var right: CGFloat! {
        get {
            return base.frame.origin.x + base.frame.size.width
        } set {
            var newframe = base.frame;
            newframe.origin.x = newValue - base.frame.size.width
            base.frame = newframe;
        }
    }

    
    /** origin的X */
    var x: CGFloat! {
        get {
            return base.frame.origin.x
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.origin.x     = newValue
            base.frame            = tmpFrame
        }
    }
    
    /** origin的Y */
    var y: CGFloat! {
        get {
            return base.frame.origin.y
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.origin.y     = newValue
            base.frame            = tmpFrame
        }
    }
    
    /** 中心点的X */
    var center: CGPoint {
        get {
            return base.center
        }
        set {
            var tmpCenter : CGPoint = base.center
            tmpCenter               = newValue
            base.center             = tmpCenter
        }
    }

    
    /** 中心点的X */
    var centerX: CGFloat! {
        get {
            return base.center.x
        }
        set {
            var tmpCenter : CGPoint = base.center
            tmpCenter.x             = newValue
            base.center             = tmpCenter
        }
    }
    
    /** 中心点的Y */
    var centerY: CGFloat! {
        get {
            return base.center.y
        }
        set {
            var tmpCenter : CGPoint = base.center
            tmpCenter.y             = newValue
            base.center             = tmpCenter
        }
    }
    
    /** 控件的宽度 */
    var width: CGFloat! {
        get {
            return base.frame.size.width
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.size.width   = newValue
            base.frame            = tmpFrame
        }
    }

    /** 控件的高度 */
    var height: CGFloat! {
        get {
            return base.frame.size.height
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.size.height  = newValue
            base.frame            = tmpFrame
        }
    }
    
    /** 控件的尺寸 */
    var size: CGSize! {
        get {
            return base.frame.size
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.size         = newValue
            base.frame            = tmpFrame
        }
    }
    
    /** 控件的origin */
    var origin: CGPoint! {
        get {
        return base.frame.origin
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.origin       = newValue
            base.frame            = tmpFrame
        }
    }
    
    var rect: CGRect! {
        return base.frame
    }
    
    /// MARK: - Layer相关属性方法圆角方法
    var cornerRadius: CGFloat {
        get {
            return base.layer.cornerRadius
        } set {
            base.layer.cornerRadius = newValue
            base.layer.masksToBounds = newValue > 0
        }
    }
    
    var borderWidth: CGFloat {
        get {
            return base.layer.borderWidth
        } set {
            base.layer.borderWidth = newValue
        }
    }
    
    var borderColor: UIColor? {
        get {
            if let borderColor = base.layer.borderColor {
                return UIColor(cgColor: borderColor)
            }
            return nil
        } set {
            base.layer.borderColor = newValue?.cgColor
        }
    }
    
    var shadowOffset: CGSize {
        get {
            return base.layer.shadowOffset
        } set {
            base.layer.shadowOffset = newValue
        }
    }
    
    var shadowColor: UIColor? {
        get {
            if let shadowColor = base.layer.shadowColor {
                return UIColor(cgColor: shadowColor)
            }
            return nil
        } set {
            base.layer.shadowColor = newValue?.cgColor
        }
    }
    
    var shadowRadius: CGFloat {
        get {
            return base.layer.shadowRadius
        } set {
            base.layer.shadowRadius = newValue
        }
    }
    var shadowOpacity: Float {
        get {
            return base.layer.shadowOpacity
        } set {
            base.layer.shadowOpacity = newValue
        }
    }
}

extension UIView: LYMNamespacePotocol { }
public extension LYMTypeWrapperProtocol where WrappedType: UIView {
    /// 上下左右  ///
    /** 控件底部 */
    var bottom: CGFloat {
        get {
            return base.frame.origin.y + base.frame.size.height
        } set {
            var newframe = base.frame;
            newframe.origin.y = newValue - base.frame.size.height;
            base.frame = newframe;
        }
    }
    
     /** 控件顶部 */
    var top: CGFloat {
        get {
            return base.frame.origin.y
        } set {
            var newframe = base.frame;
            newframe.origin.y = newValue
            base.frame = newframe;
        }
    }
    
    /** 控件左边 */
    var left: CGFloat {
        get {
            return base.frame.origin.x
        } set {
            var newframe = base.frame;
            newframe.origin.x = newValue
            base.frame = newframe;
        }
    }
    
    
    /**  控件右边 */
    var right: CGFloat! {
        get {
            return base.frame.origin.x + base.frame.size.width
        } set {
            var newframe = base.frame;
            newframe.origin.x = newValue - base.frame.size.width
            base.frame = newframe;
        }
    }

    
    /** origin的X */
    var x: CGFloat! {
        get {
            return base.frame.origin.x
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.origin.x     = newValue
            base.frame            = tmpFrame
        }
    }
    
    /** origin的Y */
    var y: CGFloat! {
        get {
            return base.frame.origin.y
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.origin.y     = newValue
            base.frame            = tmpFrame
        }
    }
    
    /** 中心点的X */
    var center: CGPoint {
        get {
            return base.center
        }
        set {
            var tmpCenter : CGPoint = base.center
            tmpCenter               = newValue
            base.center             = tmpCenter
        }
    }

    
    /** 中心点的X */
    var centerX: CGFloat! {
        get {
            return base.center.x
        }
        set {
            var tmpCenter : CGPoint = base.center
            tmpCenter.x             = newValue
            base.center             = tmpCenter
        }
    }
    
    /** 中心点的Y */
    var centerY: CGFloat! {
        get {
            return base.center.y
        }
        set {
            var tmpCenter : CGPoint = base.center
            tmpCenter.y             = newValue
            base.center             = tmpCenter
        }
    }
    
    /** 控件的宽度 */
    var width: CGFloat! {
        get {
            return base.frame.size.width
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.size.width   = newValue
            base.frame            = tmpFrame
        }
    }

    /** 控件的高度 */
    var height: CGFloat! {
        get {
            return base.frame.size.height
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.size.height  = newValue
            base.frame            = tmpFrame
        }
    }
    
    /** 控件的尺寸 */
    var size: CGSize! {
        get {
            return base.frame.size
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.size         = newValue
            base.frame            = tmpFrame
        }
    }
    
    /** 控件的origin */
    var origin: CGPoint! {
        get {
        return base.frame.origin
        }
        set {
            var tmpFrame : CGRect = base.frame
            tmpFrame.origin       = newValue
            base.frame            = tmpFrame
        }
    }
    
    var rect: CGRect! {
        return base.frame
    }
    
    /// MARK: - Layer相关属性方法圆角方法
    var cornerRadius: CGFloat {
        get {
            return base.layer.cornerRadius
        } set {
            base.layer.cornerRadius = newValue
            base.layer.masksToBounds = newValue > 0
        }
    }
    
    var borderWidth: CGFloat {
        get {
            return base.layer.borderWidth
        } set {
            base.layer.borderWidth = newValue
        }
    }
    
    var borderColor: UIColor? {
        get {
            if let borderColor = base.layer.borderColor {
                return UIColor(cgColor: borderColor)
            }
            return nil
        } set {
            base.layer.borderColor = newValue?.cgColor
        }
    }
    
    var shadowOffset: CGSize {
        get {
            return base.layer.shadowOffset
        } set {
            base.layer.shadowOffset = newValue
        }
    }
    
    var shadowColor: UIColor? {
        get {
            if let shadowColor = base.layer.shadowColor {
                return UIColor(cgColor: shadowColor)
            }
            return nil
        } set {
            base.layer.shadowColor = newValue?.cgColor
        }
    }
    
    var shadowRadius: CGFloat {
        get {
            return base.layer.shadowRadius
        } set {
            base.layer.shadowRadius = newValue
        }
    }
    var shadowOpacity: Float {
        get {
            return base.layer.shadowOpacity
        } set {
            base.layer.shadowOpacity = newValue
        }
    }
}
