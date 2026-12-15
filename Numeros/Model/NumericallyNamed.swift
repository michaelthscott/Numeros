//
//  NumericallyNamed.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

protocol NumericallyNamed {
    var name: String { get }
    var ordinal: RomanNumeral { get }
    var gender: GrammaticalGender { get }
    var fullName: String { get }
    var fullNameInWords: String { get }
    var ordinalRomanNumeral: String { get }
    var ordinalWord: String { get }
}

extension NumericallyNamed {
    var fullName: String {
        "\(name) \(ordinalRomanNumeral)"
    }
    
    var fullNameInWords: String {
        "\(name) \(ordinalWord)"
    }
        
    var ordinalRomanNumeral: String {
        ordinal.rawValue
    }
    
    var ordinalWord: String {
        let ordinalNumber: OrdinalNumber = Numbers().ordinal(ordinal.number)
        return ordinalNumber.wordString(gender: gender, number: .singular).capitalized
    }
}
