//
//  WordableNumber.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

protocol WordableNumber {
    var value: Int { get }
    func numberString(gender: GrammaticalGender, number: GrammaticalNumber) -> String
    func wordString(gender: GrammaticalGender, number: GrammaticalNumber) -> String
}
