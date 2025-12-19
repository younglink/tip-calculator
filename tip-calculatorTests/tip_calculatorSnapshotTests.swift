//
//  tip_calculatorSnapshotTests.swift
//  tip-calculator
//
//  Created by Thomas A on 09/12/2025.
//

import XCTest
import SnapshotTesting
@testable import tip_calculator

final class tip_calculatorSnapshotTests: XCTestCase {
    
    private var screenWidth: CGFloat {
        return UIScreen.main.bounds.width
    }
    
    func testLogoView() {
        // given
        let size = CGSize(width: screenWidth, height: 48)
        // when
        let view = LogoView()
        // then 
        assertSnapshot(of: view, as: .image(size: size))
    }
    
    func testInitialResultView() {
        // given
        let size = CGSize(width: screenWidth, height: 224)
        // when
        let view = ResultView()
        // then
        assertSnapshot(of: view, as: .image(size: size))
    }
    
    func testResultViewWithValue() {
        // given
        let size = CGSize(width: screenWidth, height: 224)
        let result = Result(amountPerPerson: 100.25, totalBill: 45, totalTip: 60)
        // when
        let view = ResultView()
        view.update(with: result)
        // then
        assertSnapshot(of: view, as: .image(size: size))
    }
    
    func testInitialBillInputView() {
        // given
        let size = CGSize(width: screenWidth, height: 56)
        // when
        let view = BillInputView()
        // then
        assertSnapshot(of: view, as: .image(size: size))
    }
    
    func testBillInputViewWithValue() {
        // given
        let size = CGSize(width: screenWidth, height: 56)
        // when
        let view = BillInputView()
        let textField = view.allSubViewsOf(type: UITextField.self).first
        textField?.text = "100"
        // then
        assertSnapshot(of: view, as: .image(size: size))
    }
    
    func testInitialTipInputView() {
        // given
        let size = CGSize(width: screenWidth, height: 127)
        // when
        let view = TipInputView()
        // then
        assertSnapshot(of: view, as: .image(size: size))
    }
    
    func testTipInputViewWithValue() {
        // given
        let size = CGSize(width: screenWidth, height: 127)
        // when
        let view = TipInputView()
        let button = view.allSubViewsOf(type: UIButton.self).first
        button?.sendActions(for: .touchUpInside)
        // then
        SnapshotTesting.diffTool = "ksdiff"
        assertSnapshot(of: view, as: .image(size: size))
    }
    
    func testInitialSplitInputView() {
        // given
        let size = CGSize(width: screenWidth, height: 56)
        // when
        let view = SplitInputView()
        // then
        assertSnapshot(of: view, as: .image(size: size))
    }
    
    func testSplitInputViewWithValue() {
        // given
        let size = CGSize(width: screenWidth, height: 56)
        // when
        let view = SplitInputView()
        let plusButton = view.allSubViewsOf(type: UIButton.self).last
        plusButton?.sendActions(for: .touchUpInside)
        // then
        assertSnapshot(of: view, as: .image(size: size))
    }
}

extension UIView {
    // https://stackoverflow.com/a/45297466/6181721
    /** This is a function to get subViews of a particular type from view recursively. It would look recursively in all subviews and return back the subviews of the type T */
    func allSubViewsOf<T : UIView>(type : T.Type) -> [T]{
        var all = [T]()
        func getSubview(view: UIView) {
            if let aView = view as? T{
                all.append(aView)
            }
            guard view.subviews.count>0 else { return }
            view.subviews.forEach{ getSubview(view: $0) }
        }
        getSubview(view: self)
        return all
    }
}
