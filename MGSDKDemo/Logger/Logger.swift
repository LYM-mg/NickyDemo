//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import Foundation
import TagsKitten
import UIKit

internal struct Log {
    let title: String
    let content: String
    let type: LogType
}

public enum LogType: String {
    case all = "All"
    case tracking = "WXTracking"
}

public class Logger: NSObject {
    // Singleton
    static let sharedManager = Logger()

    // Super Window
    fileprivate weak var appDelegate: AppDelegate?
    fileprivate weak var superWindow: UIWindow?

    // UI Elements
    fileprivate weak var loggerView: UIView!
    fileprivate weak var showButton: UIButton!
    fileprivate weak var closeButton: UIButton!

    // View controller
    fileprivate var navVC: UINavigationController!
    fileprivate var vc: LoggerListViewController!
    let dateFormatter = GregorianDateFormatter()

    func printLog(title: String, text: String, type: LogType) {
        let log = Log(title: title, content: text, type: type)
        vc.logs.insert(log, at: 0)
    }

    override init() {
        dateFormatter.dateFormat = "HH:mm:ss"
//        appDelegate = UIApplication.shared.delegate as? AppDelegate
        superWindow = getCurrentWindow()

        super.init()

        superWindow?.isUserInteractionEnabled = true
        commonViewInit()
        setupNotification()
    }

