//
//  CompositeWordableNumber.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

protocol CompositeWordableNumber: WordableNumber {
    static var separator: String { get }
    var baseNumbers: [any WordableNumber] { get }
    var value: Int { get }
}

extension CompositeWordableNumber {
    var value: Int {
        baseNumbers.reduce(0) { result, base in
            result + base.value
        }
    }

    func wordString(gender: GrammaticalGender, number: GrammaticalNumber) -> String {
        baseNumbers.map() { $0.wordString(gender: gender, number: number) }.joined(separator: Self.separator)
    }
}
