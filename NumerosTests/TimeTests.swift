//
//  TimeTests.swift
//  NumerosTests
//
//  Created by Michael Scott on 04/11/2025.
//

import Testing
@testable import Numeros

@MainActor
struct TimeTests {

    @Test func testValue() async throws {
        let time = Time(hours: 1, minutes: 1)
        #expect(time.value == "01:01")
        #expect(time.valueInWords == "uma hora e um minuto")
    }

    @Test func testMidnightAndMidday() async throws {
        #expect(Time(hours: 0, minutes: 0).valueInWords == "meia-noite")
        #expect(Time(hours: 0, minutes: 30).valueInWords == "meia-noite e meia")
        #expect(Time(hours: 0, minutes: 15).valueInWords == "meia-noite e quinze minutos")
        #expect(Time(hours: 12, minutes: 0).valueInWords == "meio-dia")
        #expect(Time(hours: 12, minutes: 30).valueInWords == "meio-dia e meia")
    }

    @Test func testWords() async throws {
        #expect(Time(hours: 0, minutes: 0).hoursWord == "horas")
        #expect(Time(hours: 0, minutes: 0).minutesWord == "minutos")
        #expect(Time(hours: 1, minutes: 2).hoursWord == "hora")
        #expect(Time(hours: 1, minutes: 2).minutesWord == "minutos")
        #expect(Time(hours: 2, minutes: 1).hoursWord == "horas")
        #expect(Time(hours: 2, minutes: 1).minutesWord == "minuto")
    }
}
