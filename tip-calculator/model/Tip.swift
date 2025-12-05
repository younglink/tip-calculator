//
//  Tip.swift
//  tip-calculator
//
//  Created by Thomas AUDUREAU (EXT) on 03/05/2024.
//

import UIKit

enum Tip: Equatable {
    case none
    case tenPourcent
    case fifteenPourcent
    case twentyPourcent
    case custom(_ value: Int)
    
    var stringValue: String {
        switch self {
        case .none: ""
        case .tenPourcent: "10%"
        case .fifteenPourcent: "15%"
        case .twentyPourcent: "20%"
        case .custom(let value): value.stringValue + "$"
        }
    }
}
