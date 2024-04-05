//
//  CustomLetterKeyboard.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/27/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

protocol CustomLetterKeyboardDelegate: AnyObject {
    func customKeyboard(didTapKey key: CustomKeyboardType, title: String)
    func switchToNumberKeyboard()
}

class CustomLetterKeyboard: UIView {
    weak var delegate: CustomLetterKeyboardDelegate? = nil
    private var keyCapsLockBtn: CustomKeyboardButton!
    public var keyCapsLock: Bool {
        set {
            keyCapsLockBtn.isSelected = newValue
            updateKeyCaptureText(keyCapsLock: newValue)
        }
        get {
            keyCapsLockBtn.isSelected
        }
    }
    
    private lazy var captureButtons: [CustomKeyboardButton] = []
    lazy var mainStackView: UIStackView = {
        let view = creatSatckView()
        view.axis = .vertical
        return view
    }()
    
    lazy var oneTitles: [CustomKeyboardType] = {
        [
            .key1,
            .key2,
            .key3,
            .key4,
            .key5,
            .key6,
            .key7,
            .key8,
            .key9,
            .key0
        ]
    }()
    lazy var oneStackView: UIStackView = {
        creatSatckView()
    }()
    
    lazy var twoTitles: [CustomKeyboardType] = {
        [
            .keyQ,
            .keyW,
            .keyE,
            .keyR,
            .keyT,
            .keyY,
            .keyU,
            .keyI,
            .keyO,
            .keyP
        ]
    }()
    lazy var twoStackView: UIStackView = {
        creatSatckView()
    }()
    
    lazy var threeTitles: [CustomKeyboardType] = {
        [
            .keyA,
            .keyS,
            .keyD,
            .keyF,
            .keyG,
            .keyH,
            .keyJ,
            .keyK,
            .keyL
        ]
    }()
    lazy var threeStackView: UIStackView = {
        creatSatckView()
    }()
    
    lazy var fourTitles: [CustomKeyboardType] = {
        [
            .keyShief,
            .keyZ,
            .keyX,
            .keyC,
            .keyV,
            .keyB,
            .keyN,
            .keyM,
            .keyDelete
        ]
    }()
    lazy var fourStackView: UIStackView = {
        let stackView = creatSatckView()
        stackView.distribution = .equalSpacing
        return stackView
    }()
    
    
    lazy var fiveTitles: [CustomKeyboardType] = {
        [
            .key123,
            .keyClear,
            .keySpace,
            .keyDot,
            .keyConfirm
        ]
    }()
    lazy var fiveStackView: UIStackView = {
        let stackView = creatSatckView()
        stackView.distribution = .equalSpacing
        return stackView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setUpUI() {
        self.addSubview(mainStackView)
        
        mainStackView.addArrangedSubview(oneStackView)
        mainStackView.addArrangedSubview(twoStackView)
        mainStackView.addArrangedSubview(threeStackView)
        mainStackView.addArrangedSubview(fourStackView)
        mainStackView.addArrangedSubview(fiveStackView)
        oneTitles.forEach {
            oneStackView.addArrangedSubview(creatButton(type: $0))
        }
        twoTitles.forEach {
            let btn = creatButton(type: $0)
            twoStackView.addArrangedSubview(btn)
            captureButtons.append(btn)
        }
        threeTitles.forEach {
            let btn = creatButton(type: $0)
            threeStackView.addArrangedSubview(btn)
            captureButtons.append(btn)
        }
        
        fourTitles.forEach {
            let btn = creatButton(type: $0)
            fourStackView.addArrangedSubview(btn)
            if $0 == .keyShief || $0 == .keyDelete {
                if $0 == .keyShief { keyCapsLockBtn = btn }
                btn.widthAnchor.constraint(equalTo: fourStackView.widthAnchor, multiplier: 0.15, constant: -2).isActive = true
            } else {
                captureButtons.append(btn)
                btn.widthAnchor.constraint(equalTo: fourStackView.widthAnchor, multiplier: 0.1, constant: -4).isActive = true
            }
        }
        
        fiveTitles.forEach {
            let btn = creatButton(type: $0)
            fiveStackView.addArrangedSubview(btn)
            if $0 == .keyDot {
                btn.setBackgroundColor(UIColor.lightGray, for: .normal)
            }
            if $0 == .key123 || $0 == .keyClear {
                btn.widthAnchor.constraint(equalTo: fourStackView.widthAnchor, multiplier: 0.15, constant: -3).isActive = true
            } else if $0 == .keySpace || $0 == .keyConfirm {
                btn.widthAnchor.constraint(equalTo: fourStackView.widthAnchor, multiplier: 0.3, constant: -3).isActive = true
            } else {
                btn.widthAnchor.constraint(equalTo: fourStackView.widthAnchor, multiplier: 0.1, constant: -4).isActive = true
            }
        }
        
        let constraints = [
            mainStackView.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor),
            mainStackView.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor),
            mainStackView.topAnchor.constraint(equalTo: self.topAnchor),
            mainStackView.bottomAnchor.constraint(equalTo: self.bottomAnchor)
        ]
        NSLayoutConstraint.activate(constraints)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        if threeStackView.layoutMargins == .zero {
            let offsetX = (self.bounds.size.width - 8) / CGFloat(twoTitles.count) / 2.0
            threeStackView.isLayoutMarginsRelativeArrangement = true
            threeStackView.layoutMargins = .init(top: 0, left: offsetX, bottom: 0, right: offsetX)
        }
    }
//    override func layoutSubviews() {
//        super.layoutSubviews()
//        
//        if threeStackView.layoutMargins == .zero {
//            let offsetX = self.bounds.size.width / CGFloat(twoTitles.count) / 2.0
//            threeStackView.isLayoutMarginsRelativeArrangement = true
//            threeStackView.layoutMargins = .init(top: 0, left: offsetX, bottom: 0, right: offsetX)
//        }
//    }
    
    private func creatSatckView() -> UIStackView {
        let view = UIStackView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.alignment = .fill
        view.distribution = .fillEqually
        view.axis = .horizontal
        view.spacing = 4
        return view
    }
    
    private func creatButton(type: CustomKeyboardType) -> CustomKeyboardButton {
        let btn = CustomKeyboardButton(type)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(keyPressed(_:)), for: .touchUpInside)
        return btn
    }
    
    @objc func keyPressed(_ sender: CustomKeyboardButton) {
        guard let type = sender.numberKeyboardType else { return }

        if type == .key123 {
            delegate?.switchToNumberKeyboard()
        } else if type == .keyShief {
            keyCapsLockBtn.isSelected = !keyCapsLockBtn.isSelected
            updateKeyCaptureText(keyCapsLock: keyCapsLockBtn.isSelected)
        } else {
            if type == .keySpace {
                delegate?.customKeyboard(didTapKey: type, title: " ")
            } else {
                let title = sender.title(for: .normal)
                delegate?.customKeyboard(didTapKey: type, title: title ?? "")
//                guard let title = sender.title(for: .normal) else { return }
//                delegate?.customKeyboard(didTapKey: type, title: title)
            }
        }
    }
    
    func updateKeyCaptureText(keyCapsLock: Bool) {
        captureButtons.forEach {
            let title = keyCapsLock ? $0.numberKeyboardType.title.uppercased() : $0.numberKeyboardType.title.lowercased()
            $0.setTitle(title, for: .normal)
        }
    }
}
