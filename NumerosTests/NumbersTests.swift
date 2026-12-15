//
//  NumbersTests.swift
//  NumerosTests
//
//  Created by Michael Scott on 04/11/2025.
//

import Testing
@testable import Numeros

@MainActor
struct NumbersTests {
    var numbers: Numbers!

    init() {
        numbers = Numbers()
    }
    
    @Test func testRandomNumber() async throws {
        let cardinal = numbers.randomNumber(of: .cardinal)
        let ordinal = numbers.randomNumber(of: .ordinal)

        #expect(Clamp.cardinals.range.contains(cardinal.value))
        #expect(Clamp.ordinals.range.contains(ordinal.value))
    }

    @Test func testCardinal() async throws {
        #expect(numbers.cardinal(-1).value == 0)
        #expect(numbers.cardinal(0).value == 0)
        #expect(numbers.cardinal(1).value == 1)
        #expect(numbers.cardinal(1000).value == 1000)
        #expect(numbers.cardinal(1001).value == 1000)
    }
    
    @Test func testOrdinal() async throws {
        #expect(numbers.ordinal(-1).value == 1)
        #expect(numbers.ordinal(0).value == 1)
        #expect(numbers.ordinal(1).value == 1)
        #expect(numbers.ordinal(1000).value == 1000)
        #expect(numbers.ordinal(1001).value == 1000)
    }
}
