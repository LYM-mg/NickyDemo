//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import Foundation
import XCTest

struct WaitUntil {
    static func expectation(_ expectation: XCTestExpectation, timeout: Double) {
        let result: XCTWaiter.Result =
            XCTWaiter().wait(
                for: [expectation],
                timeout: timeout
            )
        if result != .completed {
            XCTFail("Condition was not satisfied during \(timeout) seconds")
        }
    }

    static func predicate(
        element: XCUIElement,
        until predicate: @escaping (XCUIElement) -> Bool,
        timeout: Double
    ) {
        let predicate = NSPredicate(block: { object, _ in
            predicate(object as! XCUIElement)
        })
        expectation(
            XCTNSPredicateExpectation(predicate: predicate, object: element),
            timeout: timeout
        )
    }
}

extension XCUIElement {
    func waitForNonExistence(timeout: TimeInterval = 10) {
        WaitUntil.predicate(element: self, until: { !$0.exists }, timeout: timeout)
    }

    // is a elelment visble?
    func elementIsInWindow(app: XCUIApplication) -> Bool {
        guard waitForExistence(timeout: 10), !frame.isEmpty, isHittable else { return false }
        return app.windows.element(boundBy: 0).frame.contains(frame)
    }
}

public extension XCTestCase {
    /// Checks if the text of the element's label matches the expected string.
    ///
    /// - Parameters:
    ///   - element: The element to evaluate (must have a valid `label` attribute)
    ///   - string: The string to assert
    func verifyLabel(_ element: XCUIElement, string: String, file: StaticString = #file, line: UInt = #line) {
        waitForElementToExist(element)
        XCTAssertEqual(element.label, string, "Element does not match expected value", file: file, line: line)
    }

    /// Checks if the text inside a generic element matches the expected string.
    ///
    /// - Parameters:
    ///   - element: The element to evaluate (must have a valid `value` String attribute, such as a UITextField)
    ///   - string: The string to assert
    func verifyValue(_ element: XCUIElement, string: String, file: StaticString = #file, line: UInt = #line) {
        waitForElementToExist(element)
        XCTAssertEqual(element.value as? String, string, "Element does not match expected value", file: file, line: line)
    }

