//
//  MGTextOneByOneLabel.swift
//  MGOCTest
//
//  Created by Nicky Y M LIU_SP on 2021/3/19.
//  Copyright © 2021 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class MGTextOneByOneLabel: UILabel {
    
    private lazy var numArr = [NSNumber]()
    
    @objc public var hightLightedColor: UIColor = UIColor.black
    
    override var text: String? {
        didSet {
            let attrStr = NSMutableAttributedString(string: text ?? "", attributes: [NSAttributedString.Key.foregroundColor : backgroundColor ?? UIColor.clear])
            self.attributedText = attrStr;
            self.sizeToFit()
        }
    }
    
    @objc convenience init(text: String) {
        self.init(frame: .zero)
        self.text = text
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        
        self.setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setup() {
        self.numberOfLines = 0;
    }
    
    @objc public func startDisplay() {
        numArr.removeAll()
        for i in 0 ..< (self.text?.count ?? 0) {
            numArr.append(NSNumber(integerLiteral: i))
            self.perform(#selector(self.oneByOneDisplay), with: nil, afterDelay: 0.1 * Double(i))
        }
    }
    
    @objc private func oneByOneDisplay() {
        guard let attributedText = self.attributedText, !numArr.isEmpty, let num = numArr.first else {
            return
        }
        
        let attrStr = NSMutableAttributedString(attributedString: attributedText)
        attrStr.setAttributes([NSAttributedString.Key.foregroundColor : hightLightedColor], range: NSMakeRange(num.intValue, 1))
        if (numArr.count > 1) {
            numArr.removeFirst()
        }
        self.attributedText = attrStr;
    }
}
