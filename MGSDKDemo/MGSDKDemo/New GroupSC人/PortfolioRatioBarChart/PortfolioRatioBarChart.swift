//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import UIKit

final class PortfolioRatioBarChart: UIView {
    private lazy var containerView: UIView = {
        let containerView = UIView()
        containerView.backgroundColor = .clear
        return containerView
    }()

    private lazy var chartContainer: UIView = {
        let chartContainer = UIView()
        chartContainer.backgroundColor = .clear
        return chartContainer
    }()

    // type and style variables
    private var style: PortfolioRatioBarChartStyle

    // decision making variables
    private var isSorted: Bool = false
    private var showAssetDistributionInfo: Bool = false

    // Data variables
    var marketAssetInfoList: [ProtfolioMarketAssetInfo] {
        didSet {
            setupView()
            setupConstraints()
        }
    }

    // dimension variables
    private let kMaxElementsInARow: Int = PortfolioRatioBarChartConstants.maxElementsInRow
    private var totalShare: CGFloat = PortfolioRatioBarChartConstants.defaultShare

    // read only custom property
    private var assetChartHeight: CGFloat {
        style.chartHeight
    }

    // MARK: - Lifecycle methods

    override func layoutSubviews() {
        super.layoutSubviews()
        renderChartView()
    }

    init(
        withMultiAsset marketAssetInfoList: [ProtfolioMarketAssetInfo],
        style: PortfolioRatioBarChartStyle,
        assetCategoryInfo: Bool,
        showSorted: Bool = false
    ) {
        self.marketAssetInfoList = marketAssetInfoList
        self.style = style
        isSorted = showSorted
        showAssetDistributionInfo = assetCategoryInfo
        super.init(frame: .zero)

        if marketAssetInfoList.count > 0 {
            setupView()
            setupConstraints()
        }
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - setup methods

extension PortfolioRatioBarChart {
    public func configureRatioBarChart(marketAssetInfoList: [ProtfolioMarketAssetInfo]) {
        let nonZeroAssetList = marketAssetInfoList.filterNonZeroAssets()
        if nonZeroAssetList.count > 0 {
            showAllocationChart()
            self.marketAssetInfoList = marketAssetInfoList
        } else {
            hideAllocationChart()
        }
    }

    private func showAllocationChart() {
        isHidden = false
    }

    private func hideAllocationChart() {
        isHidden = true
    }
}

// MARK: - setup methods

private extension PortfolioRatioBarChart {
    func setupConstraints() {
        containerView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        chartContainer.translatesAutoresizingMaskIntoConstraints = false

        // set  height of progress bar
        NSLayoutConstraint.activate([
            chartContainer.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            chartContainer.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            chartContainer.topAnchor.constraint(equalTo: containerView.topAnchor),
            chartContainer.heightAnchor.constraint(equalToConstant: assetChartHeight)
        ])

        if !showAssetDistributionInfo {
            chartContainer.bottomAnchor.constraint(equalTo: containerView.bottomAnchor).isActive = true
        }
    }

    func renderChartView() {
        // set total share value
        setTotalShare()

        if isSorted {
            sortedAssets()
        }

        // setup horizontal chart
        setupHorizontalStackedBar()
    }

    func setupHorizontalStackedBar() {
        chartContainer.removeAllSubViews()
        let horizontalStackView = getStackView()

        chartContainer.addSubview(horizontalStackView)

        NSLayoutConstraint.activate([
            horizontalStackView.leadingAnchor.constraint(equalTo: chartContainer.leadingAnchor),
            horizontalStackView.topAnchor.constraint(equalTo: chartContainer.topAnchor),
            horizontalStackView.bottomAnchor.constraint(equalTo: chartContainer.bottomAnchor)
        ])

        marketAssetInfoList.filterNonZeroAssets().forEach {
            let assetView = UIView()
            assetView.backgroundColor = $0.color
            NSLayoutConstraint.activate([
                assetView.widthAnchor.constraint(equalToConstant: chartFillWidth(assetShare: $0.assetShare))
            ])
            horizontalStackView.addArrangedSubview(assetView)
        }
    }

    func getStackView() -> UIStackView {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .fill
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.spacing = style.seperatorWidth
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }

    func setupView() {
        containerView.removeFromSuperview()
        containerView.removeAllSubViews()

        addSubview(containerView)

        containerView.addSubview(chartContainer)

        if showAssetDistributionInfo {
            setupAssetInformationView(
                containerView: containerView,
                chartContainer: chartContainer
            )
        }
    }

    func setupAssetInformationView(
        containerView: UIView,
        chartContainer: UIView
    ) {
        // information view
        let informationContainer = UIView()
        containerView.addSubview(informationContainer)

        informationContainer.accessibilityIdentifier = "kAIDAssetInformationContainerView"
        informationContainer.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            informationContainer.topAnchor.constraint(
                equalTo: chartContainer.bottomAnchor,
                constant: style.spaceBetweenChartAndInfo
            ),
            informationContainer.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            informationContainer.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            informationContainer.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])

        createInformationView(parentView: informationContainer)
    }

