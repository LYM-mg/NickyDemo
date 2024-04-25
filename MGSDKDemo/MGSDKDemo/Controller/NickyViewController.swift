//
//  ViewController.swift
//  NickyDemo
//
//  Created by 刘远明 on 3/21/24.
//

import UIKit

class NickyViewController: UIViewController {
    lazy var scrollView: UIScrollView = {
        let view = UIScrollView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        return view
    }()
    
    lazy var containerStackView: UIStackView = {
        let view = UIStackView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.axis = .vertical
        view.alignment = .top
        view.alignment = .fill
        view.distribution = .fill
        view.backgroundColor = .clear
        view.isLayoutMarginsRelativeArrangement = true
        view.layoutMargins = .init(top: 8, left: 16, bottom: 8, right: 16)
        view.spacing = 8
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = MGColor.TopBarColor1
        setupSubviews()
        setupConstraints()
    }
    
    func setupSubviews() {
        scrollView.addSubview(containerStackView)
        self.view.addSubview(scrollView)
        addBtn()
    }
    
    func settingClick() {
        
    }
    
    func setupConstraints() {
        scrollView.makeViewConstraints(toFitSuperView: view, edgeInsets: UIEdgeInsets(top: 60, left: 0, bottom: 0, right: 0))
        containerStackView.makeViewConstraints(toFitSuperView: scrollView, edgeInsets: .zero)
        
        NSLayoutConstraint.activate([
            containerStackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }
    
    func addBtn() {
        let btn0 = UIButton()
        btn0.setTitle("New DataSource", for: .normal)
        btn0.layer.borderColor = MGColor.TradingIncColor.cgColor
        btn0.layer.borderWidth = 1
        btn0.layer.cornerRadius = 5
        btn0.layer.masksToBounds = true
        btn0.addAction { btn in
            self.navigationController?.pushViewController(MGDiffableDataViewController(), animated: true)
        }
        containerStackView.addArrangedSubview(btn0)
        
        let btn1 = UIButton()
        btn1.setTitle("Edit Scroll", for: .normal)
        btn1.layer.borderColor = MGColor.ButtonBackground13.cgColor
        btn1.layer.borderWidth = 1
        btn1.layer.cornerRadius = 5
        btn1.layer.masksToBounds = true
        containerStackView.addArrangedSubview(btn1)
        
        let btn2 = UIButton()
        btn2.setTitle("Edit Scroll", for: .normal)
        btn2.layer.borderColor = MGColor.BannerBackground.cgColor
        btn2.layer.borderWidth = 1
        btn2.layer.cornerRadius = 5
        btn2.layer.masksToBounds = true
        containerStackView.addArrangedSubview(btn2)
        
        let btn3 = UIButton()
        btn3.setTitle("Edit Scroll", for: .normal)
        btn3.layer.borderColor = MGColor.BannerBackground.cgColor
        btn3.layer.borderWidth = 1
        btn3.layer.cornerRadius = 5
        btn3.layer.masksToBounds = true
        btn3.setBackgroundColor(MGColor.Chart2, for: .normal)
        containerStackView.addArrangedSubview(btn3)
        
        let btn4 = UIButton()
        btn4.setTitle("Edit Scroll", for: .normal)
        btn4.layer.borderColor = MGColor.BannerBackground.cgColor
        btn4.layer.borderWidth = 1
        btn4.layer.cornerRadius = 5
        btn4.layer.masksToBounds = true
        btn4.setBackgroundColor(MGColor.Chart5, for: .normal)
        containerStackView.addArrangedSubview(btn4)
        btn4.lym
    }
}

