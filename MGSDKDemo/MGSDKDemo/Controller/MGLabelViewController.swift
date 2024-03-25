//
//  MGLabelViewController.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2021/3/26.
//  Copyright © 2021 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class MGLabelViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        self.view.backgroundColor = .white
    
        let scrollLabel = MGScrollLabelView()
        scrollLabel.translatesAutoresizingMaskIntoConstraints = false
        scrollLabel.text = "还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月...还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月..."
        scrollLabel.backgroundColor = .red
        self.view.addSubview(scrollLabel)
        
        
        let oneByone = MGTextOneByOneLabel(text: "还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月...还是月西江更有意境:日暮江水远,入夜随风迁,秋叶乱水月...")
        oneByone.translatesAutoresizingMaskIntoConstraints = false
        oneByone.backgroundColor = .orange
        self.view.addSubview(oneByone)
        oneByone.startDisplay()
        
        // 第四种
        scrollLabel.leftAnchor.constraint(equalTo: self.view.leftAnchor,constant: 20).isActive = true
        scrollLabel.topAnchor.constraint(equalTo: self.view.topAnchor,constant: 120).isActive = true
        scrollLabel.rightAnchor.constraint(equalTo: self.view.rightAnchor,constant: -20).isActive = true
        scrollLabel.heightAnchor.constraint(equalToConstant: 30).isActive = true
        
        oneByone.topAnchor.constraint(equalTo: scrollLabel.bottomAnchor,constant: 30).isActive = true
        oneByone.leftAnchor.constraint(equalTo: self.view.leftAnchor,constant: 20).isActive = true
        oneByone.rightAnchor.constraint(equalTo: self.view.rightAnchor,constant: -20).isActive = true
        DispatchQueue.main.async {
            oneByone.heightAnchor.constraint(equalToConstant: oneByone.frame.size.height+10).isActive = true
        }
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