    func createInformationView(parentView: UIView) {
        let stackView = UIStackView()
        stackView.alignment = .fill
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.spacing = style.spaceBetweenInfoRows

        parentView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: parentView.topAnchor),
            stackView.bottomAnchor.constraint(equalTo: parentView.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: parentView.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: parentView.trailingAnchor)
        ])

        var stack = getAssetStack()
        stackView.addArrangedSubview(stack)
        var count = 1
        for asset in marketAssetInfoList {
            stack = addAssetWithStack(
                count: &count,
                asset: asset,
                innerStack: stack,
                outerStack: stackView
            )
            count += 1
        }
    }

    @discardableResult func addAssetWithStack(
        count: inout Int,
        asset: ProtfolioMarketAssetInfo,
        innerStack: UIStackView,
        outerStack: UIStackView
    ) -> UIStackView {
        var stack: UIStackView = innerStack

        if count > kMaxElementsInARow {
            count = 1
            stack = getAssetStack()
            outerStack.addArrangedSubview(stack)
        }

        let infoView = PortfolioAssetInfoView(asset: asset, style: style)
        stack.addArrangedSubview(infoView)
        infoView.accessibilityIdentifier = "kAIDAssetInfoView"

        return stack
    }

    func getAssetStack() -> UIStackView {
        let stack = UIStackView()
        stack.alignment = .leading
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.spacing = style.spaceBetweenInfoColumns
        return stack
    }
}

// MARK: - Utility methods

private extension PortfolioRatioBarChart {
    func chartFillWidth(assetShare: Double) -> CGFloat {
        var width = actualWidth(
            assetShare: assetShare,
            totalShare: totalShare
        )
        if width < style.minimumAssetWidth, assetShare > 0 {
            width = style.minimumAssetWidth
        }
        return width
    }

    func actualWidth(
        assetShare: Double,
        totalShare: CGFloat
    ) -> CGFloat {
        (getBarContainerFrameWidth() * CGFloat(abs(assetShare))) / totalShare
    }

    func sortedAssets() {
        let sortedAssets = marketAssetInfoList.sorted(by: { (asset1, asset2) -> Bool in
            asset1.assetShare > asset2.assetShare
        })
        marketAssetInfoList = sortedAssets
    }

    func setTotalShare() {
        var total: CGFloat = 0
        for asset in marketAssetInfoList {
            total += CGFloat(abs(asset.assetShare))
        }

        totalShare = total

        // update if any asset width is below than minimum required width
        updateTotalShareIfRequired()
    }

    func updateTotalShareIfRequired() {
        var currentTotalShare = totalShare

        // update total share if any asset share is below than minimum asset share width
        let onePixelShare = currentTotalShare / getBarContainerFrameWidth()
        for asset in marketAssetInfoList.filterNonZeroAssets() {
            let width = actualWidth(
                assetShare: asset.assetShare,
                totalShare: totalShare
            )
            if width < style.minimumAssetWidth {
                currentTotalShare -= (width * onePixelShare)
                currentTotalShare += (style.minimumAssetWidth * onePixelShare)
            }
        }

        totalShare = currentTotalShare
    }

    // actual frame width is total width minus separator widths
    func getBarContainerFrameWidth() -> CGFloat {
        guard !marketAssetInfoList.isEmpty else {
            return frame.size.width
        }

        let numberOfSeparator = marketAssetInfoList.count - 1
        return frame.size.width - style.seperatorWidth * CGFloat(numberOfSeparator)
    }
}

extension PortfolioRatioBarChart {
    struct PortfolioRatioBarChartStyle {
        private let defaults: DefaultProperties
        private var overrides: ConfigurableProperties

        // MARK: Internal Methods

        init(defaults: DefaultProperties) {
            self.defaults = defaults

            overrides = ConfigurableProperties(assetNameFont: defaults.assetNameFont, assetValueFont: defaults.assetValueFont, assetNameTextColor: defaults.assetNameTextColor, assetValueTextColor: defaults.assetValueTextColor, showSeperator: defaults.showSeperator, seperatorColor: defaults.seperatorColor, seperatorWidth: defaults.seperatorWidth, minimumAssetWidth: defaults.minimumAssetWidth, chartHeight: defaults.chartHeight, spaceBetweenChartAndInfo: defaults.spaceBetweenChartAndInfo, spaceBetweenInfoRows: defaults.spaceBetweenInfoRows)
        }

