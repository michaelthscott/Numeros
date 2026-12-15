//
//  BaseOrdinalNumberTests.swift
//  NumerosTests
//
//  Created by Michael Scott on 04/11/2025.
//

import Testing
@testable import Numeros

@MainActor
struct Test {

    @Test func testNumberString() async throws {
        let number = BaseOrdinalNumber(value: 1, stem: "primeir")
        #expect(number.numberString(gender: .masculine, number: .singular) == "1º")
        #expect(number.numberString(gender: .feminine, number: .singular) == "1ª")
        #expect(number.numberString(gender: .masculine, number: .plural) == "1ºs")
        #expect(number.numberString(gender: .feminine, number: .plural) == "1ªs")
    }

    @Test func testWordString() async throws {
        let number = BaseOrdinalNumber(value: 1, stem: "primeir")
        #expect(number.wordString(gender: .masculine, number: .singular) == "primeiro")
        #expect(number.wordString(gender: .feminine, number: .singular) == "primeira")
        #expect(number.wordString(gender: .masculine, number: .plural) == "primeiros")
        #expect(number.wordString(gender: .feminine, number: .plural) == "primeiras")
    }

}
