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
        
        input.billPublisher.sink { bill in
            print("Bill: \(bill)")
        }.store(in: &cancellables)
        
        input.tipPublisher.sink { tip in
            print("Tip: \(tip)")
        }.store(in: &cancellables)
        
        input.splitPublisher.sink { split in
            print("Split: \(split)")
        }.store(in: &cancellables)
        
        let result = Result(
            amountPerPerson: 500,
            totalBill: 1000,
            totalTip: 50.0)
        return Output(updateViewPublisher: Just(result).eraseToAnyPublisher())
    }
}
 