    fileprivate func setupNotification() {
        NotificationCenter.default.addObserver(forName: NSNotification.Name("Logger"), object: nil, queue: nil) { noti in
            guard let tagParams = noti.userInfo?["tagParams"] as? [String: String],
                let type = noti.userInfo?["type"] as? String else {
                return
            }

            Logger.log(tagParams: tagParams, prefix: PrefixType(rawValue: type) ?? .page)
        }
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    fileprivate func commonViewInit() {
        // Show button
        let showButton = DragButtonView(type: .system)
        showButton.translatesAutoresizingMaskIntoConstraints = false
        showButton.titleLabel?.textAlignment = .center
        showButton.titleLabel?.font = UIFont.systemFont(ofSize: 20)
        showButton.setTitle("...", for: .normal)
//        showButton.addTarget(self, action: #selector(showButtonDidPress(_:)), for: .touchUpInside)
        showButton.isKeepBounds = true
        showButton.forbidenEnterStatusBar = true
        showButton.fatherIsController = true
        showButton.forbidenEnterStatusBar = true
        showButton.clickDragViewBlock = { [weak self] btn in
            guard let self = self else { return }
            self.showButtonDidPress(btn)
        }

        showButton.layer.borderWidth = 1
        showButton.layer.borderColor = UIColor(white: 0.9, alpha: 1).cgColor
        showButton.backgroundColor = UIColor(white: 0.7, alpha: 1)
        showButton.setTitleColor(UIColor.black, for: .normal)

        // Logger Contaienr View
        let loggerView = UIView()
        loggerView.translatesAutoresizingMaskIntoConstraints = false

        loggerView.backgroundColor = UIColor(red: 33.0 / 255.0, green: 33.0 / 255.0, blue: 33.0 / 255.0, alpha: 1.0)
        loggerView.backgroundColor = UIColor.colorHex(hex: "#FFFFFF")
        //        loggerView.applyBlurEffect(applyDarkOverlay: false, blurAlpha: 0.7, blurStyle: .dark)

        // Close Button
        let closeButton = UIButton(type: .system)
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        closeButton.setTitle("Close", for: .normal)
        closeButton.backgroundColor = UIColor.red
        closeButton.addTarget(self, action: #selector(closeButtonDidPress(_:)), for: .touchUpInside)
        closeButton.setTitleColor(UIColor.black, for: .normal)

        // Subview addings
        superWindow?.addSubview(showButton)
        superWindow?.addSubview(loggerView)
        superWindow?.addSubview(closeButton)

        // View Constraints
        superWindow?.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:[showButton(==35)]|", options: [], metrics: nil, views: ["showButton": showButton]))
        superWindow?.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:|[closeButton]|", options: [], metrics: nil, views: ["closeButton": closeButton]))
        superWindow?.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:|[loggerView]|", options: [], metrics: nil, views: ["loggerView": loggerView]))

        superWindow?.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "V:|[loggerView][closeButton(45)]|", options: [], metrics: nil, views: ["loggerView": loggerView, "closeButton": closeButton]))
        superWindow?.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "V:[showButton(==30)]-44-|", options: [], metrics: nil, views: ["showButton": showButton]))

        // Assignments
        self.loggerView = loggerView
        self.showButton = showButton
        self.closeButton = closeButton

        // Initial state
        loggerView.isHidden = true
        closeButton.isHidden = true

        // View controller subview
        let controller = LoggerListViewController()
        let navVC = UINavigationController(rootViewController: controller)
        navVC.navigationBar.barTintColor = UIColor.clear
        navVC.navigationBar.isTranslucent = true
        navVC.navigationBar.setBackgroundImage(UIImage(), for: UIBarMetrics.default)
        navVC.navigationBar.shadowImage = UIImage()
        navVC.view.backgroundColor = UIColor.clear
        navVC.navigationBar.tintColor = UIColor.black
        navVC.navigationBar.barStyle = .blackTranslucent

        loggerView.addSubview(navVC.view)
        navVC.view.frame = loggerView.frame

        self.navVC = navVC
        vc = controller
    }

    func showLogButton(show isShow: Bool = true) {
        showButton.isHidden = !isShow
        loggerView.isHidden = isShow
        closeButton.isHidden = isShow
        if isShow {
            superWindow?.bringSubviewToFront(showButton)
            superWindow?.bringSubviewToFront(loggerView)
            superWindow?.bringSubviewToFront(closeButton)
        }
    }

    @objc func showButtonDidPress(_ sender: UIButton) {
        if #available(iOS 11.0, *) {
            _ = self.superWindow?.topAnchor.constraint(equalTo: self.loggerView.topAnchor, constant: self.superWindow?.safeAreaInsets.top ?? 0)
        } else {
            _ = superWindow?.topAnchor.constraint(equalTo: loggerView.topAnchor, constant: 0)
        }

        navVC.view.setNeedsUpdateConstraints()
        navVC.view.setNeedsLayout()
        navVC.view.layoutIfNeeded()

        vc.view.setNeedsUpdateConstraints()
        vc.view.setNeedsLayout()
        vc.view.layoutIfNeeded()

        showLogButton(show: false)
    }

    @objc func closeButtonDidPress(_ sender: UIButton) {
        showLogButton(show: true)
    }

    public func log(title: String, content: String, type: LogType) {
        vc?.log(title: title, content: content, type: type)
    }
}

