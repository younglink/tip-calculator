//
//  ResultView.swift
//  tip-calculator
//
//  Created by Thomas AUDUREAU (EXT) on 29/12/2023.
//

import UIKit

class ResultView: UIView {
 
    // MARK: - VIEWS
    private let headerLabel: UILabel = {
        LabelFactory.build(text: "Total p/person", font: ThemeFont.demibold(ofSize: 18))
    }()
    
    private lazy var amountPerPersonLabel: UILabel = {
        let label = UILabel()
        label.attributedText = buildTotalPerPersonAttributedString(0)
        label.textAlignment = .center
        label.accessibilityIdentifier = ScreenIdentifier.ResultView.totalAmountPerPersonValueLabel.rawValue
        return label
    }()
    
    private let horizontalLineView : UIView = {
        let view = UIView()
        view.backgroundColor = ThemeColor.separator
        return view
    }()
    
    private let totalBillAmountView: AmountView = AmountView(title: "Total bill", textAlignment: .left, accessibilityIdentifier: .totalBillValueLabel)
    private let totalTipAmountView: AmountView = AmountView(title: "Total tip", textAlignment: .right, accessibilityIdentifier: .totalTipAmountLabel)
    
    // MARK: - CONTAINERS
    private lazy var vStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [
            headerLabel,
            amountPerPersonLabel,
            horizontalLineView,
            buildSpacerView(height: 0),
            hStackView
        ])
        stackView.axis = .vertical
        stackView.spacing = 8
        return stackView
    }()
    
    private lazy var hStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [totalBillAmountView, UIView(), totalTipAmountView])
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    // MARK: - INITIALIZATION
    init() {
        super.init(frame: .zero)
        layout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func update(with result: Result) {
        amountPerPersonLabel.attributedText = buildTotalPerPersonAttributedString(result.amountPerPerson)
        totalBillAmountView.update(with: result.totalBill)
        totalTipAmountView.update(with: result.totalTip)
    }
    
    // MARK: - LAYOUT
    private func layout() {
        backgroundColor = .white
        addSubview(vStackView)
        vStackView.snp.makeConstraints { make in
            make.top.leading.equalToSuperview().offset(24)
            make.bottom.trailing.equalToSuperview().offset(-24)
        }
        horizontalLineView.snp.makeConstraints { make in
            make.height.equalTo(2)
        }
        addShadow(offset: CGSize(width: 0, height: 3), color: .black, radius: 12.0, opacity: 0.1)
    }
    
    private func buildSpacerView(height: CGFloat) -> UIView {
        let view = UIView()
        view.heightAnchor.constraint(equalToConstant: height).isActive = true
        return view
    }
    
    private func buildTotalPerPersonAttributedString(_ value: Double) -> NSMutableAttributedString {
        let text = NSMutableAttributedString(string: value.currencyFormat, attributes: [.font : ThemeFont.bold(ofSize: 48)])
        text.addAttributes([.font : ThemeFont.bold(ofSize: 24)], range: NSMakeRange(0, 1))
        return text
    }
}
