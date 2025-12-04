//
//  UIView+Extension.swift
//  tip-calculator
//
//  Created by Thomas AUDUREAU (EXT) on 11/04/2024.
//

import UIKit
import Combine

extension UIView {
    func addShadow(offset: CGSize, color: UIColor, radius: CGFloat, opacity: Float) {
        layer.cornerRadius = radius
        layer.masksToBounds = false
        
        layer.shadowOffset = offset
        layer.shadowColor = color.cgColor
        layer.shadowRadius = radius
        layer.shadowOpacity = opacity
        
        let backgroundCGColor = backgroundColor?.cgColor
        backgroundColor = nil
        layer.backgroundColor = backgroundCGColor
    }
    
    func addCornerRadius(radius: CGFloat) {
        layer.masksToBounds = false
        layer.cornerRadius = radius
    }
    
    func addRoundedCorners(corners: CACornerMask, radius: CGFloat) {
        addCornerRadius(radius: radius)
        layer.maskedCorners = [corners]
    }
}

extension UIButton {
    func addTapPublisherForTip(_ tip: Tip, on tipSubject: CurrentValueSubject<Tip, Never>) -> AnyCancellable {
        return self.tapPublisher.flatMap { _ in
            Just<Tip>(tip)
        }.assign(to: \.value, on: tipSubject)
    }
}
