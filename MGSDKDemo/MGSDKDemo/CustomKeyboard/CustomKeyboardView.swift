//
//  CustomKeyboardView.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/27/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class CustomKeyboardView: UIView {
    
    weak var keyboardInputKeyDelegate: CustomKeyboardInputDelegate? = nil
    weak var keyboardActionKeyDelegate: CustomKeyboardActionKeyDelegate? = nil

    lazy var mainStackView: UIStackView = {
        let view = creatSatckView()
        view.axis = .vertical
        return view
    }()
    
    lazy var numberKeyboard : CustomNumberKeyboard = {
        let view = CustomNumberKeyboard(frame: .zero)
        return view
    }()
    
    lazy var letterKeyboard: CustomLetterKeyboard = {
        let view = CustomLetterKeyboard(frame: .zero)
        view.isHidden = true
        return view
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
        numberKeyboard.delegate = self
        letterKeyboard.delegate = self
        mainStackView.addArrangedSubview(numberKeyboard)
        mainStackView.addArrangedSubview(letterKeyboard)
        
        let bottom = (UIApplication.shared.windows.filter { $0.isKeyWindow }.first?.safeAreaInsets.bottom ?? 0)
//        mainStackView.makeViewConstraints(toFitSuperView: self, edgeInsets: UIEdgeInsets(top: 4, left: 4, bottom: -(4+bottom), right: -4))
        
        let constraints = [
            mainStackView.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor, constant: 4),
            mainStackView.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor, constant: -4),
            mainStackView.topAnchor.constraint(equalTo: self.topAnchor, constant: 4),
            mainStackView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -(4+bottom))
        ]
        NSLayoutConstraint.activate(constraints)
    }
    
    private func creatSatckView() -> UIStackView {
        let view = UIStackView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.alignment = .fill
        view.distribution = .fillEqually
        view.axis = .horizontal
        view.spacing = 4
        return view
    }
    
    public func showLetterKeyboard() {
        numberKeyboard.isHidden = true
        letterKeyboard.keyCapsLock = false
        letterKeyboard.isHidden = false
    }
    
    public func showNumberKeyboard() {
        numberKeyboard.isHidden = false
        letterKeyboard.isHidden = true
    }
}

extension CustomKeyboardView: CustomNumberKeyboardDelegate, CustomLetterKeyboardDelegate {
    func switchToLetterKeyboard() {
        showLetterKeyboard()
    }
    
    func switchToNumberKeyboard() {
        showNumberKeyboard()
    }
    
    func customKeyboard(didTapKey key: CustomKeyboardType, title: String) {
        if key == .keyDelete {
            keyboardInputKeyDelegate?.didPressKeyboardInputKey(didTapKey: CustomKeyboardInputKey.keyDelete)
       } else if key == .keyClear {
           keyboardInputKeyDelegate?.didPressKeyboardInputKey(didTapKey: CustomKeyboardInputKey.keyClear)
       } else if key == .keyConfirm {
           keyboardActionKeyDelegate?.didPressKeyboardActionKey(didTapKey: .keyConfirm)
       } else {
           keyboardInputKeyDelegate?.didPressKeyboardInputKey(didTapKey: CustomKeyboardInputKey.key(text: title))
       }
    }
}