internal class LoggerListViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    // State

    func getAdditionalInsetIfThereIsAny() -> UIEdgeInsets {
        if #available(iOS 11.0, *) {
            if let navController = self.navigationController {
                return navController.view.safeAreaInsets
            } else {
                return self.view.safeAreaInsets
            }
        } else {
            return UIEdgeInsets.zero
        }
    }

    var logs = [Log]() {
        didSet {
            filteredLogs = logs.filter { (log) -> Bool in
                if self.currentLogType == .all {
                    return true
                }
                return log.type == self.currentLogType
            }
        }
    }

    fileprivate var currentLogType: LogType = .all {
        didSet {
            title = "\(currentLogType.rawValue) Logs"
            filteredLogs = logs.filter { (log) -> Bool in
                if self.currentLogType == .all {
                    return true
                }
                return log.type == self.currentLogType
            }
        }
    }

    fileprivate var filteredLogs = [Log]() {
        didSet {
            DispatchQueue.main.async { [weak self] in
                guard let self = self else { return }
                self.tableView.reloadData()
            }
        }
    }

    // UI
    fileprivate weak var segmentControl: UISegmentedControl!
    fileprivate weak var tableView: UITableView!
    fileprivate weak var clearButton: UIButton!
    fileprivate weak var searchTextField: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()

        view.clipsToBounds = true
        view.backgroundColor = UIColor.clear

        title = "All Logs"
        if let navgationBar = navigationController?.navigationBar {
            navgationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont.boldSystemFont(ofSize: 17)]
        }

        let segmentControl = UISegmentedControl(items: ["All", "WXTracking"])
        segmentControl.selectedSegmentIndex = 0
        segmentControl.translatesAutoresizingMaskIntoConstraints = false
        segmentControl.tintColor = UIColor.white
        segmentControl.addTarget(self, action: #selector(LoggerListViewController.segmentControlValueChanged(_:)), for: .valueChanged)
        
        let searchTextField = UITextField()
        searchTextField.translatesAutoresizingMaskIntoConstraints = false
        searchTextField.clearButtonMode = .whileEditing
        searchTextField.borderStyle = .roundedRect
        searchTextField.backgroundColor = .white
        searchTextField.delegate = self

        // Tableview
        let tableView = UITableView()
        tableView.backgroundColor = UIColor.clear
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self

        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "logtableviewcell")

        // Clear Button
        let clearButton = UIButton(type: .system)
        clearButton.translatesAutoresizingMaskIntoConstraints = false
        clearButton.setTitle("Clear All logs", for: .normal)
        clearButton.backgroundColor = UIColor.blue
        clearButton.addTarget(self, action: #selector(LoggerListViewController.clearButtonDidPress(_:)), for: .touchUpInside)
        clearButton.titleLabel?.textColor = UIColor.black

        clearButton.titleLabel?.textColor = UIColor.black

        view.addSubview(segmentControl)
        view.addSubview(tableView)
        view.addSubview(clearButton)
        view.addSubview(searchTextField)

        let topSafeAreaInset: CGFloat = getCurrentWindow()?.safeAreaInsets.top == 0 ? 44 : 88
        view.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:|-(8)-[segmentControl]-(8)-|", options: [], metrics: nil, views: ["segmentControl": segmentControl]))
        
        view.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:|-(8)-[searchTextField]-(8)-|", options: [], metrics: nil, views: ["searchTextField": searchTextField]))
        
        view.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:|-[tableView]-|", options: [], metrics: nil, views: ["tableView": tableView]))
        view.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:|[clearButton]|", options: [], metrics: nil, views: ["clearButton": clearButton]))
        view.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "V:|-(\(topSafeAreaInset))-[segmentControl]-(8)-[searchTextField(35)][tableView][clearButton(45)]-|", options: [], metrics: nil, views: ["segmentControl": segmentControl, "searchTextField": searchTextField, "tableView": tableView, "clearButton": clearButton]))
        
        self.segmentControl = segmentControl
        self.tableView = tableView
        self.clearButton = clearButton
        self.searchTextField = searchTextField
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        if #available(iOS 11.0, *) {
            _ = self.view.topAnchor.constraint(equalTo: self.segmentControl.topAnchor, constant: self.view.safeAreaInsets.top)
        } else {
            _ = view.topAnchor.constraint(equalTo: segmentControl.topAnchor, constant: topLayoutGuide.length)
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        segmentControl.isHidden = true
        tableView.isHidden = true
        clearButton.isHidden = true
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        segmentControl.isHidden = false
        tableView.isHidden = false
        clearButton.isHidden = false
    }

    func numberOfSections(in tableView: UITableView) -> Int {
        1
    }

    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row < filteredLogs.count {
            let log = filteredLogs[indexPath.row]

            let vc = LoggerDetailViewController(log: log)

            navigationController?.pushViewController(vc, animated: true)
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        filteredLogs.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "logtableviewcell", for: indexPath)

        cell.selectionStyle = .none
        cell.textLabel?.numberOfLines = 0
        cell.contentView.backgroundColor = UIColor.clear
        cell.backgroundColor = UIColor.clear

        if indexPath.row < filteredLogs.count {
            let log = filteredLogs[indexPath.row]
            cell.textLabel?.text = log.title
            if log.title.contains("Response: ") {
                do {
                    let expression = try NSRegularExpression(pattern: "Status: \\(2[0-9][0-9]\\)")
                    let matches = expression.matches(in: log.title, options: [], range: NSRange(location: 0, length: log.title.count))
                    if matches.count > 0 {
                        cell.textLabel?.textColor = .green
                    } else {
                        cell.textLabel?.textColor = .red
                    }
                } catch {
                    cell.textLabel?.textColor = .green
                }

            } else if log.title.contains("Request: ") {
                cell.textLabel?.textColor = .systemBlue
            } else if log.title.contains("Track ") {
                cell.textLabel?.textColor = .black
            } else {
                cell.textLabel?.textColor = UIColor.black
            }
        }

        return cell
    }

    public func log(title: String, content: String, type: LogType) {
        let log = Log(title: title, content: content, type: type)
        logs.insert(log, at: 0)
    }

    @objc func clearButtonDidPress(_ sender: UIButton) {
        logs.removeAll()
    }

    @objc func segmentControlValueChanged(_ sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 0:
            currentLogType = .all
        case 1:
            currentLogType = .tracking
        default:
            currentLogType = .all
        }
    }
    
    func filterLogsByTextField() {
        let seStr: String = searchTextField.text ?? ""
        filteredLogs = logs.filter { (log) -> Bool in
            if self.currentLogType == .all {
                return containSearch(str: log.title, containStr: seStr)
            }
            return log.type == self.currentLogType && containSearch(str: log.title, containStr: seStr)
        }
    }

    func containSearch(str: String, containStr: String?) -> Bool {
        guard let cStr = containStr, cStr != "" else {
            return true
        }
        return str.lowercased().contains(cStr.lowercased())
    }
}

