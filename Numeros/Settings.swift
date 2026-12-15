//
//  Settings.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation
import UIKit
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

@Observable class Settings {
    let defaultNumbersRange = 0...1000

    init() {
        // Without registered defaults, UserDefaults returns 0 for unset numeric keys,
        // which collapsed the numbers range to 0...0 and the font sizes to 0.
        UserDefaults.standard.register(defaults: [
            "lowerBound": defaultNumbersRange.lowerBound,
            "upperBound": defaultNumbersRange.upperBound,
            "numbersFontSize": 140.0,
            "wordsFontSize": 24.0
        ])
    }

    // @AppStorage("numbersRange.lowerBound") var lowerBound: Int = 0

    var lowerBound: Int {
        get {
            access(keyPath: \.lowerBound)
            return UserDefaults.standard.integer(forKey: "lowerBound")
        }
        set {
            withMutation(keyPath: \.lowerBound) {
                UserDefaults.standard.setValue(newValue, forKey: "lowerBound")
            }
        }
    }
    
    // @AppStorage("numbersRange.upperBound") var upperBound: Int = 1000

    var upperBound: Int {
        get {
            access(keyPath: \.upperBound)
            return UserDefaults.standard.integer(forKey: "upperBound")
        }
        set {
            withMutation(keyPath: \.upperBound) {
                UserDefaults.standard.setValue(newValue, forKey: "upperBound")
            }
        }
    }

    // @AppStorage("numbersFontName") var numbersFontName: String = "Bodoni 72 Oldstyle"

    var numbersFontName: String {
        get {
            access(keyPath: \.numbersFontName)
            return UserDefaults.standard.string(forKey: "numbersFontName") ?? "Bodoni 72 Oldstyle"
        }
        set {
            withMutation(keyPath: \.numbersFontName) {
                UserDefaults.standard.setValue(newValue, forKey: "numbersFontName")
            }
        }
    }
    
    // @AppStorage("wordsFontName") var wordsFontName: String = "Bodoni 72 Smallcaps"

    var wordsFontName: String {
        get {
            access(keyPath: \.wordsFontName)
            return UserDefaults.standard.string(forKey: "wordsFontName") ?? "Bodoni 72 Smallcaps"
        }
        set {
            withMutation(keyPath: \.wordsFontName) {
                UserDefaults.standard.setValue(newValue, forKey: "wordsFontName")
            }
        }
    }

    // @AppStorage("numbersFontSize") var numbersFontSize: Double = 140.0

    var numbersFontSize: Double {
        get {
            access(keyPath: \.numbersFontSize)
            return UserDefaults.standard.double(forKey: "numbersFontSize")
        }
        set {
            withMutation(keyPath: \.numbersFontSize) {
                UserDefaults.standard.setValue(newValue, forKey: "numbersFontSize")
            }
        }
    }

    // @AppStorage("wordsFontSize") var wordsFontSize: Double = 24.0

    var wordsFontSize: Double {
        get {
            access(keyPath: \.wordsFontSize)
            return UserDefaults.standard.double(forKey: "wordsFontSize")
        }
        set {
            withMutation(keyPath: \.wordsFontSize) {
                UserDefaults.standard.setValue(newValue, forKey: "wordsFontSize")
            }
        }
    }

    // @AppStorage("hideWords") var hideWords: Bool = false

    var hideWords: Bool {
        get {
            access(keyPath: \.hideWords)
            return UserDefaults.standard.bool(forKey: "hideWords")
        }
        set {
            withMutation(keyPath: \.hideWords) {
                UserDefaults.standard.setValue(newValue, forKey: "hideWords")
            }
        }
    }

    // @AppStorage("inputMethod") var inputMethod: InputMethod = .none

    var inputMethod: InputMethod {
        get {
            access(keyPath: \.inputMethod)
            let rawValue = UserDefaults.standard.integer(forKey: "inputMethod")
            return InputMethod(rawValue: rawValue) ?? .none
        }
        set {
            withMutation(keyPath: \.inputMethod) {
                UserDefaults.standard.setValue(newValue.rawValue, forKey: "inputMethod")
            }
        }
    }

    // @AppStorage("score") var score: Int = 0

    var score: Int {
        get {
            access(keyPath: \.score)
            return UserDefaults.standard.integer(forKey: "score")
        }
        set {
            withMutation(keyPath: \.score) {
                UserDefaults.standard.setValue(newValue, forKey: "score")
            }
        }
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
    
    var numbersFont: UIFont {
        UIFont(name: numbersFontName, size: CGFloat(numbersFontSize))
            ?? .preferredFont(forTextStyle: .largeTitle)
    }

    var wordsFont: UIFont {
        UIFont(name: wordsFontName, size: CGFloat(wordsFontSize))
            ?? .preferredFont(forTextStyle: .body)
    }
}
