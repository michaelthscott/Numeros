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

    @Test func testRandomNumber() async throws {
        let cardinal = Numbers.randomNumber(of: .cardinal)
        let ordinal = Numbers.randomNumber(of: .ordinal)

        #expect(Clamp.cardinals.range.contains(cardinal.value))
        #expect(Clamp.ordinals.range.contains(ordinal.value))
    }

    @Test func testRandomNumberInRange() async throws {
        for _ in 0..<50 {
            #expect((10...20).contains(Numbers.randomNumber(of: .cardinal, in: 10...20).value))
        }
    }

    @Test func testCardinal() async throws {
        #expect(Numbers.cardinal(-1).value == 0)
        #expect(Numbers.cardinal(0).value == 0)
        #expect(Numbers.cardinal(1).value == 1)
        #expect(Numbers.cardinal(1000).value == 1000)
        #expect(Numbers.cardinal(1001).value == 1000)
    }

    @Test func testCardinalWords() async throws {
        #expect(Numbers.cardinal(100).wordString(gender: .masculine, number: .singular) == "cem")
        #expect(Numbers.cardinal(101).wordString(gender: .masculine, number: .singular) == "cento e um")
        #expect(Numbers.cardinal(21).wordString(gender: .feminine, number: .singular) == "vinte e uma")
        #expect(Numbers.cardinal(200).wordString(gender: .feminine, number: .singular) == "duzentas")
        #expect(Numbers.cardinal(342).wordString(gender: .masculine, number: .singular) == "trezentos e quarenta e dois")
    }

    @Test func testOrdinal() async throws {
        #expect(Numbers.ordinal(-1).value == 1)
        #expect(Numbers.ordinal(0).value == 1)
        #expect(Numbers.ordinal(1).value == 1)
        #expect(Numbers.ordinal(1000).value == 1000)
        #expect(Numbers.ordinal(1001).value == 1000)
    }

    @Test func testOrdinalWords() async throws {
        #expect(Numbers.ordinal(11).wordString(gender: .masculine, number: .singular) == "décimo primeiro")
        #expect(Numbers.ordinal(23).wordString(gender: .feminine, number: .plural) == "vigésimas terceiras")
        #expect(Numbers.ordinal(23).numberString(gender: .feminine, number: .plural) == "23ªs")
    }
}

@MainActor
struct RomanNumeralTests {

    @Test func testNumbersAreSequential() async throws {
        for (index, numeral) in RomanNumeral.allCases.enumerated() {
            #expect(numeral.number == index + 1, "\(numeral.rawValue)")
        }
    }
}

@MainActor
struct PeopleTests {

    @Test func testWordNames() async throws {
        #expect(Pope(name: "João Paulo", ordinal: .II).fullNameInWords == "João Paulo Segundo")
        #expect(Monarch(name: "Maria", ordinal: .I, gender: .feminine).fullNameInWords == "Maria Primeira")
    }

    @Test func testRandomPeopleAreFromTheirLists() async throws {
        #expect(People.random(.pope) is Pope)
        #expect(People.random(.monarch) is Monarch)
    }
}

@MainActor
struct RandomValueTests {

    @Test func testRandomValuesAreInRange() async throws {
        for _ in 0..<50 {
            let time = Time.random()
            #expect(Clamp.hours.range.contains(time.hours))
            #expect(Clamp.minutes.range.contains(time.minutes))
            #expect(!EuroAmount.random().valueInWords.isEmpty)
        }
    }
}
