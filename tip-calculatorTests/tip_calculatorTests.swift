//
//  tip_calculatorTests.swift
//  tip-calculatorTests
//
//  Created by Thomas AUDUREAU (EXT) on 17/10/2023.
//

import XCTest
import Combine
@testable import tip_calculator

final class tip_calculatorTests: XCTestCase {
    
    private var sut: CalculatorVM!
    private var cancellables: Set<AnyCancellable>!
    
    private let logoTapSubject = PassthroughSubject<Void, Never>()
    private let mockedAudioService = MockedAudioService()

    override func setUp() {
        sut = .init(audioPlayService: mockedAudioService)
        cancellables = .init()
        super.setUp()
    }
    
    override func tearDown() {
        super.tearDown()
        sut = nil
    }
    
    func testResultWithoutTipFor1Person() {
        //given
        let bill: Double = 100.0
        let tip: Tip = .none
        let split: Int = 1
        
        //when
        let output = sut.transform(input: buildInput(bill: bill, tip: tip, split: split))
        
        //then
        output.updateViewPublisher.sink { result in
            XCTAssertEqual(result.amountPerPerson, 100.0)
            XCTAssertEqual(result.totalBill, 100.0)
            XCTAssertEqual(result.totalTip, 0)
        }.store(in: &cancellables)
    }
    
    func testResultWithoutTipFor2Person() {
        //given
        let bill: Double = 100.0
        let tip: Tip = .none
        let split: Int = 2
        
        //when
        let output = sut.transform(input: buildInput(bill: bill, tip: tip, split: split))
        
        //then
        output.updateViewPublisher.sink { result in
            XCTAssertEqual(result.amountPerPerson, 50)
            XCTAssertEqual(result.totalBill, 100.0)
            XCTAssertEqual(result.totalTip, 0)
        }.store(in: &cancellables)
    }
    
    func testResultWith10PercentTipFor2Person() {
        //given
        let bill: Double = 100.0
        let tip: Tip = .tenPourcent
        let split: Int = 2
        
        //when
        let output = sut.transform(input: buildInput(bill: bill, tip: tip, split: split))
        
        //then
        output.updateViewPublisher.sink { result in
            XCTAssertEqual(result.amountPerPerson, 55)
            XCTAssertEqual(result.totalBill, 110.0)
            XCTAssertEqual(result.totalTip, 10)
        }.store(in: &cancellables)
    }
    
    func testResultWithcustomTipFor4Person() {
        //given
        let bill: Double = 100.0
        let tip: Tip = .custom(56)
        let split: Int = 4
        
        //when
        let output = sut.transform(input: buildInput(bill: bill, tip: tip, split: split))
        
        //then
        output.updateViewPublisher.sink { result in
            XCTAssertEqual(result.amountPerPerson, 39)
            XCTAssertEqual(result.totalBill, 156)
            XCTAssertEqual(result.totalTip, 56)
        }.store(in: &cancellables)
    }
    
    func testSoundPlayedAndCalculatorResetOnLogoViewTap() {
        //given
        let input = buildInput(bill: 100.0, tip: .custom(56), split: 4)
        let output = sut.transform(input: input)
        let expectation1 = XCTestExpectation(description: "reset calculator called")
        let expectation2 = mockedAudioService.expectation
        
        //then
        output.resetCalculatorPublisher.sink {
            expectation1.fulfill()
        }.store(in: &cancellables)
        
        //when
        logoTapSubject.send(())
        wait(for: [expectation1, expectation2], timeout: 1.0)
    }
    
    func calculatorSettingsResetOnLogoViewTap() {
        //given
        let input = buildInput(bill: 100.0, tip: .custom(56), split: 4)
        let output = sut.transform(input: input)
        
        //when
        logoTapSubject.send(())
        
        //then
        output.updateViewPublisher.sink { result in
            XCTAssertEqual(result.amountPerPerson, 0)
            XCTAssertEqual(result.totalBill, 0)
            XCTAssertEqual(result.totalTip, 0)
        }.store(in: &cancellables)
    }
    
    private func buildInput(bill: Double, tip: Tip, split: Int) -> CalculatorVM.Input {
        .init(
            billPublisher: Just(bill).eraseToAnyPublisher(),
            tipPublisher: Just(tip).eraseToAnyPublisher(),
            splitPublisher: Just(split).eraseToAnyPublisher(),
            viewPublisher: Just(()).eraseToAnyPublisher(),
            logoViewPublisher: logoTapSubject.eraseToAnyPublisher())
    }
}

class MockedAudioService: AudioPlayerService {
    var expectation = XCTestExpectation(description: "Playsound is called")
    func playSound() {
        expectation.fulfill()
    }
}
