//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import FBSnapshotTestCase
import Foundation
import UIKit
import XCTest

/// Defines a test case with UITestable attributes
public typealias UITestableCase = UITestable & SnapshotTestCase

public protocol UITestable {
    var app: XCUIApplication { get }
}

/// Interface to provide language support to UI Tests
public protocol Localizable {
    var locale: Locale { get }
}

extension UITestable {
    /// Returns the launch arguments to use in UI Tests to configure the simulator context in which the tests are run
    /// - Parameters:
    ///   - localizable: the simulator locale to use
    ///   - userInterfaceStyle: the simulator interface style to adopt
    public func makeLaunchArguments(
        localizable: Localizable,
        userInterfaceStyle: UIUserInterfaceStyle
    ) -> [String] {
        let argumentTemplate = "-AppleLanguages (%@) -AppleLocale %@ -AppleInterfaceStyle %@"

        // Locale
        let localeIdentifier = localizable.locale.identifier
        let lang = localizable.locale.languageCode ?? localeIdentifier

        // Interface style
        let interfaceStyle: String
        switch userInterfaceStyle {
        case .unspecified, .light:
            interfaceStyle = "Light"
        case .dark:
            interfaceStyle = "Dark"
        @unknown default:
            interfaceStyle = "Light"
        }

        let rawArguments = String(
            format: argumentTemplate,
            lang,
            localeIdentifier,
            interfaceStyle
        )
        return rawArguments.split(separator: " ").map(String.init)
    }
}

open class UITestCase: UITestableCase {
    open var app: XCUIApplication {
        _app
    }

    private(set) var _app: XCUIApplication!

    static var localization: Localization = .en_GB

    static var interfaceStyle: UIUserInterfaceStyle = .light

    func launchApp(
        localization: Localization = .en_GB,
        interfaceStyle: UIUserInterfaceStyle = .dark,
        withPath path: String? = nil,
        module: String = "",
        funcName: String = ""
    ) {
        launchApp(localization: localization, interfaceStyle: interfaceStyle, withPath: path, module: module, funcNames: funcName)
    }

    func launchApp(
        localization: Localization = .en_GB,
        interfaceStyle: UIUserInterfaceStyle = .dark,
        withPath path: String? = nil,
        module: String = "",
        funcNames: String...
    ) {
        UITestCase.localization = localization
        UITestCase.interfaceStyle = interfaceStyle
        _app = XCUIApplication()
        app.launchArguments = makeLaunchArguments(
            localizable: localization,
            userInterfaceStyle: interfaceStyle
        )
        app.launchArguments.append(module)
        app.launchArguments.append("isUITesting")
        for funcName in funcNames {
            app.launchArguments.append(funcName)
        }
        app.launch()

        addUIInterruptionMonitor(withDescription: "System Dialog") { (alert) -> Bool in
            let buttons = alert.descendants(matching: .button)
            let button = buttons.element(boundBy: 1)
            button.tap()
            return true
        }
        selectedSnapShotFolder(withPath: path)
        recordMode = false // If set to true. It will record the correct image, when it has done, please turn annotate this.
    }

    func selectedSnapShotFolder(withPath path: String? = nil) {
        var curPath = ""
        if let tmpPath = path, !tmpPath.isEmpty {
            curPath = "/\(tmpPath)"
        }
        folderName = "DefaultSnapShotTests" + curPath
    }
}
