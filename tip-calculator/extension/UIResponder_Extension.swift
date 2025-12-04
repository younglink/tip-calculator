//
//  UIResponder_Extension.swift
//  tip-calculator
//
//  Created by Thomas A on 04/12/2025.
//

import UIKit

extension UIResponder {
    var parentViewController: UIViewController? {
        next as? UIViewController ?? next?.parentViewController
    }
}
