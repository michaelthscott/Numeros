//
//  OrdinalNumberTests.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Testing
@testable import Numeros

@MainActor
struct OrdinalNumberTests {

    @Test func testNumberString() async throws {
        //TODO: Needs more base numbers.
        let number = OrdinalNumber(baseNumbers: [BaseOrdinalNumber(value: 1, stem: "primeir")])
        #expect(number.numberString(gender: .masculine, number: .singular) == "1º")
        #expect(number.numberString(gender: .feminine, number: .singular) == "1ª")
        #expect(number.numberString(gender: .masculine, number: .plural) == "1ºs")
        #expect(number.numberString(gender: .feminine, number: .plural) == "1ªs")
    }
}
