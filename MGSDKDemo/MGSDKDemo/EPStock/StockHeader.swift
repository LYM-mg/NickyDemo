//
//  StockHeader.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2022/6/13.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class StockHeader: UITableViewHeaderFooterView {
    var items: [EPStcokInfo.Column] = [EPStcokInfo.Column]()
    private var _isAllowedNotification: Bool = false
    private var _lastOffsetX: CGFloat = 0
    private var _setFrame: Bool = false
    
    lazy var stackView: UIStackView = {
        let view = UIStackView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.axis = .horizontal
        view.spacing = 1
        return view
    }()

    fileprivate lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.lineBreakMode = .byWordWrapping
        label.backgroundColor = .red
        label.textColor = UIColor.black
        label.textAlignment = .center
        label.numberOfLines = 0
        label.adjustsFontSizeToFitWidth = true
        return label
    }()
    
    fileprivate lazy var rightScrollView: UIScrollView = {
        let rightScrollView = UIScrollView(frame: .zero)
        rightScrollView.translatesAutoresizingMaskIntoConstraints = false
        rightScrollView.showsVerticalScrollIndicator = false
        rightScrollView.showsHorizontalScrollIndicator = false
        rightScrollView.delegate = self
//        rightScrollView.bounces = false
        return rightScrollView
    }()
    
    convenience init(reuseIdentifier: String?, items: [EPStcokInfo.Column], itemWidths: [CGFloat] = [CGFloat]()) {
        self.init(reuseIdentifier: reuseIdentifier)
        self.items = items
        creatLabelForInRightScrollView(items: items, itemWidths: itemWidths)
    }
    
    override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
        setUpUI()
        setUpNotification()
    }
    
    func setUpNotification() {
        NotificationCenter.default.addObserver(forName: NSNotification.Name(EPStcokInfo.EPContentOffsetXNotiName), object: nil, queue: .main) { [weak self] noti in
            guard let self = self else { return }
            guard let userInfo = noti.userInfo,
                  let offsetX = userInfo["cellOffsetX"] as? CGFloat else { return }
            
            if ((noti.object as? StockHeader) != self) {
                self._isAllowedNotification = true
                if (self._lastOffsetX != offsetX) {
                    self.rightScrollView.setContentOffset(CGPoint(x: offsetX, y: 0), animated: false)
                }
                self._lastOffsetX = offsetX;
            }else{
                self._isAllowedNotification = false
            }
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setUpUI() {
        self.addSubview(stackView)
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(rightScrollView)
        
        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 0),
            stackView.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: 0),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: 0),
            stackView.heightAnchor.constraint(equalTo: heightAnchor),
            
            titleLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            titleLabel.topAnchor.constraint(equalTo: self.topAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            titleLabel.widthAnchor.constraint(equalToConstant: 100),
           

            rightScrollView.leftAnchor.constraint(equalTo: titleLabel.rightAnchor),
            rightScrollView.rightAnchor.constraint(equalTo: self.rightAnchor),
            rightScrollView.topAnchor.constraint(equalTo: self.topAnchor),
            rightScrollView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
        ])
    }
    
    public func creatLabelForInRightScrollView(items: [EPStcokInfo.Column], itemWidths: [CGFloat] = [CGFloat]()) {
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            if itemWidths.count > 0, items.count != itemWidths.count {
                fatalError("Error: items.count != itemWidths.count")
            }

            let size = self.frame.size
            var startX: CGFloat = 0;
            autoreleasepool {
                for (i,item) in items.enumerated() {
                    let label1 = UILabel()
                    let width = itemWidths.count > 0 ? itemWidths[i] : item.getWidth()
                    label1.frame = CGRect(x: startX, y: 0, width: width, height: size.height)
                    startX += width
                    label1.numberOfLines = 0
                    label1.font = UIFont.systemFont(ofSize: 14)
                    label1.textAlignment = .center
                    label1.backgroundColor = UIColor.randomColor()
                    label1.text = item.getStringValue()
                    self.rightScrollView.addSubview(label1)
                }
            }
            if itemWidths.count > 0  {
                let width = itemWidths.reduce(0, { $0 + $1 })
                self.rightScrollView.contentSize = CGSize(width: width, height: 0)
            }else {
                self.rightScrollView.contentSize = CGSize(width: EPStcokInfo.Column.getTotalWidth(), height: 0)
            }
        }
    }
    
    public func creatCustomViewForInRightScrollView(items: [EPStcokInfo.Column], itemWidths: [CGFloat] = [CGFloat]()) {
        if itemWidths.count > 0, items.count != itemWidths.count {
            fatalError("Error: items.count != itemWidths.count")
        }
        
        let size = self.frame.size;
        var startX: CGFloat = 0;
        
        items.forEach  { item in
            switch item {
            case .averagePurchasePrice:
                break
            case .symbol:
                break
            default:
                break
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setScrollview() {
        let size = self.frame.size;
        self.rightScrollView.frame = CGRect(origin: .zero, size: size)
    }
    
    override func layoutSubviews() {
        if !self.frame.isEmpty && !_setFrame {
            self.setScrollview()
        }
    }

    deinit {
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(EPStcokInfo.EPContentOffsetXNotiName), object: nil)
    }
}


extension StockHeader: UIScrollViewDelegate {
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        _isAllowedNotification = false
    }

    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        _isAllowedNotification = false
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if (!_isAllowedNotification) {
            // It is only by itself that it sends notifications to tableView and other cells
            NotificationCenter.default.post(name: NSNotification.Name(EPStcokInfo.EPContentOffsetXNotiName), object: self, userInfo: ["cellOffsetX": scrollView.contentOffset.x, "tableViewHeadView": 0])
        }
        _isAllowedNotification = false;
    }
}