extension LoggerListViewController: UITextFieldDelegate {
    func textFieldDidChangeSelection(_ textField: UITextField) {
        filterLogsByTextField()
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        view.endEditing(true)
        return true
    }
}

internal class LoggerDetailViewController: UIViewController {
    // State
    let log: Log
    
    private enum Constants {
        static let searchTextFieldKey = "_searchField"
        static let searchBarCancelButtonKey = "cancelButton"
        static let defaultHeaderText = "Default"
    }

    public private(set) lazy var searchBar: UISearchBar = {
        let searchBar = UISearchBar(frame: .zero)
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        searchBar.autocapitalizationType = .none
        searchBar.delegate = self
        return searchBar
    }()

    public var rangeArr = [NSRange]()
    public var rangeIndex: Int = -1

    // UI
    fileprivate weak var textView: UITextView!
    fileprivate let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.lineBreakMode = .byWordWrapping
        label.backgroundColor = .clear
        label.textColor = UIColor.black
        label.numberOfLines = 0
        label.adjustsFontSizeToFitWidth = true
        return label
    }()

    init(log: Log) {
        self.log = log

        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        view.clipsToBounds = true
        view.backgroundColor = UIColor.white

        navigationItem.titleView = titleLabel
        titleLabel.text = log.title

        // Text View
        let textView = UITextView()
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.backgroundColor = UIColor.clear
        textView.textColor = UIColor.black
        textView.isEditable = false

        view.addSubview(textView)
        view.addSubview(searchBar)

        self.textView = textView
        
        let topSafeAreaInset: CGFloat = getCurrentWindow()?.safeAreaInsets.top == 0 ? 44 : 88
        
        view.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:|[searchBar]|", options: [], metrics: nil, views: ["searchBar": searchBar]))

        view.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "H:|[textView]|", options: [], metrics: nil, views: ["textView": textView]))
        view.addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "V:|-\(topSafeAreaInset)-[searchBar(40)]-[textView]|", options: [], metrics: nil, views: ["searchBar": searchBar,"textView": textView]))

        // Text
        textView.text = "\(log.content)"
        updateStyling()
        
        if #available(iOS 11.0, *) {
            _ = self.view.topAnchor.constraint(equalTo: searchBar.topAnchor, constant: self.view.safeAreaInsets.top)
        } else {
            _ = view.topAnchor.constraint(equalTo: searchBar.topAnchor, constant: topLayoutGuide.length)
        }
    }

    private func updateStyling() {
        
        if #available(iOS 13.0, *) {
            searchBar.searchTextField.font = UIFont.systemFont(ofSize: 12)
            searchBar.searchTextField.textColor = UIColor.darkGray
            searchBar.searchTextField.backgroundColor = UIColor.white
        } else if let textField = getSearchBarTextField() {
            textField.font = UIFont.systemFont(ofSize: 12)
            textField.textColor = UIColor.darkGray
            textField.backgroundColor = UIColor.black
        }

        searchBar.searchBarStyle = .default
        searchBar.showsCancelButton = false
        searchBar.barTintColor = UIColor.white
        searchBar.placeholder = "请输入关键字查找"

        let cancelButton = searchBar.value(forKeyPath: Constants.searchBarCancelButtonKey) as? UIButton
        cancelButton?.tintColor = UIColor.black
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        textView.isHidden = true
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        textView.isHidden = false
    }
}

