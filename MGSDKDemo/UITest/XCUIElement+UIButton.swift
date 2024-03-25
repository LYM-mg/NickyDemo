//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

import XCTest

// Solution found in https://stackoverflow.com/questions/22873524/unable-to-set-accessibilityidentifier-of-uisegmentedcontrols-segments/42146533
public extension XCUIElement {
    /// Taps on a specific element's subview buttons (e.g. a UISegmentControl)
    ///
    /// - Parameter index: The index of the button to tap (in absolute left to right coordination)
    func tap(at index: UInt) {
        guard buttons.count > 0 else { return }
        var segments = (0 ..< buttons.count).map { buttons.element(boundBy: $0) }
        segments.sort { $0.frame.origin.x < $1.frame.origin.x }
        segments[Int(index)].tap()
    }
}
