//
//  NumberType.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

enum NumberType: String, CaseIterable, CustomStringConvertible {
    case cardinal
    case ordinal
    var description: String {
        rawValue.capitalized
    }
}