extension LoggerDetailViewController: UISearchBarDelegate {
    fileprivate func getSearchBarTextField() -> UITextField? {
        searchBar.value(forKey: Constants.searchTextFieldKey) as? UITextField
    }
    
    // return NO to not become first responder
    public func searchBarShouldBeginEditing(_ searchBar: UISearchBar) -> Bool {
        true
    }

    // called when text changes (including clear)
    public func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        searchBarFilter(keyWords: searchText)
    }

    // called when cancel button pressed
    public func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = ""
        searchBarFilter(keyWords: "")
        view.endEditing(true)
    }

    public func searchBarFilter(keyWords: String?) {
        let attributeString = NSMutableAttributedString(string: textView.text ?? "")
        attributeString.addAttribute(.foregroundColor, value: UIColor.black, range: NSRange(location: 0, length: attributeString.string.count))
        // 匹配搜索关键字，并且改变颜色
        if let keyWords = keyWords, keyWords.count > 0, let title = titleLabel.text, title.count > 0 {
            let rangeArr = attributeString.rangeArr(of: keyWords)
            self.rangeArr = rangeArr
            for range in rangeArr {
                attributeString.addAttribute(.foregroundColor, value: UIColor.red, range: range)
            }
            if rangeArr.count > 0 {
                rangeIndex = 0
                textView.scrollRangeToVisible(rangeArr[0])
            } else {
                rangeIndex = -1
            }
        }
        textView.attributedText = attributeString
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        if rangeArr.count > 0 {
            rangeIndex += 1
            if rangeIndex < rangeArr.count {
                textView.scrollRangeToVisible(rangeArr[rangeIndex])
            } else {
                textView.scrollRangeToVisible(rangeArr[0])
                rangeIndex = -1
            }
        } else {
            rangeIndex = -1
        }
    }
}

extension NSMutableAttributedString {
    // MARK: - 设置字符串颜色

    func setForgroundColor(_ forgroundColor: UIColor) {
        setForgroundColor(forgroundColor, string: string)
    }

    func setForgroundColor(_ forgroundColor: UIColor, string: String) {
        addAttribute(.foregroundColor, value: forgroundColor, range: range(of: string))
    }

    // MARK: - 设置字符串背景颜色

    func setbackgroundColor(_ backgroundColor: UIColor) {
        setbackgroundColor(backgroundColor, string: string)
    }

    func setbackgroundColor(_ backgroundColor: UIColor, string: String) {
        addAttribute(.backgroundColor, value: backgroundColor, range: range(of: string))
    }

