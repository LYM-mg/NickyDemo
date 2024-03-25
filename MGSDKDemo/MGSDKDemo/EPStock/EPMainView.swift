//
//  EPMainView.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2022/6/13.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

public protocol EPMainViewDataSource: NSObjectProtocol {
    // how many lines
    @available(iOS 11.0, *)
    func epMainView(_ epMainView: EPMainView, numberOfRowsInSection section: Int) -> Int
    // how many rows
    @available(iOS 11.0, *)
    func itemOfRow(_ epMainView: EPMainView)  -> [EPStcokInfo.Column]
//    // grouping
//    @available(iOS 11.0, *) func numberOfSectionsInEPMainView(in epMainView: EPMainView) -> Int
}

@objc
public protocol EPMainViewDelegate: NSObjectProtocol {
    // Customize the width of each column / the default width of each column is 80
    @available(iOS 11.0, *)
    @objc optional func widthForItemOnEPMainView(_ epMainView: EPMainView) -> [CGFloat];

}
 
public class EPMainView: UIView {
    var tableView: UITableView!
    
    weak var dataSource: EPMainViewDataSource!
    weak var delegate: EPMainViewDelegate?
    
    private var _items: [EPStcokInfo.Column] = [EPStcokInfo.Column]()
    private var _itemWidths: [CGFloat] = [CGFloat]()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setUpUI() {
        // Tableview
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.backgroundColor = UIColor.clear
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        self.addSubview(tableView)
        
        tableView.layoutMatchParent(parentView: self)
    }
}

extension EPMainView: UITableViewDataSource, UITableViewDelegate {
    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if let dataSource = self.dataSource {
            return dataSource.epMainView(self, numberOfRowsInSection: section)
        }
        return 0;
    }
    
    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        var cell = tableView.dequeueReusableCell(withIdentifier: "EPStockCell") as? EPStockCell
        
        if ((cell == nil)) {
            cell = EPStockCell(style: .default, reuseIdentifier: "EPStockCell", items: items(), itemWidths: self.itemWidth())
        }
        
        return cell!
    }
    
    public func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return  section == 0 ? 60 : 0
    }
    
    public func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == 0 {
            var view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "StockHeader")
            if ((view == nil)) {
                view = StockHeader(reuseIdentifier: "StockHeader", items: items(), itemWidths: self.itemWidth())
            }
            return view
        }else {
            return nil
        }
    }
    
    func items() -> [EPStcokInfo.Column] {
        if (_items.count != 0) {
            return _items;
        }
        _items = dataSource.itemOfRow(self)
        return _items;
    }
    
    
    func itemWidth() -> [CGFloat] {
        if (_itemWidths.count != 0) {
            return _itemWidths;
        }
        if let delegate = self.delegate,
            (delegate.responds(to: #selector(EPMainViewDelegate.widthForItemOnEPMainView(_:)))) {
            self._itemWidths = delegate.widthForItemOnEPMainView!(self)
        }
        return _itemWidths;
    }
}
