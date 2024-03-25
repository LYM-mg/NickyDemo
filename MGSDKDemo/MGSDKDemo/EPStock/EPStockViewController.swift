//
//  EPStockViewController.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2022/6/13.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class EPStockViewController: UIViewController {

    var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.view.backgroundColor = .white

        // Tableview
//        let tableView = UITableView(frame: .zero, style: .grouped)
//        tableView.backgroundColor = UIColor.clear
//        tableView.translatesAutoresizingMaskIntoConstraints = false
//        tableView.separatorStyle = .none
//        tableView.delegate = self
//        tableView.dataSource = self
//
////        tableView.register(EPStockCell.self, forCellReuseIdentifier: "EPStockCell")
//
//        self.view.addSubview(tableView)
//        tableView.layoutMatchParent(parentView: self.view)
        
        let epMainView = EPMainView()
        epMainView.dataSource = self
        epMainView.delegate = self
        
        self.view.addSubview(epMainView)
        epMainView.layoutMatchParent(parentView: self.view)
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.add, target: self, action: #selector(self.rightClick))
        
        
    }

    deinit {
        print("\(self) deinit")
    }
    
    @objc func rightClick() {
        
        self.show(MGGridViewController(), sender: nil)
    }
}

extension EPStockViewController: EPMainViewDataSource, EPMainViewDelegate {
    func epMainView(_ epMainView: EPMainView, numberOfRowsInSection section: Int) -> Int {
        10
    }
    
    func itemOfRow(_ epMainView: EPMainView) -> [EPStcokInfo.Column] {
        EPStcokInfo.Column.allColumns
    }
}

//extension EPStockViewController: UITableViewDataSource, UITableViewDelegate {
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return 10
//    }
//    
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        var cell = tableView.dequeueReusableCell(withIdentifier: "EPStockCell") as? EPStockCell
//        
//        if ((cell == nil)) {
//            cell = EPStockCell(style: .default, reuseIdentifier: "EPStockCell", items: EPStcokInfo.Column.allColumns)
//        }
//        
//        return cell!
//    }
//    
//    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//        return  section == 0 ? 60 : 0
//    }
//    
//    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
//        if section == 0 {
//            var view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "StockHeader")
//            if ((view == nil)) {
//                view = StockHeader(reuseIdentifier: "StockHeader", items: EPStcokInfo.Column.allColumns)
//                view?.frame.size.height = 60
//            }
//            return view
//        }else {
//            return nil
//        }
//    }
//}
