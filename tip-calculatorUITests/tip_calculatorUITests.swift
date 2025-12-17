//
//  tip_calculatorUITests.swift
//  tip-calculatorUITests
//
//  Created by Thomas AUDUREAU (EXT) on 17/10/2023.
//

import XCTest

final class tip_calculatorUITests: XCTestCase {
    
    private var app: XCUIApplication!
    
    private var screen: CalculatorScreen {
        .init(app: app)
    }
    
    override func setUp() {
        super.setUp()
        app = .init()
        app.launch()
    }
    
    override func tearDown() {
        super.tearDown()
        app = nil
    }
    
    func testResultViewDefaultValues() {
        XCTAssertEqual(screen.totalAmountPerPersonValueLabel.label, "€0")
        XCTAssertEqual(screen.totalBillValueLabel.label, "€0")
        XCTAssertEqual(screen.totalTipAmountValueLabel.label, "€0")
    }
    
}

