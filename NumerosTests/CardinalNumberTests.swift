//
//  CardinalNumberTests.swift
//  NumerosTests
//
//  Created by Michael Scott on 04/11/2025.
//

import Testing
@testable import Numeros

@MainActor
struct CardinalNumberTests {

    @Test func testNumberString() async throws {
        //TODO: Needs more base numbers.
        let number = CardinalNumber(baseNumbers: [BaseCardinalNumber(value: 1, words: ["um", "uma"])])
        #expect(number.numberString(gender: .masculine, number: .singular) == "1")
        #expect(number.numberString(gender: .masculine, number: .plural) == "1")
        #expect(number.numberString(gender: .feminine, number: .singular) == "1")
    }

}
