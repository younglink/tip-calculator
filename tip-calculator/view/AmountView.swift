//
//  AmountView.swift
//  tip-calculator
//
//  Created by Thomas AUDUREAU (EXT) on 12/04/2024.
//

import UIKit

class AmountView: UIView {
    
       // MARK: - VIEWS
    private let title: String
    private let textAlignment: NSTextAlignment
    private let amountLabelAccessibilityIdentifier: String
    
    private lazy var titleLabel: UILabel = LabelFactory.build(text: title, font: ThemeFont.regular(ofSize: 18), textAlignment: textAlignment)
    
    private lazy var amountLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = textAlignment
        label.textColor = ThemeColor.primary
        label.accessibilityIdentifier = amountLabelAccessibilityIdentifier
        return label
    }()
    
    // MARK: - CONTAINERS
    private lazy var vStackView : UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [titleLabel, amountLabel])
        stackView.axis = .vertical
        return stackView
    }()
    
    init(title: String, textAlignment: NSTextAlignment, accessibilityIdentifier: ScreenIdentifier.ResultView) {
        self.title = title
        self.textAlignment = textAlignment
        self.amountLabelAccessibilityIdentifier = accessibilityIdentifier.rawValue
        super.init(frame: .zero)
        layout()
        update(with: 0)
    }
    
    // MARK: - INITIALIZATION
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func layout() {
        addSubview(vStackView)
        vStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    func update(with amount: Double) {
        let text = NSMutableAttributedString(string: amount.currencyFormat, attributes: [.font : ThemeFont.bold(ofSize: 24)])
        text.addAttributes([.font: ThemeFont.bold(ofSize: 16)], range: NSMakeRange(0, 1))
        amountLabel.attributedText = text
    }
}