    // MARK: - 设置字符串大小

    func setFontSize(_ size: CGFloat) {
        setFontSize(size, string: string)
    }

    func setFontSize(_ size: CGFloat, string: String?) {
        let fontName = "PingFangSC-Light"
        let font = UIFont(name: fontName, size: size) ?? UIFont.boldSystemFont(ofSize: size)
        addAttribute(.font, value: font, range: range(of: string ?? ""))
    }

    func setBoldFontSize(_ size: CGFloat) {
        setBoldFontSize(size, string: string)
    }

    func setBoldFontSize(_ size: CGFloat, string: String?) {
        let fontName = "PingFangSC-Medium"
        let font = UIFont(name: fontName, size: size) ?? UIFont.boldSystemFont(ofSize: size)
        addAttribute(.font, value: font, range: range(of: string ?? ""))
    }

    // MARK: - 设置字符串间距

    func setKernOfSize(_ kernOfSize: CGFloat) {
        setKernOfSize(kernOfSize, string: string)
    }

    func setKernOfSize(_ kernOfSize: CGFloat, string: String?) {
        addAttribute(.kern, value: NSNumber(value: Float(kernOfSize)), range: range(of: string ?? ""))
    }

    // MARK: - 设置字符串描边宽度

    func setStrokeWidth(_ strokeWidth: CGFloat) {
        setStrokeWidth(strokeWidth, string: string)
    }

    func setStrokeWidth(_ strokeWidth: CGFloat, string: String?) {
        addAttribute(.strokeWidth, value: NSNumber(value: Float(strokeWidth)), range: range(of: string ?? ""))
    }

    func setStroke(_ strokeColor: UIColor) {
        setStroke(strokeColor, string: string)
    }

    func setStroke(_ strokeColor: UIColor, string: String?) {
        addAttribute(.strokeColor, value: strokeColor, range: range(of: string ?? ""))
    }

    // MARK: -  设置行间距

    func setLineSpacing(_ lineSpacing: CGFloat) {
        setLineSpacing(lineSpacing, string: string)
    }

    func setLineSpacing(_ lineSpacing: CGFloat, string: String?) {
        // 设置行间距margin
        let pStyle = NSMutableParagraphStyle()
        pStyle.lineSpacing = lineSpacing
        addAttribute(.paragraphStyle, value: pStyle, range: range(of: string ?? ""))
    }

    // MARK: - 设置字符串倾斜度

    func setObliqueness(_ obliqueness: CGFloat) {
        setObliqueness(obliqueness, string: string)
    }

    func setObliqueness(_ obliqueness: CGFloat, string: String?) {
        addAttribute(.obliqueness, value: NSNumber(value: Float(obliqueness)), range: range(of: string ?? ""))
    }

    // MARK: - 设置字符串跳转超链接

    func setLinkUrl(_ url: String) {
        setLinkUrl(url, sring: string)
    }

    func setLinkUrl(_ url: String, sring string: String) {
        addAttribute(.link, value: URL(string: url), range: range(of: string))
    }

    // MARK: - 设置字符串删除线

    func setStrikethrough() {
        setStrikethrough(string, color: UIColor.black, style: NSUnderlineStyle.single)
    }

    func setStrikethrough(_ string: String) {
        setStrikethrough(string, color: UIColor.black, style: NSUnderlineStyle.single)
    }

    func setStrikethrough(_ string: String, color: UIColor) {
        setStrikethrough(string, color: color, style: .single)
    }

    func setStrikethrough(_ string: String, color: UIColor, style: NSUnderlineStyle, offset: CGPoint = CGPoint.zero) {
        addAttribute(.strikethroughStyle, value: style.rawValue, range: range(of: string))
        addAttribute(.strikethroughColor, value: color, range: range(of: string))
        addAttribute(.baselineOffset, value: style.rawValue, range: range(of: string))
    }

    // MARK: - 设置字符串下划线

