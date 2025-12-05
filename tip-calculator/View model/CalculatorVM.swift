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
    }
    
    struct Output {
        let updateViewPublisher: AnyPublisher<Result, Never>
    }
    
    private var cancellables = Set<AnyCancellable>()
    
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
        return Output(updateViewPublisher: updateViewPublisher)
    }
    
    private func getTypeTotal(bill: Double, tip: Tip) -> Double {
        let pourcent: Double = switch tip {
            case .custom(let value): Double(value)
            case .none: 0
            case .tenPourcent: 0.1
            case .fifteenPourcent: 0.15
            case .twentyPourcent: 0.2
        }
        return bill * pourcent
    }
}
 
