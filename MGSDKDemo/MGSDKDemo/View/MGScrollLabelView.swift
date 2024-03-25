//
//  MGScrollLabelView.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2021/3/26.
//  Copyright © 2021 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class MGScrollLabelView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setUp()
    }
    
    convenience init() {
        self.init(frame: .zero)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    var textColor: UIColor = UIColor.white {
        didSet {
            contentLabel.textColor = textColor
        }
    }
    
    var contentLabel: UILabel!
    var speed: Double = 0.6;
    private var space: CGFloat = 0
    var text: String = "" {
        didSet {
            contentLabel.text = text
            contentLabel.sizeToFit()
            let width = self.contentLabel.frame.size.width
            DispatchQueue.main.async { [self] in
                self.space = width - self.frame.size.width
                self.startAnimation()
            }
        }
    }
    
    func setUp() {
        NotificationCenter.default.addObserver(self, selector: #selector(enterForeground), name: NSNotification.Name.NSExtensionHostWillEnterForeground, object: nil)
        
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.backgroundColor = .clear
        label.textColor = textColor
        label.textAlignment = .left
        self.contentLabel = label
        self.addSubview(label)
        // 第四种
        label.leftAnchor.constraint(equalTo: self.leftAnchor,constant: 0).isActive = true
        label.topAnchor.constraint(equalTo: self.topAnchor,constant: 0).isActive = true

        label.bottomAnchor.constraint(equalTo: self.bottomAnchor,constant: 0).isActive = true
        
    }
    
    @objc private func enterForeground() {
        
    }
    
    private func startAnimation() {
        let key = "keyFrameAnimation"
        if ((self.contentLabel.layer.animationKeys()?.contains(key)) != nil) {
            self.contentLabel.layer.removeAnimation(forKey: key)
        }
        let keyFrame = CAKeyframeAnimation()
        keyFrame.keyPath = "transform.translation.x"
        keyFrame.values = [(0), (-space), (0)];
        keyFrame.repeatCount = MAXFLOAT
        keyFrame.duration = speed * Double(self.contentLabel.text?.count ?? 0)
        self.contentLabel.layer.add(keyFrame, forKey: key)
    }
}
