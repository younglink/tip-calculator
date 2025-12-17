//
//  CalculatorScreen.swift
//  tip-calculator
//
//  Created by Thomas A on 17/12/2025.
//

import XCTest

class CalculatorScreen {
    private let app: XCUIApplication
    
    var totalAmountPerPersonValueLabel: XCUIElement {
        app.staticTexts[ScreenIdentifier.ResultView.totalAmountPerPersonValueLabel.rawValue]
    }
    
    var totalBillValueLabel: XCUIElement {
        app.staticTexts[ScreenIdentifier.ResultView.totalBillValueLabel.rawValue]
    }
    
    var totalTipAmountValueLabel: XCUIElement {
        app.staticTexts[ScreenIdentifier.ResultView.totalTipAmountLabel.rawValue]
    }
    
    init(app: XCUIApplication) {
        self.app = app
    }
}
