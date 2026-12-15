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
        var indicator = gender == .masculine ? "º" : "ª"
        if number == .plural {
            indicator += "s"
        }
        return String(value) + indicator
    }
}
