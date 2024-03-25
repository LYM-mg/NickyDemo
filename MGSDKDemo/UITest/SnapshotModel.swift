//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import FBSnapshotTestCase
import UIKit

public struct ScreenModelConstants {
    public static let defaulToleranceForBlinkingCursor = 0.03 //
}

public protocol SnapshotModel {
    var snapshotTestCase: SnapshotTestCase { get }
}

extension ScreenModel: SnapshotModel {
    public var snapshotTestCase: SnapshotTestCase {
        guard let snapshotTestable = test as? SnapshotTestCase else {
            fatalError("\(test) is not a snapshot model compliant test case")
        }
        return snapshotTestable
    }
}

public extension SnapshotModel where Self: ScreenModel {
    @discardableResult
    func verifyView(
        snapshotName: String? = nil,
        tolerance: CGFloat = ScreenModelConstants.defaulToleranceForBlinkingCursor,
        file: StaticString = #file,
        line: UInt = #line
    ) -> Self {
        guard let device = Device(screenSize: windowSize()) else {
            fatalError("You're testing on an unsupported device size (\(windowSize())). Please add it to the Device list.")
        }

        guard let croppedImage = screenShot().image.cropForTesting(
            for: device,
            skipKeyboard: false,
            windowSizeFunc: windowSize,
            keyboardOriginYFunc: keyboardOriginY
        ) else {
            XCTFail("An error occurred while cropping the screenshot", file: file, line: line)
            return self
        }
        let imageView = UIImageView(image: croppedImage)
        snapshotTestCase.FBSnapshotVerifyView(imageView, identifier: snapshotName ?? "", perPixelTolerance: 10 / 256, overallTolerance: tolerance, file: file, line: line)
        return self
    }

    @discardableResult
    func verifyViewSkippingKeyboard(
        snapshotName: String? = nil,
        tolerance: CGFloat = ScreenModelConstants.defaulToleranceForBlinkingCursor,
        file: StaticString = #file,
        line: UInt = #line
    ) -> Self {
        guard let device = Device(screenSize: windowSize()) else {
            fatalError("You're testing on an unsupported device size (\(windowSize())). Please add it to the Device list.")
        }

        guard let croppedImage = screenShot().image.cropForTesting(
            for: device,
            skipKeyboard: true,
            windowSizeFunc: windowSize,
            keyboardOriginYFunc: keyboardOriginY
        ) else {
            XCTFail("An error occurred while cropping the screenshot", file: file, line: line)
            return self
        }

        let imageView = UIImageView(image: croppedImage)
        snapshotTestCase.FBSnapshotVerifyView(imageView, identifier: snapshotName ?? "", perPixelTolerance: 10 / 256, overallTolerance: tolerance, file: file, line: line)

        return self
    }

    private func screenShot() -> XCUIScreenshot {
        XCUIScreen.main.screenshot()
    }

    private func windowSize() -> CGSize {
        app.windows.firstMatch.frame.size
    }

    private func keyboardOriginY() -> CGFloat {
        app.keyboards.firstMatch.frame.origin.y
    }
}

private extension UIImage {
    func cropForTesting(for device: Device, skipKeyboard: Bool, windowSizeFunc: () -> CGSize, keyboardOriginYFunc: () -> CGFloat) -> UIImage? {
        guard let cgImage = cgImage else { return nil }

        let yOffset = device.statusBarHeight * UIScreen.main.scale
        let bottomSafeAreaHeight = Int(device.bottomSafeAreaHeight * UIScreen.main.scale)
        var height = cgImage.height - Int(yOffset) - bottomSafeAreaHeight

        if skipKeyboard {
            let keyboardOriginY = keyboardOriginYFunc()
            height -= Int((windowSizeFunc().height - keyboardOriginY) * UIScreen.main.scale)
        }

        let cropRect = CGRect(x: 0, y: Int(yOffset), width: cgImage.width, height: height)

        if let croppedCGImage = cgImage.cropping(to: cropRect) {
            let croppedImage = UIImage(cgImage: croppedCGImage, scale: UIScreen.main.scale, orientation: imageOrientation)
            return croppedImage
        }

        return nil
    }
}

private enum Device {
    case iPhone5s
    case iPhone8
    case iPhone8Plus
    case iPhoneX
    case iPhoneXR
    case iPhone11
    case iPhone12

    init?(screenSize: CGSize) {
        switch screenSize {
        case CGSize(width: 320, height: 568):
            self = .iPhone5s
        case CGSize(width: 375, height: 667):
            self = .iPhone8
        case CGSize(width: 414, height: 736):
            self = .iPhone8Plus
        case CGSize(width: 375, height: 812):
            self = .iPhoneX
        case CGSize(width: 414, height: 896):
            self = .iPhoneXR
        case CGSize(width: 414, height: 896):
            self = .iPhone11
        case CGSize(width: 896, height: 414):
            self = .iPhone11
        case CGSize(width: 390, height: 844):
            self = .iPhone12
        default:
            return nil
        }
    }

    var statusBarHeight: CGFloat {
        switch self {
        case .iPhoneX, .iPhoneXR:
            return 44
        case .iPhone12:
            return 47
        default:
            return 22
        }
    }

    var bottomSafeAreaHeight: CGFloat {
        34
    }
}
