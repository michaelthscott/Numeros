//
//  CardinalNumber.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

struct CardinalNumber: CompositeWordableNumber {
    static let separator: String = " e "
    var baseNumbers: [any WordableNumber]
    
    func numberString(gender: GrammaticalGender, number: GrammaticalNumber) -> String {
        String(value)
    }
}