        // MARK: Methods (Builder)

        static func defaultChartStyle() -> PortfolioRatioBarChartStyle {
            let defaultProperties = DefaultProperties()
            return PortfolioRatioBarChartStyle(defaults: defaultProperties)
        }

        func withAssetNameFont(_ font: UIFont) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.assetNameFont = font
            return style
        }

        func withAssetValueFont(_ font: UIFont) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.assetValueFont = font
            return style
        }

        func withAssetNameTextColor(_ color: UIColor) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.assetNameTextColor = color
            return style
        }

        func withAssetValueTextColor(_ color: UIColor) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.assetValueTextColor = color
            return style
        }

        func withShowSeperator(_ show: Bool) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.showSeperator = show
            return style
        }

        func withSeperatorColor(_ color: UIColor) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.seperatorColor = color
            return style
        }

        func withSeperatorWidth(_ width: CGFloat) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.seperatorWidth = width
            return style
        }

        func withMinimumAssetWidth(_ width: CGFloat) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.minimumAssetWidth = width
            return style
        }

        func withChartHeight(_ height: CGFloat) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.chartHeight = height
            return style
        }

        func withSpaceBetweenChartAndInfo(_ space: CGFloat) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.spaceBetweenChartAndInfo = space
            return style
        }

        func withSpaceBetweenInfoRows(_ space: CGFloat) -> PortfolioRatioBarChartStyle {
            var style = self
            style.overrides.spaceBetweenInfoRows = space
            return style
        }
    }
}

// MARK: - PortfolioRatioBarChart.PortfolioRatioBarChartStyle defaults

extension PortfolioRatioBarChart.PortfolioRatioBarChartStyle {
    var assetNameFont: UIFont {
        overrides.assetNameFont
    }

    var assetValueFont: UIFont {
        overrides.assetValueFont
    }

    var assetNameTextColor: UIColor {
        overrides.assetNameTextColor
    }

    var assetValueTextColor: UIColor {
        overrides.assetValueTextColor
    }

    var showSeperator: Bool {
        overrides.showSeperator
    }

    var seperatorColor: UIColor {
        overrides.seperatorColor
    }

    var seperatorWidth: CGFloat {
        overrides.seperatorWidth
    }

    var minimumAssetWidth: CGFloat {
        overrides.minimumAssetWidth
    }

    var chartHeight: CGFloat {
        overrides.chartHeight
    }

    var spaceBetweenChartAndInfo: CGFloat {
        overrides.spaceBetweenChartAndInfo
    }

    var spaceBetweenInfoRows: CGFloat {
        overrides.spaceBetweenInfoRows
    }

    var spaceBetweenInfoColumns: CGFloat {
        defaults.spaceBetweenInfoCoulmns
    }

    // MARK: Custom Types

    struct DefaultProperties {
        var assetNameFont = UIFont.systemFont(ofSize: 14)
        var assetValueFont = UIFont.systemFont(ofSize: 14)
        var assetNameTextColor: UIColor = UIColor.orange
        var assetValueTextColor: UIColor =  UIColor.black
        var showSeperator: Bool = false
        var seperatorColor: UIColor = UIColor.lightGray
        var seperatorWidth: CGFloat = PortfolioRatioBarChartConstants.defaultSeperatorWidth
        var minimumAssetWidth: CGFloat = PortfolioRatioBarChartConstants.defaultMinimumWidth
        var chartHeight: CGFloat = PortfolioRatioBarChartConstants.defaultChartHeight
        var spaceBetweenChartAndInfo: CGFloat = PortfolioRatioBarChartConstants.containerPadding
        var spaceBetweenInfoRows: CGFloat = PortfolioRatioBarChartConstants.defaultInfoRowsPadding
        var spaceBetweenInfoCoulmns: CGFloat = PortfolioRatioBarChartConstants.defaultInfoColumnsPadding
    }

    struct ConfigurableProperties {
        var assetNameFont: UIFont
        var assetValueFont: UIFont
        var assetNameTextColor: UIColor
        var assetValueTextColor: UIColor
        var showSeperator: Bool
        var seperatorColor: UIColor
        var seperatorWidth: CGFloat
        var minimumAssetWidth: CGFloat
        var chartHeight: CGFloat
        var spaceBetweenChartAndInfo: CGFloat
        var spaceBetweenInfoRows: CGFloat
    }
}

private extension Sequence where Iterator.Element == ProtfolioMarketAssetInfo {
    func filterNonZeroAssets() -> [ProtfolioMarketAssetInfo] {
        filter { $0.assetShare != 0 }
    }
}
