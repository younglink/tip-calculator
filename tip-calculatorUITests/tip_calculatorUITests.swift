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
    
    func testRegularTip() {
        //User enters a €100 tip
        screen.enterBill(100)
        XCTAssertEqual(screen.totalAmountPerPersonValueLabel.label, "€100")
        XCTAssertEqual(screen.totalBillValueLabel.label, "€100")
        XCTAssertEqual(screen.totalTipAmountValueLabel.label, "€0")
        
        screen.selectTip(.tenPercent)
        XCTAssertEqual(screen.totalAmountPerPersonValueLabel.label, "€110")
        XCTAssertEqual(screen.totalBillValueLabel.label, "€110")
        XCTAssertEqual(screen.totalTipAmountValueLabel.label, "€10")
        
        screen.selectTip(.twentyPercent)
        XCTAssertEqual(screen.totalAmountPerPersonValueLabel.label, "€120")
        XCTAssertEqual(screen.totalBillValueLabel.label, "€120")
        XCTAssertEqual(screen.totalTipAmountValueLabel.label, "€20")
        
        screen.selectTip(.fifteenPercent)
        XCTAssertEqual(screen.totalAmountPerPersonValueLabel.label, "€115")
        XCTAssertEqual(screen.totalBillValueLabel.label, "€115")
        XCTAssertEqual(screen.totalTipAmountValueLabel.label, "€15")
        
        // User splits the bill by 4
        screen.tapIncrementButton(nbOfTaps: 3)
        XCTAssertEqual(screen.totalAmountPerPersonValueLabel.label, "€28,75")
        XCTAssertEqual(screen.totalBillValueLabel.label, "€115")
        XCTAssertEqual(screen.totalTipAmountValueLabel.label, "€15")
        
        // User splits the bill by 2
        screen.tapDecrementButton(nbOfTaps: 2)
        XCTAssertEqual(screen.totalAmountPerPersonValueLabel.label, "€57,50")
        XCTAssertEqual(screen.totalBillValueLabel.label, "€115")
        XCTAssertEqual(screen.totalTipAmountValueLabel.label, "€15")
    }
        
    func testCustomTipAndSplitBillBy2() {
        screen.enterBill(300)
        screen.selectTip(.custom(value: 200))
        screen.tapIncrementButton(nbOfTaps: 1)
        XCTAssertEqual(screen.totalAmountPerPersonValueLabel.label, "€250")
        XCTAssertEqual(screen.totalBillValueLabel.label, "€500")
        XCTAssertEqual(screen.totalTipAmountValueLabel.label, "€200")
    }
    
    func testResetButton() {
        screen.enterBill(300)
        screen.selectTip(.custom(value: 200))
        screen.tapIncrementButton(nbOfTaps: 1)
        screen.tapLogoView()
        XCTAssertEqual(screen.totalAmountPerPersonValueLabel.label, "€0")
        XCTAssertEqual(screen.totalBillValueLabel.label, "€0")
        XCTAssertEqual(screen.totalTipAmountValueLabel.label, "€0")
        XCTAssertEqual(screen.billInputViewTextField.label, "")
        XCTAssertEqual(screen.customTipButton.label, "Custom tip")
        XCTAssertEqual(screen.splitValueLabel.label, "1")
    }
}

