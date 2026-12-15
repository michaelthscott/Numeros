//
//  Settings.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation
import SwiftUI

enum InputMethod: Int, CaseIterable, CustomStringConvertible {
    case speech
    case text
    case none

    var description: String {
        switch self {
        case .speech:
            return "Speech"
        case .text:
            return "Text"
        case .none:
            return "None"
        }
    }
}

/// User preferences, persisted to UserDefaults.
///
/// `@AppStorage` can't be used inside an `@Observable` class, so each property is a stored
/// property (which Observation tracks) that is loaded in `init` and written back in `didSet`.
@Observable final class Settings {
    let defaultNumbersRange = 0...1000

    @ObservationIgnored private let defaults: UserDefaults

    var lowerBound: Int {
        didSet { defaults.set(lowerBound, forKey: Keys.lowerBound) }
    }

    var upperBound: Int {
        didSet { defaults.set(upperBound, forKey: Keys.upperBound) }
    }

    var numbersFontName: String {
        didSet { defaults.set(numbersFontName, forKey: Keys.numbersFontName) }
    }

    var wordsFontName: String {
        didSet { defaults.set(wordsFontName, forKey: Keys.wordsFontName) }
    }

    var numbersFontSize: Double {
        didSet { defaults.set(numbersFontSize, forKey: Keys.numbersFontSize) }
    }

    var wordsFontSize: Double {
        didSet { defaults.set(wordsFontSize, forKey: Keys.wordsFontSize) }
    }

    var hideWords: Bool {
        didSet { defaults.set(hideWords, forKey: Keys.hideWords) }
    }

    var inputMethod: InputMethod {
        didSet { defaults.set(inputMethod.rawValue, forKey: Keys.inputMethod) }
    }

    var score: Int {
        didSet { defaults.set(score, forKey: Keys.score) }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        // Without registered defaults, UserDefaults returns 0 for unset numeric keys.
        defaults.register(defaults: [
            Keys.lowerBound: defaultNumbersRange.lowerBound,
            Keys.upperBound: defaultNumbersRange.upperBound,
            Keys.numbersFontName: "Bodoni 72 Oldstyle",
            Keys.wordsFontName: "Bodoni 72 Smallcaps",
            Keys.numbersFontSize: 140.0,
            Keys.wordsFontSize: 24.0,
            Keys.inputMethod: InputMethod.none.rawValue
        ])
        lowerBound = defaults.integer(forKey: Keys.lowerBound)
        upperBound = defaults.integer(forKey: Keys.upperBound)
        numbersFontName = defaults.string(forKey: Keys.numbersFontName) ?? ""
        wordsFontName = defaults.string(forKey: Keys.wordsFontName) ?? ""
        numbersFontSize = defaults.double(forKey: Keys.numbersFontSize)
        wordsFontSize = defaults.double(forKey: Keys.wordsFontSize)
        hideWords = defaults.bool(forKey: Keys.hideWords)
        inputMethod = InputMethod(rawValue: defaults.integer(forKey: Keys.inputMethod)) ?? .none
        score = defaults.integer(forKey: Keys.score)
    }

    var numbersRange: ClosedRange<Int> {
        get {
            // Guard against a stored lower bound above the upper bound, which would trap.
            min(lowerBound, upperBound)...max(lowerBound, upperBound)
        }
        set {
            lowerBound = newValue.lowerBound
            upperBound = newValue.upperBound
        }
    }

    /// Scales with Dynamic Type. Falls back to the system font if the name isn't installed.
    var numbersFont: Font {
        .custom(numbersFontName, size: numbersFontSize, relativeTo: .largeTitle)
    }

    /// Scales with Dynamic Type. Falls back to the system font if the name isn't installed.
    var wordsFont: Font {
        .custom(wordsFontName, size: wordsFontSize, relativeTo: .body)
    }

    // The keys are unchanged from earlier versions, so existing saved settings are kept.
    private enum Keys {
        static let lowerBound = "lowerBound"
        static let upperBound = "upperBound"
        static let numbersFontName = "numbersFontName"
        static let wordsFontName = "wordsFontName"
        static let numbersFontSize = "numbersFontSize"
        static let wordsFontSize = "wordsFontSize"
        static let hideWords = "hideWords"
        static let inputMethod = "inputMethod"
        static let score = "score"
    }
}
