//
//  CalculatorVM.swift
//  tip-calculator
//
//  Created by Thomas AUDUREAU (EXT) on 14/06/2024.
//

import Foundation
import Combine

class CalculatorVM {
    
    struct Input {
        let billPublisher: AnyPublisher<Double, Never>
        let tipPublisher: AnyPublisher<Tip, Never>
        let splitPublisher: AnyPublisher<Int, Never>
        let viewPublisher: AnyPublisher<Void, Never>
        let logoViewPublisher: AnyPublisher<Void, Never>
    }
    
    struct Output {
        let updateViewPublisher: AnyPublisher<Result, Never>
        let dismissKeyboardPublisher: AnyPublisher<Void, Never>
        let resetCalculatorPublisher: AnyPublisher<Void, Never>
    }
    
    private var audioPlayService: AudioPlayerService
    private var cancellables = Set<AnyCancellable>()
    
    init(audioPlayService: AudioPlayerService = DefaultAudioPlayer()) {
        self.audioPlayService = audioPlayService
    }
    
    func transform(input: Input) -> Output {
        let updateViewPublisher: AnyPublisher<Result, Never> = Publishers.CombineLatest3(
            input.billPublisher,
            input.tipPublisher,
            input.splitPublisher)
            .flatMap { [unowned self] (bill, tip, split) in
                let totalTip: Double = getTypeTotal(bill: bill, tip: tip)
                let totalBill: Double = bill + totalTip
                let amountPerPerson: Double = totalBill / Double(split)
                
                let result = Result(amountPerPerson: amountPerPerson, totalBill: totalBill, totalTip: totalTip)
                
                return Just(result)
            }.eraseToAnyPublisher()
        
        let dismissKeyboardPublisher: AnyPublisher<Void, Never> = input.viewPublisher.eraseToAnyPublisher()
        
        let resultCalculatorPublisher: AnyPublisher<Void, Never> = input.logoViewPublisher.handleEvents(receiveOutput: { [unowned self] _ in
            audioPlayService.playSound()
        }).eraseToAnyPublisher()
        
        return Output(updateViewPublisher: updateViewPublisher, dismissKeyboardPublisher: dismissKeyboardPublisher, resetCalculatorPublisher: resultCalculatorPublisher)
    }
    
    private func getTypeTotal(bill: Double, tip: Tip) -> Double {
        switch tip {
        case .custom(let value):
            Double(value)
        case .none:
            0
        case .tenPourcent:
            0.1 * bill
        case .fifteenPourcent:
            0.15 * bill
        case .twentyPourcent:
            0.2 * bill
        }
    }
}
 