    /// Wait for an element to exist (does not need to be visible or on screen)
    ///
    /// - Parameters:
    ///   - element: The element expected to exists
    ///   - waitSeconds: The waiting timeout
    func waitForElementToExist(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("exists == true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to exist and be hittable (visible and on screen)
    ///
    /// - Parameters:
    ///   - element: The element expected to be hittable
    ///   - waitSeconds: The waiting timeout
    func waitForElementToExistAndVisibleAndOnScreen(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("hittable == true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to exist and be not-hittable (visible and on screen but disabled)
    ///
    /// - Parameters:
    ///   - element: The element expected to be visible but not-hittable
    ///   - waitSeconds: The waiting timeout
    func waitForElementToExistButNotHittable(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("hittable != true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to not exist (does not need to be visible or on screen)
    ///
    /// - Parameters:
    ///   - element: The element expected to be not visible
    ///   - waitSeconds: The waiting timeout
    func waitForElementToNotExist(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("exists != true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to be enabled
    ///
    /// - Parameters:
    ///   - element: The element expected to be enabled
    ///   - waitSeconds: The waiting timeout
    func waitForElementToBeEnabled(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("enabled == true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to NOT be enabled
    ///
    /// - Parameters:
    ///   - element: The element expected to be not be enabled
    ///   - waitSeconds: The waiting timeout
    func waitForElementToNotBeEnabled(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("enabled != true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to be selected
    ///
    /// - Parameters:
    ///   - element: The element expected to be selected
    ///   - waitSeconds: The waiting timeout
    func waitForElementToBeSelected(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("selected == true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to NOT be selected
    ///
    /// - Parameters:
    ///   - element: The element expected to be not be selected
    ///   - waitSeconds: The waiting timeout
    func waitForElementToNotBeSelected(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("selected != true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to have keyboard focus
    ///
    /// - Parameters:
    ///   - element: The element expected to have keyboard focus
    ///   - waitSeconds: The waiting timeout
    func waitForElementToHaveKeyboardFocus(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("hasKeyboardFocus == true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to NOT have keyboard focus
    ///
    /// - Parameters:
    ///   - element: The element expected to NOT have keyboard focus
    ///   - waitSeconds: The waiting timeout
    func waitForElementToNotHaveKeyboardFocus(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) {
        evaluateAssertion("hasKeyboardFocus != true", element: element, waitSeconds: waitSeconds, file: file, line: line)
    }

    /// Wait for an element to exist with a timeout, otherwise fallback to return an empty element without failing the expectation
    ///
    /// - Parameters:
    ///   - element: The element expected to exist
    ///   - waitSeconds: The waiting timeout
    func waitForElementWithFallback(_ element: XCUIElement, waitSeconds: TimeInterval = 20.0, file: StaticString = #file, line: Int = #line) -> XCUIElement {
        let exists = element.waitForExistence(timeout: waitSeconds)
        if exists {
            return element
        } else {
            switch element.elementType {
            case .button:
                return element.buttons[""]
            case .secureTextField:
                return element.secureTextFields[""]
            case .textField:
                return element.textFields[""]
            case .cell:
                return element.cells[""]
            case .staticText:
                return element.staticTexts[""]
            case .textView:
                return element.textViews[""]
            case .other:
                return element.otherElements[""]
            case .table:
                return element.tables[""]
            case .link:
                return element.links[""]
            case .checkBox:
                return element.checkBoxes[""]
            case .datePicker:
                return element.datePickers[""]
            default:
                return element
            }
        }
    }

    private func evaluateAssertion(_ predicateFormat: String, element: XCUIElement, waitSeconds: TimeInterval = 30.0, file: StaticString = #file, function: StaticString = #function, line: Int = #line) {
        let predicate = NSPredicate(format: predicateFormat)
        if predicate.evaluate(with: element) {
            XCTAssert(true, "Element found")
            return
        }
        let xpectation = expectation(for: predicate, evaluatedWith: element, handler: nil)
        let result = XCTWaiter().wait(for: [xpectation], timeout: waitSeconds)

        guard result == .completed else {
            // Record error
            let message = "Failed to find \(element) after waiting \(waitSeconds) seconds (\(String(reflecting: result)))."
            #if swift(>=5.3.1)
                let source = XCTSourceCodeContext(location: XCTSourceCodeLocation(filePath: String(describing: file), lineNumber: line))
                let issue = XCTIssueReference(
                    type: .assertionFailure,
                    compactDescription: message,
                    detailedDescription: nil,
                    sourceCodeContext: source,
                    associatedError: nil,
                    attachments: []
                )
                record(issue as XCTIssue)
            #else
                recordFailure(withDescription: message, inFile: file.description, atLine: Int(line), expected: true)
            #endif
            return
        }

        XCTAssert(true, "Element found")
    }
}

extension XCUIElement {
    enum Direction: Int {
        case up, down, left, right
    }

    func gentleSwipe(_ direction: Direction) {
        let half: CGFloat = 0.5
        let adjustment: CGFloat = 0.25
        let pressDuration: TimeInterval = 0.05

        let lessThanHalf = half - adjustment
        let moreThanHalf = half + adjustment

        let centre = coordinate(withNormalizedOffset: CGVector(dx: half, dy: half))
        let aboveCentre = coordinate(withNormalizedOffset: CGVector(dx: half, dy: lessThanHalf))
        let belowCentre = coordinate(withNormalizedOffset: CGVector(dx: half, dy: moreThanHalf))
        let leftOfCentre = coordinate(withNormalizedOffset: CGVector(dx: lessThanHalf, dy: half))
        let rightOfCentre = coordinate(withNormalizedOffset: CGVector(dx: moreThanHalf, dy: half))

        switch direction {
        case .up:
            centre.press(forDuration: pressDuration, thenDragTo: aboveCentre)
        case .down:
            centre.press(forDuration: pressDuration, thenDragTo: belowCentre)
        case .left:
            centre.press(forDuration: pressDuration, thenDragTo: leftOfCentre)
        case .right:
            centre.press(forDuration: pressDuration, thenDragTo: rightOfCentre)
        }
    }
}
