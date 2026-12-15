//
//  EuroAmountTests.swift
//  NumerosTests
//
//  Created by Michael Scott on 04/11/2025.
//

import Testing
@testable import Numeros

@MainActor
struct EuroAmountTests {

    @Test func testValue() async throws {
        let amount = EuroAmount(euros: 1, cents: 99)
        #expect(amount.value == "1,99 €")
        #expect(amount.valueInWords == "um euro e noventa e nove cêntimos")
    }

}
