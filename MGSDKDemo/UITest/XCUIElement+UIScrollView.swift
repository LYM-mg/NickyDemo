//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import XCTest

public extension XCUIElement {
    /*
     Scroll until element is found or time runs out
     */
    func scroll(to element: XCUIElement, timeout: TimeInterval = 5.0) {
        let startDate = Date()
        while !element.isVisible {
            swipeUp()

            let timedOut = (Date().timeIntervalSince(startDate) - timeout) > 0
            if timedOut { break }
        }
    }

    /*
     Tells if the element is visible in the app's window
     */
    private var isVisible: Bool {
        guard
            exists, !frame.isEmpty
        else { return false }
        let windowFrame = XCUIApplication().windows.firstMatch.frame
        let elementFrame = frame
        // The element is visible if window frame contains element's frame
        let result = windowFrame.contains(elementFrame)
        return result
    }
}
