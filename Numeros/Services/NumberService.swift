//
//  NumberService.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

// https://www.fluentin3months.com/numbers-in-portuguese/

final class NumberService {
    static let shared = NumberService()
    
    let baseCardinals: [Int: BaseCardinalNumber] = [
        0: BaseCardinalNumber(value: 0, words: ["zero"]),
        1: BaseCardinalNumber(value: 1, words: ["um", "uma"]),
        2: BaseCardinalNumber(value: 2, words: ["dois", "duas"]),
        3: BaseCardinalNumber(value: 3, words: ["três"]),
        4: BaseCardinalNumber(value: 4, words: ["quatro"]),
        5: BaseCardinalNumber(value: 5, words: ["cinco"]),
        6: BaseCardinalNumber(value: 6, words: ["seis"]),
        7: BaseCardinalNumber(value: 7, words: ["sete"]),
        8: BaseCardinalNumber(value: 8, words: ["oito"]),
        9: BaseCardinalNumber(value: 9, words: ["nove"]),
        10: BaseCardinalNumber(value: 10, words: ["dez"]),
        11: BaseCardinalNumber(value: 11, words: ["onze"]),
        12: BaseCardinalNumber(value: 12, words: ["doze"]),
        13: BaseCardinalNumber(value: 13, words: ["treze"]),
        14: BaseCardinalNumber(value: 14, words: ["catorze"]),
        15: BaseCardinalNumber(value: 15, words: ["quinze"]),
        16: BaseCardinalNumber(value: 16, words: ["dezasseis"]),
        17: BaseCardinalNumber(value: 17, words: ["dezassete"]),
        18: BaseCardinalNumber(value: 18, words: ["dezoito"]),
        19: BaseCardinalNumber(value: 19, words: ["dezanove"]),
        20: BaseCardinalNumber(value: 20, words: ["vinte"]),
        30: BaseCardinalNumber(value: 30, words: ["trinta"]),
        40: BaseCardinalNumber(value: 40, words: ["quarenta"]),
        50: BaseCardinalNumber(value: 50, words: ["cinquenta"]),
        60: BaseCardinalNumber(value: 60, words: ["sessenta"]),
        70: BaseCardinalNumber(value: 70, words: ["setenta"]),
        80: BaseCardinalNumber(value: 80, words: ["oitenta"]),
        90: BaseCardinalNumber(value: 90, words: ["noventa"]),
        100: BaseCardinalNumber(value: 100, words: ["cento"]),
        200: BaseCardinalNumber(value: 200, words: ["duzentos", "duzentas"]),
        300: BaseCardinalNumber(value: 300, words: ["trezentos", "trezentas"]),
        400: BaseCardinalNumber(value: 400, words: ["quatrocentos", "quatrocentas"]),
        500: BaseCardinalNumber(value: 500, words: ["quinhentos", "quinhentas"]),
        600: BaseCardinalNumber(value: 600, words: ["seiscentos", "seiscentas"]),
        700: BaseCardinalNumber(value: 700, words: ["setecentos", "setecentas"]),
        800: BaseCardinalNumber(value: 800, words: ["oitocentos", "oitocentas"]),
        900: BaseCardinalNumber(value: 900, words: ["novecentos", "novecentas"]),
        1000: BaseCardinalNumber(value: 1000, words: ["mil"])
    ]
    
    let baseOrdinals: [Int: BaseOrdinalNumber] = [
        1: BaseOrdinalNumber(value: 1, stem: "primeir"),
        2: BaseOrdinalNumber(value: 2, stem: "segund"),
        3: BaseOrdinalNumber(value: 3, stem: "terceir"),
        4: BaseOrdinalNumber(value: 4, stem: "quart"),
        5: BaseOrdinalNumber(value: 5, stem: "quint"),
        6: BaseOrdinalNumber(value: 6, stem: "sext"),
        7: BaseOrdinalNumber(value: 7, stem: "sétim"),
        8: BaseOrdinalNumber(value: 8, stem: "oitav"),
        9: BaseOrdinalNumber(value: 9, stem: "non"),
        10: BaseOrdinalNumber(value: 10, stem: "décim"),
        20: BaseOrdinalNumber(value: 20, stem: "vigésim"),
        30: BaseOrdinalNumber(value: 30, stem: "trigésim"),
        40: BaseOrdinalNumber(value: 40, stem: "quadragésim"),
        50: BaseOrdinalNumber(value: 50, stem: "quinquagésim"),
        60: BaseOrdinalNumber(value: 60, stem: "sexagésim"),
        70: BaseOrdinalNumber(value: 70, stem: "septuagésim"),
        80: BaseOrdinalNumber(value: 80, stem: "octogésim"),
        90: BaseOrdinalNumber(value: 90, stem: "nonagésim"),
        100: BaseOrdinalNumber(value: 100, stem: "centésim"),
        200: BaseOrdinalNumber(value: 200, stem: "ducentésim"),
        300: BaseOrdinalNumber(value: 300, stem: "trecentésim"),
        400: BaseOrdinalNumber(value: 400, stem: "quadringentésim"),
        500: BaseOrdinalNumber(value: 500, stem: "quingentésim"),
        600: BaseOrdinalNumber(value: 600, stem: "sexcentésim"),
        700: BaseOrdinalNumber(value: 700, stem: "setingentésim"),
        800: BaseOrdinalNumber(value: 800, stem: "octingentésim"),
        900: BaseOrdinalNumber(value: 900, stem: "nongentésim"),
        1000: BaseOrdinalNumber(value: 1000, stem: "milésim")
    ]
    
