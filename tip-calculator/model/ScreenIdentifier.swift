//
//  ScreenIdentifier.swift
//  tip-calculator
//
//  Created by Thomas A on 11/12/2025.
//

enum ScreenIdentifier {
    
    enum LogoView: String {
        case logoView
    }
    
    enum ResultView: String {
        case totalAmountPerPersonValueLabel
        case totalBillValueLabel
        case totalTipAmountLabel
    }
    
    enum BillInputView: String {
        case textfield
    }
    
    enum TipInputView: String {
        case tenPercentButton
        case fifteenPercentButton
        case twentyPercentButton
        case customTipButton
        case customTipAlertTextfield
    }
    
    enum SplitInputView: String {
        case incrementButton
        case decrementButton
        case quantityValueLabel
    }
}
