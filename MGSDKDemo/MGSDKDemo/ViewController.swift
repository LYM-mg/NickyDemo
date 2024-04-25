//
//  ViewController.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2020/12/11.
//  Copyright © 2020 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit
import MGSDK

class MMMM: NSObject {
    static let share = MMMM()
    let sema = DispatchSemaphore(value: 0)
    var hhh: String {
        var str = "2222"
        DispatchQueue.main.async {[weak self] in
            str = "11111"
            print("21323")
            self?.sema.signal()
        }
        
        sema.wait()
        return str
    }
    
    func sssss(complete: @escaping (String) -> ()) {
        
    }
    
    func sssss12(complete: @escaping (String) -> ()) -> String {
        var str = "3333"
        let sema = DispatchSemaphore(value: 0)
        DispatchQueue.main.asyncAfter(deadline: .now()+0.5) {
            str = "4444"
            self.sema.signal()
        }
        sema.wait()
        return str
    }
}



class ViewController: BaseViewController, MGParticleAble {

    @IBOutlet weak var autolabel: UILabel!
    @IBOutlet weak var lbWidthCon: NSLayoutConstraint!
    var red = MGRedView.loadViewWithNib()
    let ideaTextView = MGTextView()
    let mm = MMMM.share
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let p = MGPerson(name: "123")
        p.gotoSchool()
        
//        self.view.addSubview(red)
        
        ideaTextView.placeHolderTextColor = UIColor.red
        ideaTextView.placeHolderText = "1234567890"
        ideaTextView.delegate = self
//        ideaTextView.isEditable = false
        ideaTextView.isSelectable = true
//        ideaTextView.dataDetectorTypes = [.address]
        ideaTextView.backgroundColor = UIColor.orange
        ideaTextView.frame =  CGRect(x: 20, y: 100, width: 300, height: 120)
        ideaTextView.mgDataDetectorTypes = [.all]
        ideaTextView.linkTextColor = UIColor.white
        ideaTextView.addressTextColor = .red
        ideaTextView.text = "谷歌搜索好用 http://www.google.com 搜索用什么 百度联系方式：13750525922一下你知道(0753)3453555，收货地址广东省广州市番禺区大石礼村大市街二巷一号，我就测试一下啊，广东省兴宁市罗浮镇。好喽就这样，测试一下一下"
        ideaTextView.tintColor = .white
        self.view.addSubview(ideaTextView)
        // 创建你的自定义键盘
        let bottom = (UIApplication.shared.windows.filter { $0.isKeyWindow }.first?.safeAreaInsets.bottom ?? 0)
        let customKeyboard = CustomKeyboardView(frame: CGRect(x: 0, y: 0, width: view.frame.size.width, height: 225+bottom))
        customKeyboard.keyboardInputKeyDelegate = ideaTextView
        
        // 将自定义键盘设置为 UITextView 的输入视图
        ideaTextView.inputView = customKeyboard
        
        
        
        let label = MGLable()
        label.numberOfLines = 0
        label.backgroundColor = UIColor.orange
        label.frame =  CGRect(x: 20, y: ideaTextView.bottom + 20, width: 300, height: 100)
        label.linkTextColor = UIColor.red
        label.setTextWithLinkAttribute(text: "谷歌搜索好用http://www.google.com搜索用什么https://www.baidu.com百度一下你知道")
        label.isUserInteractionEnabled = true
        label.addGestureRecognizer(UITapGestureRecognizer.init(actionBlock: { [weak self] _ in
            self?.show(NickyViewController(), sender: nil)
        }))
        self.view.addSubview(label)
        
        let btn = UIButton()
        btn.backgroundColor = UIColor.orange
        btn.frame =  CGRect(x: 20, y: label.bottom + 20, width: 300, height: 30)
        btn.setTitle("测试控制器", for: .normal)
        btn.addGestureRecognizer(UITapGestureRecognizer.init(actionBlock: { [weak self] _ in
            self?.show(NickyViewController(), sender: nil)
        }))
        self.view.addSubview(btn)
        
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.add, target: self, action: #selector(self.rightClick))
        self.navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.search, target: self, action: #selector(self.leftClick))
        
        let customKeyboard1 = CustomNumberKeyboard(frame: CGRect(x: 0, y: btn.bottom+20, width: view.frame.size.width, height: 200))
        customKeyboard1.backgroundColor = .red
        self.view.addSubview(customKeyboard1)
    }

    deinit {
        print("\(self) deinit")
    }
    
    @objc func leftClick() {
        self.show(EPStockViewController(), sender: nil)
    }
    
    @objc func addClick() {
        let name = "MG--"
        if let range = ideaTextView.selectedTextRange {
            ideaTextView.replace(range, withText: name)
            ideaTextView.selectedRange = NSMakeRange(name.count+ideaTextView.selectedRange.location+name.count, 0)
        }
    }
    
    var hh: String {
        return ss()
    }
    
    func ss() -> String {
        let sema = DispatchSemaphore(value: 1)
    
        var str = "2222"
        // 网络请求
        // DispatchQueue.main.async
        // DispatchQueue.global().async
        DispatchQueue.main.async {
            str = "11111"
//            print("21323")
            sema.signal()
        }
        
        sema.wait()
        return str
    }
    
    @objc func rightClick() {
        let str = self.hh
//        Thread.sleep(forTimeInterval: 1)
        print(str)
        
        self.show(PortfolioViewController1(), sender: nil)
//        self.show(PortfolioViewController1(), sender: nil)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        TagsManagerTools.trackManager.track("AMHQuote", "10")
        
//        let vc = OrderStatusViewControllerSingapore(tracker: StockTrackManager())
//        vc.defaultBackgroundColor = .black
//        vc.defaultStatusBarStyle = .lightContent
//        let nav = UINavigationController(rootViewController: vc)
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: true, completion: nil)
        
        
        self.show(PortfolioViewController(), sender: nil)
        self.autolabel.adjustsFontSizeToFitWidth = true
        
        self.addClick()
