//
//  GrammaticalGender.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

enum GrammaticalGender: String, CaseIterable, CustomStringConvertible {
    case masculine
    case feminine
    var description: String {
        rawValue.capitalized
    }
}
