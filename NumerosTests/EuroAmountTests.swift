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

    @Test func testWordsForEdgeAmounts() async throws {
        #expect(EuroAmount(euros: 0, cents: 0).valueInWords == "zero euros")
        #expect(EuroAmount(euros: 0, cents: 1).valueInWords == "um cêntimo")
        #expect(EuroAmount(euros: 2, cents: 0).valueInWords == "dois euros")
        #expect(EuroAmount(euros: 1000, cents: 10).valueInWords == "mil euros e dez cêntimos")
    }

    @Test func testCentsAreExact() async throws {
        // 0.29 can't be represented exactly as a Double; Decimal keeps it exact.
        #expect(EuroAmount(euros: 0, cents: 29).value.hasPrefix("0,29"))
        #expect(EuroAmount(euros: 1000, cents: 0).value.hasPrefix("1000,00"))
    }

}
