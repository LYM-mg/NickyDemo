//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import XCTest

/// Base class that represents the interactions with the presented screens.
/// Actions (such as tapOnContinue()) and expectations (such as waitForNavigationBarToAppear())
/// are defined in subclasses.
/// Each method will return an instance of model to mimick the navigation between screens.
open class ScreenModel {
    /// The test case currently in execution
    public let test: UITestableCase

    /// The active instance of the application being tested
    public var app: XCUIApplication {
        test.app
    }

    public init(
        _ test: UITestableCase,
        file: StaticString = #file,
        function: StaticString = #function,
        line: Int = #line
    ) {
        self.test = test
    }

    @discardableResult
    public func wait(for seconds: TimeInterval) -> Self {
        app.wait(for: .runningBackground, timeout: seconds)
        return self
    }

    @discardableResult
    func tapOnScreenButton(_ identifier: String) -> Self {
        test.waitForElementToExist(app.buttons[identifier])
        app.buttons[identifier].tap()
        return self
    }

    @discardableResult
    public func clearEventCache(_ key: EventInfoCacheKey) -> Self {
        MockTracker.clearEventInfoForTest(key)
        return self
    }

    @discardableResult
    public func compareEventCache(key: EventInfoCacheKey, eventInfo: [String: String], callCount: Int = 1) -> Self {
        let eventInfoCache = MockTracker.getEventInfoForTest(key)
        XCTAssertEqual(callCount, eventInfoCache?.count)
        XCTAssertEqual(eventInfoCache?.last, eventInfo)
        return self
    }

    public func compareCacheByEventInfo(key: EventInfoCacheKey, eventInfo: EventInfo, callCount: Int = 1) -> Self {
        let eventInfoDic = MockTracker.eventInfoTransformDictionaryForTest(eventInfo)
        let eventInfoCache = MockTracker.getEventInfoForTest(key)
        XCTAssertEqual(callCount, eventInfoCache?.count)
        XCTAssertEqual(eventInfoCache?.last, eventInfoDic)
        return self
    }

    public func navigateToAnotherScreen<T>(screenModel: T) -> T {
        screenModel
    }

    public func end() {}

    func swipeDown() -> Self {
        app.swipeDown()
        return self
    }
}
