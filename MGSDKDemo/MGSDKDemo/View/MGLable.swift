//
//  MGLable.swift
//  MGSDKDemo
//
//  Created by Nicky Y M LIU_SP on 2021/3/9.
//  Copyright © 2021 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class MGLable: UILabel {
    public var linkTextColor: UIColor = UIColor.red
    
    override init(frame: CGRect) {
        super.init(frame: frame)
    
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    @discardableResult
    func setTextWithLinkAttribute(text: String) -> NSMutableAttributedString? {
        
        // 正则匹配网址
        let regulaStr = "((http[s]{0,1}|ftp)://[a-zA-Z0-9\\.\\-]+\\.([a-zA-Z]{2,4})(:\\d+)?(/[a-zA-Z0-9\\.\\-~!@#$%^&*+?:_/=<>]*)?)|(www.[a-zA-Z0-9\\.\\-]+\\.([a-zA-Z]{2,4})(:\\d+)?(/[a-zA-Z0-9\\.\\-~!@#$%^&*+?:_/=<>]*)?)"
        
        let regularExpression = try? NSRegularExpression(pattern: regulaStr, options: NSRegularExpression.Options.caseInsensitive)
        
        guard let arrayOfAllMatches: [NSTextCheckingResult] = regularExpression?.matches(in: text, options: NSRegularExpression.MatchingOptions.init(rawValue: 0), range: NSMakeRange(0, text.count)) else { return nil }
        var resultArr = [String]()
        var rangeArr = [NSValue]()
        
        for match in arrayOfAllMatches  {
            let nsRange = match.range
            let range = text.range(from:nsRange)
            if (range != nil) {
                let substringForMatch = text.substring(with: range!)
                resultArr.append(substringForMatch)
            }
        }
        
        let subStr = text
        for str in resultArr {
            if let value = self.rangesOfString(searchString: str, inString: subStr) {
                rangeArr.append(value)
            }
        }
        
        let attributedText = NSMutableAttributedString(string: subStr)
        for value in rangeArr {
            
            guard let index = rangeArr.firstIndex(of: value) else {
                continue
            }
            let range = value.rangeValue
            
            attributedText.addAttributes([NSAttributedString.Key.link: URL(string: resultArr[index])], range: range)
            DispatchQueue.main.async {
                attributedText.addAttributes([NSAttributedString.Key.foregroundColor: self.linkTextColor], range: range)
                self.setNeedsDisplay()
            }
        }
        self.attributedText = attributedText
        return attributedText
    }
    
    // 获取查找字符串在母串中的NSRange
    
    func rangesOfString(searchString: String, inString: String) -> NSValue? {
        let searchRange = NSMakeRange(0, inString.count)
        //        var range?
        let range = (inString as NSString).range(of: searchString, options: NSString.CompareOptions.init(rawValue: 0), range: searchRange)
        if range.location != NSNotFound {
            return NSValue(range: range)
        }
        return nil
    }
}

// MARK: - 通过扩展来简化一下,截取字符串
public extension String {
    /// range转换为NSRange
    func nsRange(from range: Range<String.Index>) -> NSRange {
        return NSRange(range, in: self)
    }

    /// NSRange转化为range
    func range(from nsRange: NSRange) -> Range<String.Index>? {
        guard
            let from16 = utf16.index(utf16.startIndex, offsetBy: nsRange.location, limitedBy: utf16.endIndex),
            let to16 = utf16.index(from16, offsetBy: nsRange.length, limitedBy: utf16.endIndex),
            let from = String.Index(from16, within: self),
            let to = String.Index(to16, within: self)
            else { return nil }
        return from ..< to
    }
    
    /// 使用下标截取字符串 例: "示例字符串"[0..<2] 结果是 "示例"
//    subscript (r: Range<Int>) -> String {
//        get {
//            if (r.lowerBound > count) || (r.upperBound > count) { return "" }
//            let startIndex = self.index(self.startIndex, offsetBy: r.lowerBound)
//            let endIndex = self.index(self.startIndex, offsetBy: r.upperBound)
//            print("\(startIndex)--\(endIndex)")
//            return String(self[startIndex..<endIndex])
//        }set {
//            if (r.lowerBound > count) || (r.upperBound > count) { return }
//            let startIndex = self.index(self.startIndex, offsetBy: r.lowerBound)
//            let endIndex = self.index(self.startIndex, offsetBy: r.upperBound)
//            print("\(startIndex)--\(endIndex)")
//            self.replaceSubrange(startIndex..<endIndex, with: newValue)
//        }
//    }
}
