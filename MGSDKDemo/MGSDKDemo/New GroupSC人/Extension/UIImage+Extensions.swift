//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import Foundation
import UIKit

extension UIImage {
//    static func imageFromSBTBundle(name: String) -> UIImage? {
//        let gtBundle = Bundle(for: SavingAndBudgetingConfiguration.self)
//        let image = UIImage(named: name, in: gtBundle, compatibleWith: nil)
//        return image
//    }
//
    static func imageWithColor(_ color: UIColor) -> UIImage? {
        let rect = CGRect(origin: .zero, size: CGSize(width: 1.0, height: 1.0))
        UIGraphicsBeginImageContextWithOptions(rect.size, false, 0.0)
        color.setFill()
        UIRectFill(rect)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        guard let cgImage = image?.cgImage else { return nil }
        return UIImage(cgImage: cgImage)
    }
}
