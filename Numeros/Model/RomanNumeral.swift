//
//  RomanNumeral.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

/// [Roman Numerals](https://en.wikipedia.org/wiki/Roman_numerals)

enum RomanNumeral: String {
    case I, II, III, IV, V, VI, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII, XVIII, XIX, XX, XXI, XXII, XXIII
    
    var number: Int {
        switch self {
        case .I:
            return 1
        case .II:
            return 2
        case .III:
            return 3
        case .IV:
            return 4
        case .V:
            return 5
        case .VI:
            return 6
        case .VII:
            return 7
        case .VIII:
            return 8
        case .IX:
            return 9
        case .X:
            return 10
        case .XI:
            return 11
        case .XII:
            return 12
        case .XIII:
            return 13
        case .XIV:
            return 14
        case .XV:
            return 15
        case .XVI:
            return 16
        case .XVII:
            return 17
        case .XVIII:
            return 18
        case .XIX:
            return 19
        case .XX:
            return 20
        case .XXI:
            return 21
        case .XXII:
            return 22
        case .XXIII:
            return 23
        }
    }
}
