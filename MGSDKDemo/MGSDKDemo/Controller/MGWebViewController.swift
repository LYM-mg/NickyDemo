//
//  MGWebViewController.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2021/2/10.
//  Copyright © 2021 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit
import WebKit

// FIXME: comparison operators with optionals were removed from the Swift Standard Libary.
// Consider refactoring the code to use the non-optional operators.
fileprivate func < <T : Comparable>(lhs: T?, rhs: T?) -> Bool {
  switch (lhs, rhs) {
  case let (l?, r?):
    return l < r
  case (nil, _?):
    return true
  default:
    return false
  }
}

// FIXME: comparison operators with optionals were removed from the Swift Standard Libary.
// Consider refactoring the code to use the non-optional operators.
fileprivate func > <T : Comparable>(lhs: T?, rhs: T?) -> Bool {
  switch (lhs, rhs) {
  case let (l?, r?):
    return l > r
  default:
    return rhs < lhs
  }
}

class MGWebViewController: BaseViewController, WKNavigationDelegate {

    public var webview: WKWebView!
    @IBOutlet weak var webviewContainer: UIView?
    internal var navTitle: String
    internal var urlStr: String
    var isFromSetting:Bool = false
    var canShowDismissBtn:Bool = true
    var needShowLoading = false
    
    var requireBasicOuth = false
    var authCredential:(name:String,pass:String)? = nil
    
    var canRedirectWithinView: Bool = false
    
    init(title:String, urlStr: String, canShowDismissBtn:Bool = true) {
        self.navTitle = title
        self.canShowDismissBtn = canShowDismissBtn
        self.requireBasicOuth = true
        self.urlStr = urlStr
        super.init(nibName: nil, bundle: nil)
    }
    
    required public init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupWebView() -> WKWebView {
        let jscript = "var meta = document.createElement('meta'); meta.setAttribute('name', 'viewport'); meta.setAttribute('content', 'width=width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no'); document.getElementsByTagName('head')[0].appendChild(meta);"
        let userScript = WKUserScript(source: jscript, injectionTime: .atDocumentEnd, forMainFrameOnly: true)

        let config = WKWebViewConfiguration()
        let userCtr = WKUserContentController()
        userCtr.addUserScript(userScript)
        config.userContentController = userCtr
        config.dataDetectorTypes = .phoneNumber
        let webView = WKWebView(frame: .zero, configuration: config)
        self.view.addSubview(webView)
        webView.translatesAutoresizingMaskIntoConstraints = false
        
        let bottomSpace: CGFloat = isFromSetting ? 88 : 0
        if #available(iOS 11.0, *) {
            webView.topAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.topAnchor).isActive = true
            webView.rightAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.rightAnchor).isActive = true
            webView.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor, constant: bottomSpace).isActive = true
            webView.leftAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leftAnchor).isActive = true
        } else {
            webView.topAnchor.constraint(equalTo: self.topLayoutGuide.bottomAnchor).isActive = true
            webView.rightAnchor.constraint(equalTo: self.view.rightAnchor).isActive = true
            webView.bottomAnchor.constraint(equalTo: self.view.bottomAnchor, constant: bottomSpace).isActive = true
            webView.leftAnchor.constraint(equalTo: self.view.leftAnchor).isActive = true
        }