//        let str = self.hh
//        print(str)
        
//        let nav = UINavigationController(rootViewController: MGWebViewController(title: "123", urlStr: "https://www.baidu.com"))
//        nav.modalPresentationStyle = .fullScreen
//        self.show(nav, sender: nil)
//        ideaTextView.setTextWithLinkAttribute(text: "谷歌搜索好用 http://www.google.com 搜索用什么 百度联系方式：13750525922一下你知道3453555，收货地址广东省广州市番禺区大石礼村大市街二巷一号。好喽就这样，测试一下一下")
        
        
//        let location = ideaTextView.selectedRange.location;
//        let length = ideaTextView.selectedRange.length;
//        if let start = ideaTextView.position(from: ideaTextView.beginningOfDocument, offset: location),
//           let end = ideaTextView.position(from: start, offset: length),
//           let range = ideaTextView.textRange(from: start, to: end)
//        {
//            ideaTextView.replace(range, withText: "MG--")
//        }
//        ideaTextView.replace(ideaTextView.selectedRange, withText: "MG--")
        
//        // 将UITextView中的内容进行调整（主要是在光标所在的位置进行字符串截取，再拼接你需要插入的文字即可）
//        let content = ideaTextView.text!;
//        let result = content[0..<location] + "MG123" + content[location..<content.count]
//        // 将调整后的字符串添加到UITextView上面
//        ideaTextView.text = result
        
//        let optionMenu = UIAlertController(title: "123", message: "configType.title", preferredStyle: .alert)
//        let action1 = UIAlertAction(title: "1", style: .default, handler:nil)
//        let action2 = UIAlertAction(title: "2", style: .default, handler:nil)
//        optionMenu.addAction(action1)
//        optionMenu.addAction(action2)
//        optionMenu.view.subviews.flatMap({$0.constraints}).filter{ (one: NSLayoutConstraint)-> (Bool)  in
//            return (one.constant < 0) && (one.secondItem == nil) &&  (one.firstAttribute == .width)
//        }.first?.isActive = false
//        self.present(optionMenu, animated: true, completion: nil)
        
        // Present之后添加代码如下
        
//        self.navigationController?.pushViewController(TWOViewController(), animated: true)
//        let str = mm.hhh
//        let str = mm.sssss12 { (str) in
//
//        }
//        red.shake()
//        red.mgClass?.width = 200
//
//        print(mgClass.width)
//        let view = MGSquaresAnimationView(animationViewType: .Square(animationLayerTintColor: .white, squareSize: 60))
////        let view = MGSquaresAnimationView(animationViewType: .Circle(ballWidth: 13))
//        self.view.addSubview(view)
//        view.startAnimating()
//
////        self.showMGHUD()
////        self.showActivityIndicator()
//
//        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
////            self.hideActivityIndicator()
////            self.hideMGHUD()
////            view.stopAnimating()
////            view.removeFromSuperview()
//        }
//
//
//        doSomething()
//        self.checkMethod(name: "sda") { (isShowName) in
//            print(isShowName)
//        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.addParticle()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.removeParticle()
    }
    
    func checkMethod(name: String, completeHandler: @escaping (Bool) -> ()) {
        return StockTradeJourneyFactorySigleton.share.checkMethod(name: name, completeHandler: completeHandler)
    }
}

extension ViewController: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        print("123")
    }
    
    func textViewDidChange(_ textView: UITextView) {
        ideaTextView.text = textView.text
//        (textView as! MGTextView).setTextWithLinkAttribute(text: textView.text)
    }
    
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        
        
        return false
    }
}

extension UIViewController: CustomKeyboardInputDelegate {
    func didPressKeyboardInputKey(didTapKey key: CustomKeyboardInputKey) {
        switch key {
        case .keyDelete:
            break
        case .keyClear:
            break
        case .key(let title):
            print(title)
        }
    }
}

public protocol MGRunProtocol {
    var speed: Float { get set }
    func run()
}


public protocol MGSportProtocol: MGRunProtocol {
    
}


//class StockTrackManager: WXTracking {
//    func appDynamicTrackEvent(_ message: String, _ methodName: String, _ withArguments: [String]) {
//
//    }
//
//    var defaultParameters: [String : String] = [:]
//
//    func trackPage(_ eventInfo: EventInfo) {
//
//    }
//
//    func trackEvent(_ eventInfo: EventInfo) {
//
//    }
//}

