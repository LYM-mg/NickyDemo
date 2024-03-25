//
//  Copyright © 2022 HSBC plc. All rights reserved.
//

import UIKit

extension UIView {
    func removeAllSubViews() {
        subviews.forEach {
            $0.removeAllSubViews()
            $0.removeFromSuperview()
        }
    }

    func disableAutoresizingMask() {
        if !(superview is UITableViewCell) {
            translatesAutoresizingMaskIntoConstraints = false
        }

        if !(superview is UICollectionViewCell) {
            translatesAutoresizingMaskIntoConstraints = false
        }

        subviews.forEach {
            $0.disableAutoresizingMask()
        }
    }
    
    func layoutMatchParent(parentView: UIView, edgeInsets: UIEdgeInsets = UIEdgeInsets.zero) {
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: edgeInsets.left),
            topAnchor.constraint(equalTo: parentView.topAnchor, constant: edgeInsets.top),
            trailingAnchor.constraint(equalTo: parentView.trailingAnchor, constant: edgeInsets.right),
            bottomAnchor.constraint(equalTo: parentView.bottomAnchor, constant: edgeInsets.bottom)
        ])
    }
}
