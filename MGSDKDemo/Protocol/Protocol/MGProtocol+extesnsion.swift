//
//  MGProtocol+extesnsion.swift
//  MGSDK
//
//  Created by Nicky Y M LIU_SP on 2021/1/11.
//  Copyright © 2021 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

public protocol MGReusableViewAble: class {}
extension MGReusableViewAble where Self: UIView {
    public static var reuseIdentifier: String {
        return String("\(self)")
    }
}

public protocol MGNibLoadAbleViewAble: class { }
extension MGNibLoadAbleViewAble where Self: UIView {
    public static func loadViewWithNib() -> Self {
        return Bundle.main.loadNibNamed("\(self)", owner: nil, options: nil)?.last! as! Self
    }
    
    public static var nibName: String {
        return String("\(self)")
    }
}


// MARK: - extension
extension UITableView {
    // Register
    public func registerCellFromNib<T: UITableViewCell>(_: T.Type) where T: MGReusableViewAble, T: MGNibLoadAbleViewAble {
        let Nib = UINib(nibName: T.nibName, bundle: nil)
        register(Nib, forCellReuseIdentifier: T.reuseIdentifier)
    }
    
    public func registerCell<T: UITableViewCell>(_: T.Type) where T: MGReusableViewAble {
        register(T.self, forCellReuseIdentifier: T.reuseIdentifier)
    }
    
    public func registerHeaderFooterFromNib<T: UITableViewHeaderFooterView>(_: T.Type) where T: MGReusableViewAble, T: MGNibLoadAbleViewAble {

        let Nib = UINib(nibName: T.nibName, bundle: nil)
        register(Nib, forHeaderFooterViewReuseIdentifier: T.reuseIdentifier)
    }
    
    public func registerHeaderFooter<T: UITableViewHeaderFooterView>(_: T.Type) where T: MGReusableViewAble {
        register(T.self, forHeaderFooterViewReuseIdentifier: T.reuseIdentifier)
    }
    
    public func dequeueReusableCell<T: UITableViewCell>(forIndexPath indexPath: IndexPath) -> T where T: MGReusableViewAble {
        guard let cell = dequeueReusableCell(withIdentifier: T.reuseIdentifier, for: indexPath) as? T else {
          fatalError("Could not dequeue cell with identifier: \(T.reuseIdentifier)")
      }
      return cell
    }
}

extension UICollectionView {
    // Register
    public func registerCellFromNib<T: UICollectionViewCell>(_: T.Type) where T: MGReusableViewAble, T: MGNibLoadAbleViewAble {
        let Nib = UINib(nibName: T.nibName, bundle: nil)
        register(Nib, forCellWithReuseIdentifier: T.reuseIdentifier)
    }
    
    public func registerCell<T: UICollectionViewCell>(_: T.Type) where T: MGReusableViewAble {
        register(T.self, forCellWithReuseIdentifier: T.reuseIdentifier)
    }
    
    
    // elementKindSectionHeader  elementKindSectionFooter
    public func registerHeaderFooter<T: UICollectionReusableView>(_: T.Type, elementKind: String) where T: MGReusableViewAble, T: MGNibLoadAbleViewAble {
        let Nib = UINib(nibName: T.nibName, bundle: nil)
        register(Nib, forSupplementaryViewOfKind: elementKind, withReuseIdentifier:  T.reuseIdentifier)
    }
    
    public func registerHeaderFooter<T: UICollectionReusableView>(_: T.Type, elementKind: String) where T: MGReusableViewAble {
        register(T.self, forSupplementaryViewOfKind: elementKind, withReuseIdentifier:  T.reuseIdentifier)
    }
    
    // dequeueReusable
    public func dequeueReusableCell<T: UICollectionViewCell>(forIndexPath indexPath: IndexPath) -> T where T: MGReusableViewAble {
        guard let cell = dequeueReusableCell(withReuseIdentifier: T.reuseIdentifier, for: indexPath) as? T else {
          fatalError("Could not dequeue cell with identifier: \(T.reuseIdentifier)")
      }
      return cell
    }
}



