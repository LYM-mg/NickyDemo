//
//  TWOViewController.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2020/12/17.
//  Copyright © 2020 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class TWOViewController: UIViewController, UICollectionViewDelegateFlowLayout {
    var name: String = "123"
    var timer: Timer?
    var collectionView: UICollectionView?
    var tableView: UITableView?
    var FlowLayout: UICollectionViewFlowLayout?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationItem.title = "Animation"
//        collectionView
        FlowLayout?.footerReferenceSize = UICollectionViewFlowLayout.automaticSize
//        tableView?.rowHeight = UITableView.automaticDimension
        self.view.backgroundColor = .white
        timer = Timer.every(2) { [weak self] in
            print(self?.name ?? "")
        }
        
        let view = MGSquaresAnimationView(frame: CGRect(x: 0, y: 0, width: self.view.frame.width, height: self.view.frame.height),animationViewType: .Square(animationLayerTintColor: UIColor.white, squareSize: 60))
//        let view = MGSquaresAnimationView(animationViewType: .Circle(ballWidth: 30))
        self.view.addSubview(view)
        view.startAnimating()
        
        //        self.showMGHUD()
        //        self.showActivityIndicator()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            //            self.hideActivityIndicator()
            //            self.hideMGHUD()
            view.stopAnimating()
            view.removeFromSuperview()
        }
        
        
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Label", style: .done, target: self, action: #selector(rightClick))
    }
    
    @objc func rightClick() {
        self.navigationController?.pushViewController(MGLabelViewController(), animated: true)
    }
    
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        //导航栏纯透明
        self.navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
        self.navigationController?.navigationBar.shadowImage = UIImage()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        // 不透明
        self.navigationController?.navigationBar.setBackgroundImage(nil, for: .default)
        self.navigationController?.navigationBar.shadowImage = nil
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.navigationController?.popViewController(animated: true)
    }
    
    deinit {
        print("\(self) deinit")
        timer?.invalidate()
        timer = nil
    }
}
