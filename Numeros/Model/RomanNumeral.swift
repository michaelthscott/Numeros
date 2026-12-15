//
//  RomanNumeral.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

/// [Roman Numerals](https://en.wikipedia.org/wiki/Roman_numerals)

enum RomanNumeral: String, CaseIterable {
    case I, II, III, IV, V, VI, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII, XVIII, XIX, XX, XXI, XXII, XXIII

    private static let symbolValues: [Character: Int] = ["I": 1, "V": 5, "X": 10]

    /// The numeral's value. A symbol written before a larger one is subtracted (IV = 4, IX = 9).
    var number: Int {
        let values = rawValue.compactMap { Self.symbolValues[$0] }
        var total = 0
        for (index, value) in values.enumerated() {
            let next = index + 1 < values.count ? values[index + 1] : 0
            total += value < next ? -value : value
        }
        return total
    }
}
