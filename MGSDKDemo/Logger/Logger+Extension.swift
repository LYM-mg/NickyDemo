//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import Foundation

extension Logger {
    public enum PrefixType: String {
        case page = "Page"
        case event = "Event"
    }

    /* Logs to the Sample App Console */
    static func log(tagParams: [String: String], prefix: PrefixType = .page) {
        guard let title = getFormattedTrackLogTitle(tagParams: tagParams, prefix: prefix.rawValue)
        else {
            debugPrint("😱😱😱 \(String(describing: tagParams)) or \(String(describing: tagParams["page_url"])) is not comform to the rules!!")
            return
        }

        let text = getFormattedTrackLogContent(tagParams: tagParams)
        Logger.sharedManager.log(title: title, content: text, type: .tracking)
    }

    private static func getFormattedTrackLogContent(tagParams: [String: String]) -> String {
        let sortedContent: [(String, String)] = tagParams.sorted { $0.0 < $1.0 }

        return sortedContent
            .map { (key, value) -> String in
                key + " : " + value
            }
            .joined(separator: "\n")
    }

    private static func getFormattedTrackLogTitle(tagParams: [String: String], prefix: String) -> String? {
        guard let title = tagParams["page_url"] else { return nil }

        let dateFormatter = GregorianDateFormatter()
        dateFormatter.dateFormat = "HH:mm:ss"

        return "Track \(prefix) : \(title) (\(dateFormatter.string(from: Date())))"
    }
}
