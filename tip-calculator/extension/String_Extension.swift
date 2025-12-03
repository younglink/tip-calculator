//
//  String+Extension.swift
//  tip-calculator
//
//  Created by Thomas AUDUREAU (EXT) on 14/06/2024.
//

import Foundation

extension String {
    func doubleValue() -> Double {
        Double(self) ?? 0
    }
}