    func setUnderline(_ string: String) {
        setUnderline(string, color: UIColor.black, style: NSUnderlineStyle.single)
    }

    func setUnderline(_ string: String, color: UIColor) {
        setUnderline(string, color: color, style: NSUnderlineStyle.single)
    }

    func setUnderline(_ string: String?, color: UIColor, style: NSUnderlineStyle) {
        addAttribute(NSAttributedString.Key.underlineStyle, value: style.rawValue, range: range(of: string ?? ""))
        addAttribute(NSAttributedString.Key.underlineColor, value: color, range: range(of: string ?? ""))
    }

    // MARK: - 设置字符串段落样式

    func setParagraphStyle(_ paragraph: NSMutableParagraphStyle) {
        setParagraphStyle(paragraph, string: string)
    }

    func setParagraphStyle(_ paragraph: NSMutableParagraphStyle, string: String) {
        addAttribute(.paragraphStyle, value: paragraph, range: range(of: string))
    }

    // MARK: - 设置字符串阴影样式

    func setShadow(_ shadow: NSShadow) {
        setShadow(shadow, string: string)
    }

    func setShadow(_ shadow: NSShadow, string: String) {
        addAttribute(.shadow, value: shadow, range: range(of: string))
    }

    // MARK: - 字符串范围

    func range(of str: String) -> NSRange {
        if str == "" {
            return NSRange(location: 0, length: 0)
        }
        var string = self.string
        var tempRange = NSRange(location: 0, length: 0)

        // 多次出现 只返回最后一次出现的range
        while true {
            let range: NSRange = (string as NSString).range(of: str)
            if range.location == NSNotFound {
                if countOccurencesOf(str) != 0 {
                    // 获取最后一次出现位置
                    tempRange = NSRange(location: tempRange.location + str.count * (countOccurencesOf(str) - 1), length: tempRange.length)
                    return tempRange
                }
                return tempRange
            } else {
                string = (string as NSString).replacingCharacters(in: range, with: "")
                tempRange = range
            }
        }
    }

    // MARK: - 字符串范围 多次出现 返回数组[NSRange]

    func rangeArr(of str: String) -> [NSRange] {
        if str == "" {
            return [NSRange(location: 0, length: 0)]
        }
        var rangeArr = [NSRange]()
        var string = self.string
        var tempRange = NSRange(location: 0, length: 0)

        var count = countOccurencesOf(str)
        while count > 0 {
            let range: NSRange = (string as NSString).range(of: str)
            if range.location == NSNotFound {
                tempRange = NSRange(location: tempRange.location + str.count * (count - 1), length: tempRange.length)
            } else {
                tempRange = range
                var replacrStr = ""
                for _ in str {
                    replacrStr += " "
                }
                string = (string as NSString).replacingCharacters(in: range, with: replacrStr)
            }
            rangeArr.append(tempRange)
            count -= 1
        }
        return rangeArr
    }

    // 出现的次数
    func countOccurencesOf(_ searchString: String?) -> Int {
        if (searchString?.count ?? 0) == 0 || string.count == 0 {
            return 0
        }
        let strCount: Int = string.count - string.replacingOccurrences(of: searchString ?? "", with: "").count
        return strCount / (searchString?.count ?? 0)
    }

    // 出现的次数2
    func mgCountOccurencesOf(_ searchString: String?, superStr: String?) -> Int {
        if (searchString?.count ?? 0) == 0 || (superStr != nil) && superStr?.count == 0 {
            return 0
        }
        let strCount: Int = string.count - (superStr!.replacingOccurrences(of: searchString ?? "", with: "")).count
        return strCount / (searchString?.count ?? 0)
    }
}

// MARK: - GregorianDateFormatter

class GregorianDateFormatter: DateFormatter {
    override init() {
        super.init()
        calendar = Calendar.gregorian
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension Calendar {
    static let gregorian = Calendar(identifier: Calendar.Identifier.gregorian)
}