public protocol  MGShakeAble { }
extension MGShakeAble where Self: UIView {
    public func shake() {
        let animation = CABasicAnimation(keyPath: "position")
        animation.duration = 0.05
        animation.repeatCount = 5
        animation.autoreverses = true
        animation.fromValue = NSValue(cgPoint: CGPoint(x: self.center.x - 4.0, y: self.center.y))
        animation.toValue = NSValue(cgPoint: CGPoint(x:self.center.x + 4.0, y: self.center.y))
        layer.add(animation, forKey: "position")
    }
}



// MARK: - UIViewController
public protocol MGParticleAble { }
extension MGParticleAble where Self : UIViewController {
    /// 增加粒子效果 position 粒子发射器位置
    public func addParticle(_ position : CGPoint = CGPoint(x: UIScreen.main.bounds.width * 0.85, y: UIScreen.main.bounds.height - 30)) {
        let emitter = CAEmitterLayer()
        emitter.position = position
        emitter.preservesDepth = true
        var cells = [CAEmitterCell]()
        for i in 0..<16 {
            let cell = CAEmitterCell()
            cell.birthRate = Float(arc4random_uniform(4)) + 3
            cell.lifetime = 5
            cell.lifetimeRange = 3
            cell.scale = 0.7
            cell.scaleRange = 0.3
            cell.emissionLongitude = CGFloat(-Double.pi/2)
            cell.emissionRange = CGFloat(Double.pi/4 * 0.6)
            cell.velocity = 90
            cell.velocityRange = 50
            cell.spin = CGFloat(Double.pi/2)
            cell.contents = UIImage(named: "\(i)")?.cgImage
            cells.append(cell)
        }
        emitter.emitterCells = cells
        view.layer.addSublayer(emitter)
    }

    /// 删除粒子效果
    public func removeParticle() {
        view.layer.sublayers?.filter({ $0.isKind(of: CAEmitterLayer.self) }).last?.removeFromSuperlayer()
    }
}




public protocol MGMGFrameView {
    var borderWidth: CGFloat { get }
    var borderColor: UIColor { get }
    
    func sss()
}

extension MGMGFrameView {
    var borderWidth: CGFloat { return 1 }
    var borderColor: UIColor { return .black }
    func sss() {}
}



/**
public protocol MGLabelQuickAble: class {}
extension MGLabelQuickAble where Self: UILabel {
        /// 快速创建一个Label 默认 text "label" font 14 numberofline 1
    public static func speedCreatLabelWith(block: (UILabel) -> ()) -> UILabel {
        var label = UILabel()
        guard self is UILabel else {
            fatalError("UILabel is an abstract class, you should not instantiate it directly.")
        }

        label = label.mg_Config();
        block(label)
        return label
    }
    
    public var mg_Config: () -> (UILabel) {
        self.text = ""
        self.sizeToFit()
        self.font = UIFont.systemFont(ofSize: 14);
        self.textColor = UIColor.black;
        self.textAlignment = NSTextAlignment.left;
        self.numberOfLines = 1;
        self.backgroundColor = .clear;
        self.lineBreakMode = NSLineBreakMode.byWordWrapping
        self.shadowColor = .clear;
        self.shadowOffset = CGSize.zero
        let block = { () -> UILabel in
            return self
        }
        return block
    }
    

    public var mg_title: (String) -> (UILabel) {
        return { (text) -> UILabel in
            self.text = text
            return self
        }
    }
    
    public var mg_font: (UIFont) -> (UILabel) {
        return { (font) -> UILabel in
            self.font = font
            return self
        }
    }
    
    public var mg_Enabled: (Bool) -> (UILabel) {
        return { (isEnabled) -> UILabel in
            self.isEnabled = isEnabled
            return self
        }
    }
    
    public var mg_UserInteractionEnabled: (Bool) -> (UILabel) {
        return { (isUserInteractionEnabled) -> UILabel in
            self.isUserInteractionEnabled = isUserInteractionEnabled
            return self
        }
    }
    
    public var mg_Hidden: (Bool) -> (UILabel) {
        return { (isHidden) -> UILabel in
            self.isHidden = isHidden
            return self
        }
    }
    
    public var mg_Alpha: (CGFloat) -> (UILabel) {
        return { (alpha) -> UILabel in
            self.alpha = alpha
            return self
        }
    }
    
    public var mg_Frame: (CGRect) -> (UILabel) {
        return { (frame) -> UILabel in
            self.frame = frame
            return self
        }
    }
}

extension UILabel: MGLabelQuickAble {

}
*/
