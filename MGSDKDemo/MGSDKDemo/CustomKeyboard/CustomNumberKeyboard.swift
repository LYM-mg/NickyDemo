//
//  CustomNumberKeyboard.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 3/26/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

protocol CustomNumberKeyboardDelegate: AnyObject {
    func customKeyboard(didTapKey key: CustomKeyboardType, title: String)
    func switchToLetterKeyboard()
}

class CustomNumberKeyboard: UIView {
    
    weak var delegate: CustomNumberKeyboardDelegate? = nil
    
    lazy var mainStackView: UIStackView = {
        let view = creatSatckView()
        view.axis = .vertical
        return view
    }()
    
    lazy var oneTitles: [CustomKeyboardType] = {
        [.key600, .key1, .key2, .key3, .keyDot]
    }()
    lazy var oneStackView: UIStackView = {
        creatSatckView()
    }()
    
    lazy var twoTitles: [CustomKeyboardType] = {
        [.key300, .key4, .key5, .key6, .keyClear]
    }()
    lazy var twoStackView: UIStackView = {
        creatSatckView()
    }()
    
    lazy var threeTitles: [CustomKeyboardType] = {
        [.key08, .key7, .key8, .key9, .keyDelete]
    }()
    lazy var threeStackView: UIStackView = {
        creatSatckView()
    }()
    
    lazy var fourTitles: [CustomKeyboardType] = {
        [.keyABC, .key000, .key0, .key00, .keyConfirm]
    }()
    lazy var fourStackView: UIStackView = {
        creatSatckView()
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
        oneTitles.forEach {
            oneStackView.addArrangedSubview(creatButton(type: $0))
        }
        twoTitles.forEach {
            twoStackView.addArrangedSubview(creatButton(type: $0))
        }
        threeTitles.forEach {
            threeStackView.addArrangedSubview(creatButton(type: $0))
        }
        fourTitles.forEach {
            fourStackView.addArrangedSubview(creatButton(type: $0))
        }
        
        mainStackView.makeViewConstraints(toFitSuperView: self)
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
    
    private func creatButton(type: CustomKeyboardType) -> UIButton {
        let btn = CustomKeyboardButton(type)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(keyPressed(_:)), for: .touchUpInside)
        return btn
    }
    
    @objc func keyPressed(_ sender: CustomKeyboardButton) {
        guard let type = sender.numberKeyboardType else { return }
        
        if type == .keyABC {
            delegate?.switchToLetterKeyboard()
        } else {
            let keys: [CustomKeyboardType] = [
                .keyDot,
                .key600,
                .key300,
                .key000,
                .key00,
                .key08,
                .key0,
                .key1,
                .key2,
                .key3,
                .key4,
                .key5,
                .key6,
                .key7,
                .key8,
                .key9,
                .keyQ,
                .keyW,
                .keyE,
                .keyR,
                .keyT,
                .keyY,
                .keyU,
                .keyI,
                .keyO,
                .keyP,
                .keyA,
                .keyS,
                .keyD,
                .keyF,
                .keyG,
                .keyH,
                .keyJ,
                .keyK,
                .keyL,
                .keyZ,
                .keyX,
                .keyC,
                .keyV,
                .keyB,
                .keyN,
                .keyM
            ]
            if keys.contains(type) {
            }
            let title = sender.title(for: .normal)
            delegate?.customKeyboard(didTapKey: type, title: title ?? "")
        }
    }
}

