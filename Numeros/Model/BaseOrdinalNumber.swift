//
//  BaseOrdinalNumber.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

struct BaseOrdinalNumber: WordableNumber {
    let value: Int
    private let stem: String
    
    init(value: Int, stem: String) {
        self.value = value.clamped(to: .ordinals)
        self.stem = stem
    }

    func numberString(gender: GrammaticalGender, number: GrammaticalNumber) -> String {
        var indicator = gender == .masculine ? "º" : "ª"
        if number == .plural {
            indicator += "s"
        }
        return String(value) + indicator
    }

    func wordString(gender: GrammaticalGender, number: GrammaticalNumber) -> String {
        switch (gender, number) {
        case (.masculine, .singular):
            return stem + "o"
        case (.feminine, .singular):
            return stem + "a"
        case (.masculine, .plural):
            return stem + "os"
        case (.feminine, .plural):
            return stem + "as"
        }
    }
}
