//
//  MGTextView.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2021/3/9.
//  Copyright © 2021 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

struct MGDataDetectorTypes : OptionSet {
    var rawValue: UInt
    
    public init(rawValue: UInt) {
        self.rawValue = rawValue
    }
    
    public static var phoneNumber: MGDataDetectorTypes  {  [.phoneNumber] } // Phone number detection

    public static var link: MGDataDetectorTypes {  [.link] } // URL detection

    @available(iOS 4.0, *)
    public static var address: MGDataDetectorTypes { [.address] }   // Street address detection
    
    public static var all: MGDataDetectorTypes { return [.phoneNumber, .link, .address] } // Enable all types, including types that may be added later
}

class MGTextView: UITextView {
    open var mgDataDetectorTypes: UIDataDetectorTypes = .all
    public var placeHolderTextColor = UIColor.lightGray {
        didSet {
            placeHolderLabel.textColor = placeHolderTextColor
        }
    }
    public var placeHolderText = "请输入你的文字" {
        didSet {
            placeHolderLabel.text = placeHolderText
        }
    }
    private let placeHolderLabel = UILabel()
    
    
    public var linkTextColor: UIColor = UIColor.blue
    public var addressTextColor: UIColor = UIColor.blue
    public var phoneNumberTextColor: UIColor = UIColor.blue
    