    // 1,000,000 - um milhão
    // 2,000,000 - dois milhões
    // 1,234 – mil duzentos e quatro
    // 2,058 – dois mil cincuenta e oito
    // 1,200 – mil e duzentos
    // 2,400 – dois mil e quatrocentos
    // 2,004 – dois mil e quatro
    // 5,009 – cinco mil e nove
    
    func cardinal(_ baseIndex: Int) -> CardinalNumber {
        switch baseIndex {
        case 100:
            return CardinalNumber(baseNumbers: [BaseCardinalNumber(value: 100, words: ["cem"])])
        default:
            return _cardinal(baseIndex)
        }
    }
    
    func _cardinal(_ baseIndex: Int) -> CardinalNumber {
        let baseIndex = baseIndex.clamped(to: .cardinals)
        switch baseIndex {
        case 0...20, 30, 40, 50, 60, 70, 80, 90, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000:
            guard let base = baseCardinals[baseIndex] else { fatalError("Failed to find base cardinal at \(baseIndex)") }
            return CardinalNumber(baseNumbers: [base])
        case 21...29, 31...39, 41...49, 51...59, 61...69, 71...79, 81...89, 91...99:
            return CardinalNumber(baseNumbers: [
                _cardinal(baseIndex - baseIndex % 10),
                _cardinal(baseIndex % 10)
            ])
        case 101...199, 201...299, 301...399, 401...499, 501...599, 601...699, 701...799, 801...899, 901...999:
            return CardinalNumber(baseNumbers: [
                _cardinal(baseIndex - baseIndex % 100),
                _cardinal(baseIndex % 100)
            ])
        default:
            fatalError("Cardinal number \(baseIndex) outside range \(Clamp.cardinals.range)")
        }
    }

    func ordinal(_ baseIndex: Int) -> OrdinalNumber {
        let baseIndex = baseIndex.clamped(to: .ordinals)
        switch baseIndex {
        case 1...10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000:
            guard let base = baseOrdinals[baseIndex] else { fatalError("Failed to find base ordinal at \(baseIndex)") }
            return OrdinalNumber(baseNumbers: [base])
        case 11...19, 21...29, 31...39, 41...49, 51...59, 61...69, 71...79, 81...89, 91...99:
            return OrdinalNumber(baseNumbers: [
                ordinal(baseIndex - baseIndex % 10),
                ordinal(baseIndex % 10)
            ])
        case 101...199, 201...299, 301...399, 401...499, 501...599, 601...699, 701...799, 801...899, 901...999:
            return OrdinalNumber(baseNumbers: [
                ordinal(baseIndex - baseIndex % 100),
                ordinal(baseIndex % 100)
            ])
        default:
            fatalError("Ordinal number \(baseIndex) outside range \(Clamp.ordinals.range)")
        }
    }
    
    func randomNumber(of type: NumberType) -> WordableNumber {
        switch type {
        case .ordinal:
            return ordinal(Int.random(in: Clamp.ordinals.range))
        case .cardinal:
            return cardinal(Int.random(in: Clamp.cardinals.range))
        }
    }
    
    func randomNumber(of type: NumberType, in range: ClosedRange<Int>) -> WordableNumber {
        switch type {
        case .ordinal:
            return ordinal(Int.random(in: range.clamped(to: .ordinals)))
        case .cardinal:
            return cardinal(Int.random(in: range.clamped(to: .cardinals)))
        }
    }}
