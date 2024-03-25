//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import XCTest

// Solution found in https://stackoverflow.com/questions/32821880/ui-test-deleting-text-in-text-field
public extension XCUIElement {
    /**
     Removes any current text in the field before typing in the new value
     - Parameter text: the text to enter into the field
     */
    func clearAndEnterText(text: String) {
        clearAndEnterTextNotDismissKeyboard(text: text)
        dismissKeyboard()
    }

    func clearAndEnterTextNotDismissKeyboard(text: String) {
        guard let stringValue = value as? String else {
            XCTFail("Tried to clear and enter text into a non string value")
            return
        }

        tap()

        let deleteString = String(repeating: XCUIKeyboardKey.delete.rawValue, count: stringValue.count)
        typeText(deleteString)
        typeText(text)
    }

    /**
     Typing `return` is equivalent of pressing "done" button on keyboard
     but it's more reliable during UI tests
     */
    func dismissKeyboard() {
        typeText(XCUIKeyboardKey.return.rawValue)
    }
}
