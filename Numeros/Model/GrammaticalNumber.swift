//
//  GrammaticalNumber.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

enum GrammaticalNumber: String, CaseIterable, CustomStringConvertible {
    case singular
    case plural
    var description: String {
        rawValue.capitalized
    }
}
