//
//  OrdinalNumber.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

struct OrdinalNumber: CompositeWordableNumber {
    static let separator: String = " "
    var baseNumbers: [any WordableNumber]
    
    func numberString(gender: GrammaticalGender, number: GrammaticalNumber) -> String {
        String(value) + Self.indicator(gender: gender, number: number)
    }

    /// The ordinal indicator written after the digits: º, ª, ºs or ªs.
    static func indicator(gender: GrammaticalGender, number: GrammaticalNumber) -> String {
        let indicator = gender == .masculine ? "º" : "ª"
        return number == .plural ? indicator + "s" : indicator
    }
}