//        webView.isOpaque = false
//        webView.navigationDelegate = self
        webView.backgroundColor = .gray
        return webView
    }
    
    override open func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
    }
    
    override open func viewDidLoad() {
        super.viewDidLoad()

        self.webview = setupWebView()
        var titlePadding: CGFloat = self.navigationController?.viewControllers.count > 1 ? 130 : 30
        if let firstViewController = self.navigationController?.viewControllers.first, firstViewController === self && self.canShowDismissBtn
        {
            let closeButton = UIBarButtonItem(title: "back", style: .done, target: self, action: #selector(MGWebViewController.closeButtonDidPressed(_:)))
            self.navigationItem.leftBarButtonItem = closeButton
            
            titlePadding = 130
        }
        
        if let webviewContainer = self.webviewContainer {
            webviewContainer.backgroundColor = .lightGray
        }

        self.webview.scrollView.scrollsToTop = true
        
        // Marquee title label
        let titleView = UIView()
        titleView.frame.size = self.navigationController?.navigationBar.bounds.size ?? CGSize.zero
        titleView.frame.size.width = titleView.frame.size.width - titlePadding
        
        let titleLabel = UILabel()
//        titleLabel.trailingBuffer = 30
//        titleLabel.animationDelay = 3
//        titleLabel.fadeLength = 10
//
//        titleLabel.renderTextColorWithColorIdentifier(ColorIdentifier.white)
//        titleLabel.renderFontWithFontIdentifier(FontIdentifier.header)
        let attributedTitle = NSMutableAttributedString()
        attributedTitle.append(
            NSAttributedString(string: self.navTitle,
                attributes: [
                    NSAttributedString.Key.font: UIFont.systemFont(ofSize: 15),
                    NSAttributedString.Key.foregroundColor: UIColor.white
                ]
            )
        )
        titleLabel.attributedText = attributedTitle
        titleLabel.textAlignment = .center
        titleLabel.frame.size = titleView.bounds.size
        titleView.addSubview(titleLabel)
        
        self.navigationItem.titleView = titleView
        self.navigationItem.accessibilityLabel = titleLabel.text
        if let url = URL(string: urlStr) {
            
            var mutableRequest = URLRequest(url: url)
            self.webview.load(mutableRequest)
        }
    }

    @objc func closeButtonDidPressed(_ sender:Any) {
        self.dismiss(animated: true, completion: nil)
    }
}

extension MGWebViewController {
    //Preload resource use
    internal func getContentRequest(_ name: String) -> URLRequest? {
        
        if name.hasPrefix("https://") || name.hasPrefix("http://") {
            self.needShowLoading = true
            return URLRequest(url: URL(string: name)!)
        } else {
            self.needShowLoading = false
        }
        return self.pathRequest(name, ofType: "html")
    }
    
    fileprivate func pathRequest(_ name: String, ofType: String) -> URLRequest? {
        if let url = Bundle.main.url(forResource: name, withExtension: ofType) {
            return URLRequest(url: url)
        }
        return nil
    }
}

extension MGWebViewController {
    //Inject resource use
    static func resetHeadTag(_ webView: WKWebView) {
        webView.evaluateJavaScript("document.head.innerHTML=''", completionHandler: nil)
    }
    
    static func injectJSWithFileName(_ name: String, toWebView webView: WKWebView) {
        if let jsPath = Bundle.main.path(forResource: name, ofType: "js") {
            if let javascriptString = try? String(contentsOfFile: jsPath, encoding: String.Encoding.utf8) {
                webView.evaluateJavaScript(javascriptString, completionHandler: nil)
            }
        }
    }
    
    static func injectCSSWithFileName(_ name: String, toWebView webView: WKWebView) {
        if let cssPath = Bundle.main.path(forResource: name, ofType: "css") {
            if let cssString = try? String(contentsOfFile: cssPath) {
                var formatedCssString = cssString.trimmingCharacters(in: .whitespacesAndNewlines)
                formatedCssString = formatedCssString
                    .replacingOccurrences(of: "\"", with: "\\\"")
                    .replacingOccurrences(of: "\n", with: " ")
                    .replacingOccurrences(of: "\\\\[a-z]", with: " ", options: .regularExpression)
                    .replacingOccurrences(of: "\\[a-z]", with: " ", options: .regularExpression)
                    .replacingOccurrences(of: "<pre>", with: "")
                    .replacingOccurrences(of: "<\\pre>", with: "")

                let javascriptString = "var style = document.createElement('style'); style.innerHTML = '\(formatedCssString)'; document.head.appendChild(style);"
                webView.evaluateJavaScript(javascriptString) {(result, error) in
                    if let error = error {
                        print(error, javascriptString)
                    }
                }
            }
        }
    }
}

extension MGWebViewController {
    public func webView(_ webView: WKWebView,
                        decidePolicyFor navigationAction: WKNavigationAction,
                        decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        let request = navigationAction.request
        if let url = request.url {
            let requestURL = url.absoluteString
            
//            if !self.canRedirectWithinView && (requestURL.contains("https://") || requestURL.contains("http://") || requestURL.contains("tel:")) {
//                UIApplication.shared.openURL(url)
//                return decisionHandler(.cancel)
//            }
        }
        return decisionHandler(.allow)
    }
    
    public func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        if self.needShowLoading {
            self.showActivityIndicator()
        }
    }
    
    public func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if self.needShowLoading {
            self.hideActivityIndicator()
        }
    }
    
    public func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        if self.needShowLoading {
            self.hideActivityIndicator()
        }
    }
    
    public func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        if self.needShowLoading {
            self.hideActivityIndicator()
        }
    }
}
