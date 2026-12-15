//
//  SettingsTests.swift
//  NumerosTests
//
//  Created by Michael Scott on 15/12/2026.
//

import Foundation
import Testing
@testable import Numeros

@MainActor
struct SettingsTests {
    /// A throwaway defaults suite so tests never touch the app's real settings.
    private func makeDefaults() -> UserDefaults {
        let name = "SettingsTests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: name)!
        defaults.removePersistentDomain(forName: name)
        return defaults
    }

    @Test func testDefaults() async throws {
        let settings = Settings(defaults: makeDefaults())
        #expect(settings.numbersRange == 0...1000)
        #expect(settings.numbersFontSize == 140)
        #expect(settings.wordsFontSize == 24)
        #expect(settings.hideWords == false)
        #expect(settings.inputMethod == .none)
    }

    @Test func testValuesPersist() async throws {
        let defaults = makeDefaults()
        let settings = Settings(defaults: defaults)
        settings.numbersRange = 10...20
        settings.hideWords = true
        settings.score = 7

        let reloaded = Settings(defaults: defaults)
        #expect(reloaded.numbersRange == 10...20)
        #expect(reloaded.hideWords == true)
        #expect(reloaded.score == 7)
    }

    @Test func testInvertedRangeDoesNotTrap() async throws {
        let settings = Settings(defaults: makeDefaults())
        settings.lowerBound = 50
        settings.upperBound = 5
        #expect(settings.numbersRange == 5...50)
    }
}
