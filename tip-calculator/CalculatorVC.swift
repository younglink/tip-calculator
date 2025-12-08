//
//  ViewController.swift
//  tip-calculator
//
//  Created by Thomas AUDUREAU (EXT) on 17/10/2023.
//

import UIKit
import SnapKit
import Combine

class CalculatorVC: UIViewController {

    // MARK: - VIEWS
    private let logoView = LogoView()
    private let resultView = ResultView()
    private let billInputView = BillInputView()
    private let tipInputView = TipInputView()
    private let splitInputView = SplitInputView()
    
    // MARK: - CONTAINERS
    private lazy var vStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [
            logoView,
            resultView,
            billInputView,
            tipInputView,
            splitInputView,
            UIView()
        ])
        stackView.axis = .vertical
        stackView.spacing = 36
        return stackView
    }()
    
    private let calculatorVM = CalculatorVM()
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - PUBLISHERS
    private lazy var viewTapPublisher: AnyPublisher<Void, Never> = {
        let tapGesture = UITapGestureRecognizer()
        view.addGestureRecognizer(tapGesture)
        return tapGesture.tapPublisher.flatMap { _ in
            Just(())
        }.eraseToAnyPublisher()
    }()
    
    private lazy var logoTapPublisher: AnyPublisher<Void, Never> = {
        let tapGesture = UITapGestureRecognizer()
        logoView.addGestureRecognizer(tapGesture)
        return tapGesture.tapPublisher.flatMap { _ in
            Just(())
        }.eraseToAnyPublisher()
    }()
    
    // MARK: - INITIALISATION
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        layout()
        bind()
    }

    private func layout() {
        view.backgroundColor = ThemeColor.bg
        view.addSubview(vStackView)
        
        vStackView.snp.makeConstraints { make in
            make.top.equalTo(view.snp.topMargin).offset(16)
            make.bottom.equalTo(view.snp.bottomMargin).offset(-16)
            make.leading.equalTo(view.snp.leadingMargin).offset(16)
            make.trailing.equalTo(view.snp.trailingMargin).offset(-16)
        }
        logoView.snp.makeConstraints { make in
            make.height.equalTo(48)
        }
        resultView.snp.makeConstraints { make in
            make.height.equalTo(224)
        }
        billInputView.snp.makeConstraints { make in
            make.height.equalTo(56)
        }
        tipInputView.snp.makeConstraints { make in
            make.height.equalTo(56+56+15)
        }
        splitInputView.snp.makeConstraints { make in
            make.height.equalTo(56)
        }
    }
    
    private func bind() {
        let input = CalculatorVM.Input(
            billPublisher: billInputView.valuePublisher,
            tipPublisher: tipInputView.valuePublisher,
            splitPublisher: splitInputView.valuePublisher,
            viewPublisher: viewTapPublisher,
            logoViewPublisher: logoTapPublisher
        )
        
        let output = calculatorVM.transform(input: input)
        
        output.updateViewPublisher.sink { [unowned self] result in
            resultView.update(with: result)
        }.store(in: &cancellables)
        
        output.resetCalculatorPublisher.sink { [unowned self] result in
            resetForm()
        }.store(in: &cancellables)
        
        output.dismissKeyboardPublisher.sink { [unowned self] in
            view.endEditing(false)
        }.store(in: &cancellables)
    }
    
    private func resetForm() {
        billInputView.reset()
        tipInputView.reset()
        splitInputView.reset()
        
        UIView.animate(
            withDuration: 0.1,
            delay: 0,
            usingSpringWithDamping: 1.0,
            initialSpringVelocity: 0.5,
            options: .curveEaseInOut,
            animations: {
                self.logoView.transform = .init(scaleX: 1.3, y: 1.3)
            },
            completion: { _ in
                UIView.animate(withDuration: 0.1) {
                    self.logoView.transform = .identity
                }
            })
    }
}

