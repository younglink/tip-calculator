//
//  UIButton_Extension.swift
//  tip-calculator
//
//  Created by Thomas A on 05/12/2025.
//

import UIKit
import Combine

extension UIButton {
    func addTapPublisherForTip(_ tip: Tip, on tipSubject: CurrentValueSubject<Tip, Never>) -> AnyCancellable {
        return self.tapPublisher.flatMap { _ in
            Just<Tip>(tip)
        }.assign(to: \.value, on: tipSubject)
    }
    
    static func buildButton(text: String, corners: CACornerMask) -> UIButton {
        let button = UIButton()
        button.setTitle(text, for: .normal)
        button.titleLabel?.font = ThemeFont.bold(ofSize: 20)
        button.backgroundColor = ThemeColor.primary
        button.addRoundedCorners(corners: corners, radius: 8.0)
        button.tintColor = .white
        return button
    }
}

extension CACornerMask {
    static func all() -> CACornerMask {
        [.layerMinXMinYCorner, .layerMaxXMinYCorner, .layerMaxXMaxYCorner, .layerMinXMaxYCorner]
    }
}
