//
//  SplitInputView.swift
//  tip-calculator
//
//  Created by Thomas AUDUREAU (EXT) on 29/12/2023.
//

import UIKit
import Combine

class SplitInputView: UIView {
    
    // MARK: - VIEWS
    private let headerView: HeaderView = {
        let view = HeaderView()
        view.configure(topText: "Split", bottomText: "the total")
        return view
    }()
    
    private lazy var decrementButton: UIButton = UIButton.buildButton(text: "-", corners: [.layerMinXMaxYCorner, .layerMinXMinYCorner])
    private lazy var incrementButton: UIButton = UIButton.buildButton(text: "+", corners: [.layerMaxXMaxYCorner, .layerMaxXMinYCorner])
    private lazy var quantityLabel: UILabel = LabelFactory.build(text: "1", font: ThemeFont.bold(ofSize: 20), backgroundColor: .white)
    
    // MARK: - CONTAINERS
    private lazy var stackView: UIStackView = UIStackView(arrangedSubviews: [decrementButton, quantityLabel, incrementButton])
    
    // MARK: - PUBLISHER
    private let splitSubject = CurrentValueSubject<Int, Never>(1)
    var valuePublisher: AnyPublisher<Int, Never> {
        splitSubject.removeDuplicates().eraseToAnyPublisher()
    }
    private var cancellables: Set<AnyCancellable> = []
    
    // MARK: - INITIALIZATION
    init() {
        super.init(frame: .zero)
        decrementButton.accessibilityIdentifier = ScreenIdentifier.SplitInputView.decrementButton.rawValue
        incrementButton.accessibilityIdentifier = ScreenIdentifier.SplitInputView.incrementButton.rawValue
        quantityLabel.accessibilityIdentifier = ScreenIdentifier.SplitInputView.quantityValueLabel.rawValue
        layout()
        observe()
    }
    
    func reset() {
        splitSubject.send(1)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func layout() {
        [headerView, stackView].forEach(addSubview(_:))
        stackView.snp.makeConstraints { make in
            make.top.bottom.trailing.equalToSuperview()
        }
        
        [decrementButton, incrementButton].forEach { button in
            button.snp.makeConstraints { make in
                make.width.equalTo(button.snp.height)
            }
        }
        
        headerView.snp.makeConstraints { make in
            make.leading.equalToSuperview()
            make.centerY.equalTo(stackView.snp.centerY)
            make.trailing.equalTo(stackView.snp.leading).offset(-24)
            make.width.equalTo(68)
        }
    }
    
    private func observe() {
        incrementButton.tapPublisher.flatMap { [unowned self] _ in
            Just(self.splitSubject.value + 1)
        }.assign(to: \.value, on: splitSubject).store(in: &cancellables)
         
        decrementButton.tapPublisher.flatMap { [unowned self] _ in
            Just(self.splitSubject.value == 1 ? 1 : self.splitSubject.value - 1)
        }.assign(to: \.value, on: splitSubject).store(in: &cancellables)
        
        splitSubject.sink { [unowned self] split in
            self.quantityLabel.text = split.stringValue
        }.store(in: &cancellables)
    }
}
