//
//  BaseCardinalNumberTests.swift
//  NumerosTests
//
//  Created by Michael Scott on 04/11/2025.
//

import Testing
@testable import Numeros

@MainActor
struct BaseCardinalNumberTests {

    @Test func testNumberString() async throws {
        let number = BaseCardinalNumber(value: 1, words: ["um", "uma"])
        #expect(number.numberString(gender: .masculine, number: .singular) == "1")
        #expect(number.numberString(gender: .feminine, number: .singular) == "1")
        #expect(number.numberString(gender: .masculine, number: .plural) == "1")
        #expect(number.numberString(gender: .feminine, number: .plural) == "1")
    }

    @Test func testWordString() async throws {
        let number = BaseCardinalNumber(value: 1, words: ["um", "uma"])
        #expect(number.wordString(gender: .masculine) == "um")
        #expect(number.wordString(gender: .feminine) == "uma")
        #expect(number.wordString(gender: .masculine, number: .singular) == "um")
        #expect(number.wordString(gender: .feminine, number: .singular) == "uma")
        #expect(number.wordString(gender: .masculine, number: .plural) == "um")
        #expect(number.wordString(gender: .feminine, number: .plural) == "uma")
    }
}
