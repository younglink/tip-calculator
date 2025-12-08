//
//  Double_Extension.swift
//  tip-calculator
//
//  Created by Thomas A on 08/12/2025.
//

import Foundation

extension Double {
    var currencyFormat: String {
        var isWholeNumber: Bool {
            guard !isZero else { return true }
            guard isNormal else { return false }
            return self == rounded()
        }
        
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.minimumFractionDigits = isWholeNumber ? 0 : 2
        return formatter.string(for: self) ?? ""
    }
}
