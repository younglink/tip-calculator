//
//  TipInputView.swift
//  tip-calculator
//
//  Created by Thomas AUDUREAU (EXT) on 29/12/2023.
//

import UIKit
import Combine
//import CombineCocoa

class TipInputView: UIView {
 
    // MARK: - VIEWS
    private let headerView: HeaderView = {
        let view = HeaderView()
        view.configure(topText: "Choose", bottomText: "your tip")
        return view
    }()
    
    private lazy var tenPourcentTipButton: UIButton = buildDefinedTipButton(tip: .tenPourcent, accessibilityIdentifier: ScreenIdentifier.TipInputView.tenPercentButton.rawValue)
    private lazy var fifteenPourcentTipButton: UIButton = buildDefinedTipButton(tip: .fifteenPourcent, accessibilityIdentifier: ScreenIdentifier.TipInputView.fifteenPercentButton.rawValue)
    private lazy var twentyPourcentTipButton: UIButton = buildDefinedTipButton(tip: .twentyPourcent, accessibilityIdentifier: ScreenIdentifier.TipInputView.twentyPercentButton.rawValue)
    private lazy var customTipButton: UIButton = {
        let button = UIButton.buildButton(text: "Custom tip", corners: CACornerMask.all())
        button.titleLabel?.adjustsFontSizeToFitWidth = true
        button.tapPublisher.sink { [unowned self] _ in
            self.handleCustomTipButton()
        }.store(in: &cancellables)
        button.accessibilityIdentifier = ScreenIdentifier.TipInputView.customTipButton.rawValue
        return button
    }()
    
    // MARK: - CONTAINERS
    private lazy var buttonHStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [tenPourcentTipButton, fifteenPourcentTipButton, twentyPourcentTipButton])
        stackView.distribution = .fillEqually
        stackView.spacing = 16
        stackView.axis = .horizontal
        return stackView
    }()
    
    private lazy var buttonVStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [buttonHStackView, customTipButton])
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    // MARK: - PUBLISHER
    private let tipSubject = CurrentValueSubject<Tip, Never>(.none)
    var valuePublisher: AnyPublisher<Tip, Never> {
        tipSubject.removeDuplicates().eraseToAnyPublisher()
    }
    
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - INITIALIZATION
    init() {
        super.init(frame: .zero)
        layout()
        observe()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func reset() {
        tipSubject.send(.none)
    }
    
    // MARK: - ACTIONS
    private func handleCustomTipButton() {
        let alertController = UIAlertController(
            title: "Enter custom tip",
            message: nil,
            preferredStyle: .alert)
        
        alertController.addTextField { textField in
            textField.keyboardType = .numberPad
            textField.placeholder = "Make it generous!"
            textField.autocorrectionType = .no
            textField.accessibilityIdentifier = ScreenIdentifier.TipInputView.customTipAlertTextfield.rawValue
        }
        
        alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alertController.addAction(UIAlertAction(title: "OK", style: .default, handler: { [unowned self] _ in
            guard let text = alertController.textFields?.first?.text, let value = Int(text) else { return }
            self.tipSubject.send(.custom(value))
        }))
        parentViewController?.present(alertController, animated: true)
    }
    
    // MARK: - OBSERVERS
    private func observe() {
        tipSubject.sink { [unowned self] tip in
            resetButtonsState()
            switch tip {
            case .tenPourcent:
                tenPourcentTipButton.backgroundColor = ThemeColor.secondary
            case .fifteenPourcent:
                fifteenPourcentTipButton.backgroundColor = ThemeColor.secondary
            case .twentyPourcent:
                twentyPourcentTipButton.backgroundColor = ThemeColor.secondary
            case .custom:
                let text = NSMutableAttributedString(string: tip.stringValue, attributes: [.font: ThemeFont.bold(ofSize: 20)])
                text.addAttributes([.font : ThemeFont.bold(ofSize: 14)], range: NSMakeRange(text.length - 1, 1))
                customTipButton.backgroundColor = ThemeColor.secondary
                customTipButton.setAttributedTitle(text, for: .normal)
            default: break
            }
        }.store(in: &cancellables)
    }
    
    // MARK: - UI HANDLING
    private func layout() {
        [headerView, buttonVStackView].forEach(addSubview(_:))
        buttonVStackView.snp.makeConstraints { make in
            make.top.bottom.trailing.equalToSuperview()
        }
        headerView.snp.makeConstraints { make in
            make.leading.equalToSuperview()
            make.trailing.equalTo(buttonVStackView.snp.leading).offset(-24)
            make.width.equalTo(68)
            make.centerY.equalTo(buttonHStackView.snp.centerY)
        }
    }
    
    private func buildDefinedTipButton(tip: Tip, accessibilityIdentifier: String) -> UIButton {
        let button = UIButton.buildButton(text: "", corners: CACornerMask.all())
        button.accessibilityIdentifier = accessibilityIdentifier
        let text = NSMutableAttributedString(string: tip.stringValue, attributes: [
            .font: ThemeFont.bold(ofSize: 20),
            .foregroundColor : UIColor.white])
        text.addAttributes([.font : ThemeFont.bold(ofSize: 14)], range: NSMakeRange(2, 1))
        button.setAttributedTitle(text, for: .normal)
        button.addTapPublisherForTip(tip, on: tipSubject).store(in: &cancellables)
        return button
    }
    
    private func resetButtonsState() {
        [ tenPourcentTipButton, fifteenPourcentTipButton, twentyPourcentTipButton, customTipButton ].forEach {
            $0.backgroundColor = ThemeColor.primary
        }
        let text: NSAttributedString = NSMutableAttributedString(string: "Custom tip", attributes: [.font: ThemeFont.bold(ofSize: 20)])
        customTipButton.setAttributedTitle(text, for: .normal)
    }
}
