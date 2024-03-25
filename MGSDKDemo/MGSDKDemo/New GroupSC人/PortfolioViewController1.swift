//
//  PortfolioViewController.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2022/5/26.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit
fileprivate struct RatioBarRatioBarChartConfiguration {
    static let kChartHeight: CGFloat = 50
    static let kChartMinimumWidth: CGFloat = 5
    static let kSpaceBetweenChartAndInfo: CGFloat = 8
    static let kSpaceBetweenInfo: CGFloat = 4
}


class PortfolioViewController1: BaseViewController {
    
    private(set) var ratioBarChart: PortfolioRatioBarChart = {
        let style = PortfolioRatioBarChart.PortfolioRatioBarChartStyle.defaultChartStyle()
            .withChartHeight(RatioBarRatioBarChartConfiguration.kChartHeight)
            .withShowSeperator(true)
            .withMinimumAssetWidth(RatioBarRatioBarChartConfiguration.kChartMinimumWidth)
            .withAssetNameFont(UIFont.systemFont(ofSize: 14))
            .withAssetValueFont(UIFont.systemFont(ofSize: 14))
            .withSpaceBetweenChartAndInfo(RatioBarRatioBarChartConfiguration.kSpaceBetweenChartAndInfo)
            .withSpaceBetweenInfoRows(RatioBarRatioBarChartConfiguration.kSpaceBetweenInfo)
        return PortfolioRatioBarChart(withMultiAsset: [], style: style, assetCategoryInfo: false)
    }()
    
    lazy var scrollView: UIScrollView = {
        let view = UIScrollView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.delegate = self
        return view
    }()

    lazy var stackView: UIStackView = {
        let view = UIStackView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.axis = .vertical
        view.spacing = 0
        return view
    }()
    
    lazy var stackRowView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        navigationController?.title = "Portfolio"
        setupViews()
        // Do any additional setup after loading the view.
    }
    

    
    // MARK: - setupViews
    func setupViews() {
        ratioBarChart.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white

        scrollView.addSubview(stackView)
        view.addSubview(scrollView)
        
        for _ in 0...3 {
            autoreleasepool {
                let scrollLabel = MGScrollLabelView()
                scrollLabel.translatesAutoresizingMaskIntoConstraints = false
                scrollLabel.text = "还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月...还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月..."
                scrollLabel.backgroundColor = .red
                stackView.addArrangedSubview(scrollLabel)
            }
        }
        stackView.addArrangedSubview(stackRowView)
        
        for _ in 0...20 {
            autoreleasepool {
                let scrollLabel = UILabel()
                scrollLabel.translatesAutoresizingMaskIntoConstraints = false
                scrollLabel.text = """
                还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月...还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月...
                还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月...还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月...
                """
                scrollLabel.numberOfLines = 0
                stackView.addArrangedSubview(scrollLabel)
            }
        }


        NSLayoutConstraint.activate([
            // stackview
            stackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            stackView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            stackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            stackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.safeAreaLayoutGuide.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        
        var assetList = [ProtfolioMarketAssetInfo]()
        assetList.append(ProtfolioMarketAssetInfo(assetName: "HK", assetShare: 40, displayAssetShare: "40%", color: .yellow))
        assetList.append(ProtfolioMarketAssetInfo(assetName: "CN", assetShare: 25, displayAssetShare: "25%", color: .red))
        assetList.append(ProtfolioMarketAssetInfo(assetName: "SH", assetShare: 15, displayAssetShare: "15%", color: .blue))
        assetList.append(ProtfolioMarketAssetInfo(assetName: "US", assetShare: 15, displayAssetShare: "15%", color: .brown))
        assetList.append(ProtfolioMarketAssetInfo(assetName: "SG", assetShare: 5, displayAssetShare: "5%", color: .black))
        ratioBarChart.marketAssetInfoList = assetList
    }
}

extension PortfolioViewController1: UIScrollViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if scrollView.contentOffset.y <= -9 {
            hideModule(ratioBarChart)
        }else {
            showModule(ratioBarChart)
        }
    }
    
    func hideModule(_ module: PortfolioRatioBarChart) {
        module.removeFromSuperview()
        stackRowView.addSubview(module)
        NSLayoutConstraint.activate([
            module.leadingAnchor.constraint(equalTo: stackRowView.leadingAnchor),
            module.trailingAnchor.constraint(equalTo: stackRowView.trailingAnchor),
            module.bottomAnchor.constraint(equalTo: stackRowView.bottomAnchor),
            module.topAnchor.constraint(equalTo: stackRowView.topAnchor)
        ])
    }

    /// enablePreviewButton
    func showModule(_ module: PortfolioRatioBarChart) {
        module.removeFromSuperview()
        self.view.addSubview(module)
        NSLayoutConstraint.activate([
            module.leadingAnchor.constraint(equalTo: self.view.leadingAnchor),
            module.trailingAnchor.constraint(equalTo: self.view.trailingAnchor),
            module.topAnchor.constraint(equalTo: self.view.topAnchor, constant: kNavBarH),
            module.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}
