//
//  BaseCardinalNumber.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

struct BaseCardinalNumber: WordableNumber {
    let value: Int
    private let words: [String]
    
    init(value: Int, words: [String]) {
        self.value = value.clamped(to: .cardinals)
        self.words = words
    }
    
    func numberString(gender: GrammaticalGender, number: GrammaticalNumber) -> String {
        String(value)
    }

    func wordString(gender: GrammaticalGender) -> String {
        guard words.count > 1 else { return words[0] }
        switch gender {
        case .masculine:
            return words[0]
        case .feminine:
            return words[1]
        }
    }
    
    func wordString(gender: GrammaticalGender, number: GrammaticalNumber) -> String {
        wordString(gender: gender)
    }
}