    override init(frame: CGRect, textContainer: NSTextContainer?) {
        super.init(frame: frame, textContainer: textContainer)
        self.linkTextAttributes = [:]
        placeHolderLabel.text = "写下你的问题或建议，我们将及时跟进解决（建议上传截图帮助我们解决问题，感谢！）"
        placeHolderLabel.numberOfLines = 0
        placeHolderLabel.font = UIFont.systemFont(ofSize: 15)
        placeHolderLabel.textColor = UIColor.lightGray
        placeHolderLabel.sizeToFit()
        self.addSubview(placeHolderLabel)
        self.setValue(placeHolderLabel, forKeyPath: "_placeholderLabel")
        self.font = placeHolderLabel.font
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override var text: String! {
        didSet (newVale){
            self.setTextWithLinkAttribute(text: text)
        }
    }
    
    @discardableResult
    private func setTextWithLinkAttribute(text: String) -> NSMutableAttributedString? {
        
        let subStr = text
        var attributedText = NSMutableAttributedString(string: subStr)
        var regulaStr = ""
        if self.mgDataDetectorTypes.contains(.link) {
            regulaStr = "((http[s]{0,1}|ftp)://[a-zA-Z0-9\\.\\-]+\\.([a-zA-Z]{2,4})(:\\d+)?(/[a-zA-Z0-9\\.\\-~!@#$%^&*+?:_/=<>]*)?)|(www.[a-zA-Z0-9\\.\\-]+\\.([a-zA-Z]{2,4})(:\\d+)?(/[a-zA-Z0-9\\.\\-~!@#$%^&*+?:_/=<>]*)?)"
            self.setRegulaStrJudgeLink(text: text, regulaStr: regulaStr, attributedText: &attributedText)
        }
        
        if self.mgDataDetectorTypes.contains(.phoneNumber)  {
            // 区号+座机号码+分机号码
            regulaStr = "(0[0-9]{2,3}/-)?([2-9][0-9]{6,7})+(/-[0-9]{1,4})?$"
            self.setRegulaStrJudgePhone(text: text, regulaStr: regulaStr, attributedText: &attributedText)
            // 所有手机号码：
            regulaStr = "\\d{3,4}[-]?\\d{7,8}"
            self.setRegulaStrJudgePhone(text: text, regulaStr: regulaStr, attributedText: &attributedText)
        }
        
        if self.mgDataDetectorTypes.contains(.address)  {
            regulaStr = "[^省]{2}+省+[^市]+市+[^区]+区+[^镇]+镇"
                // "([\\u4e00-\\u9fa5]{2}?(?:省|自治区|市)){0,1}([\\u4e00-\\u9fa5]{2,7}?(?:区|县|州)){0,1}([\\u4e00-\\u9fa5]{2,7}?(?:镇)){0,1}([\\u4e00-\\u9fa5]{2,7}?(?:村|街|街道)){0,1}([\\d]{1,3}?(号)){0,1}"
                // "(?[^省]+自治区|.*?省|.*?行政区|.*?市)(?[^市]+自治州|.*?地区|.*?行政单位|.+盟|市辖区|.*?市|.*?县)(?[^县]+县|.+区|.+市|.+旗|.+海域|.+岛)?"
            self.setRegulaStrJudgeAddress(text: text, regulaStr: regulaStr, attributedText: &attributedText)
        }
        
        self.attributedText = attributedText
        return attributedText
    }
    
    private func setRegulaStrJudgeLink(text: String, regulaStr: String, attributedText: inout NSMutableAttributedString) {
        // 正则匹配网址
        let regularExpression = try? NSRegularExpression(pattern: regulaStr, options: NSRegularExpression.Options.caseInsensitive)
        
        guard let arrayOfAllMatches: [NSTextCheckingResult] = regularExpression?.matches(in: text, options: NSRegularExpression.MatchingOptions.init(rawValue: 0), range: NSMakeRange(0, text.count)),!arrayOfAllMatches.isEmpty else { return }
        var resultArr = [String]()
        var rangeArr = [NSValue]()
        
        for match in arrayOfAllMatches  {
            
            if let range = text.range(from: match.range) {
                let substringForMatch = text[range]
                resultArr.append("\(substringForMatch)")
            }
        }
        
        let subStr = text
        for str in resultArr {
            if let value = self.rangesOfString(searchString: str, inString: subStr) {
                rangeArr.append(value)
            }
        }
        
        for value in rangeArr {

            guard let index = rangeArr.firstIndex(of: value) else {
                continue
            }
            let range = value.rangeValue
            attributedText.addAttributes([NSAttributedString.Key.link: URL(string: resultArr[index])], range: range)
//            self.linkTextAttributes = [NSAttributedString.Key.foregroundColor: self.linkTextColor]
            attributedText.addAttributes([NSAttributedString.Key.foregroundColor: linkTextColor], range: range)
       }
     }
    
    private func setRegulaStrJudgePhone(text: String, regulaStr: String, attributedText: inout NSMutableAttributedString) {
        // 正则匹配网址
        let regularExpression = try? NSRegularExpression(pattern: regulaStr, options: NSRegularExpression.Options.caseInsensitive)
        
        guard let arrayOfAllMatches: [NSTextCheckingResult] = regularExpression?.matches(in: text, options: NSRegularExpression.MatchingOptions.init(rawValue: 0), range: NSMakeRange(0, text.count)),!arrayOfAllMatches.isEmpty else { return }
        var resultArr = [String]()
        var rangeArr = [NSValue]()
        
        for match in arrayOfAllMatches  {
            
            if let range = text.range(from: match.range) {
                let substringForMatch = text[range]
                resultArr.append("\(substringForMatch)")
            }
        }
        
        let subStr = text
        for str in resultArr {
            if let value = self.rangesOfString(searchString: str, inString: subStr) {
                rangeArr.append(value)
            }
        }
        
        for value in rangeArr {

            guard let index = rangeArr.firstIndex(of: value) else {
                continue
            }
            let range = value.rangeValue
            attributedText.addAttributes([NSAttributedString.Key.link: URL(string: resultArr[index])], range: range)
            attributedText.addAttributes([NSAttributedString.Key.foregroundColor: phoneNumberTextColor], range: range)
       }
     }
    
    
    private func setRegulaStrJudgeAddress(text: String, regulaStr: String, attributedText: inout NSMutableAttributedString) {
        // 正则匹配网址
        let regularExpression = try? NSRegularExpression(pattern: regulaStr, options: NSRegularExpression.Options.caseInsensitive)
        
        guard let arrayOfAllMatches: [NSTextCheckingResult] = regularExpression?.matches(in: text, options: NSRegularExpression.MatchingOptions.init(rawValue: 0), range: NSMakeRange(0, text.count)),!arrayOfAllMatches.isEmpty else { return }
        var resultArr = [String]()
        var rangeArr = [NSValue]()
        
        for match in arrayOfAllMatches  {
            
            if let range = text.range(from: match.range) {
                let substringForMatch = text[range]
                resultArr.append("\(substringForMatch)")
            }
        }
        
        let subStr = text
        for str in resultArr {
            if let value = self.rangesOfString(searchString: str, inString: subStr) {
                rangeArr.append(value)
            }
        }
        
        for value in rangeArr {

            guard let index = rangeArr.firstIndex(of: value) else {
                continue
            }
            let range = value.rangeValue
            attributedText.addAttributes([NSAttributedString.Key.link: URL(string: resultArr[index])], range: range)
            attributedText.addAttributes([NSAttributedString.Key.foregroundColor: addressTextColor], range: range)
       }
     }
    
    // 获取查找字符串在母串中的NSRange
    
    private func rangesOfString(searchString: String, inString: String) -> NSValue? {
        let searchRange = NSMakeRange(0, inString.count)
//        var range?
        let range = (inString as NSString).range(of: searchString, options: NSString.CompareOptions.init(rawValue: 0), range: searchRange)
        if range.location != NSNotFound {
            return NSValue(range: range)
        }
        return nil
    }

}

extension MGTextView: CustomKeyboardInputDelegate {
    func didPressKeyboardInputKey(didTapKey key: CustomKeyboardInputKey) {
        switch key {
        case .keyDelete:
            if let text = text, !text.isEmpty {
                let range = NSRange(location: text.count - 1, length: 1)
                guard delegate?.textView?(self, shouldChangeTextIn: range, replacementText: "") ?? true else {
                    return
                }
                self.text?.removeLast()
            }
        case .keyClear:
            text = nil
        case .key(let title):
            print(title)
            let range = NSRange(location: self.text?.count ?? 0, length: 0)
            guard delegate?.textView?(self, shouldChangeTextIn: range, replacementText: title) ?? true else {
                return
            }
            insertText(title)
        }
    }
}
