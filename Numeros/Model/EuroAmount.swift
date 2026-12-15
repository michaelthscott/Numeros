//
//  EuroAmount.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

struct EuroAmount {
    private let euros: Int
    private let cents: Int
    
    init(euros: Int, cents: Int) {
        self.euros = euros.clamped(to: .euros)
        self.cents = cents.clamped(to: .cents)
    }

    static func random() -> EuroAmount {
        EuroAmount(euros: .random(in: Clamp.euros.range), cents: .random(in: Clamp.cents.range))
    }
    
    var value: String {
        let amount = NSNumber(value: Double(euros) + (Double(cents) / 100.00))
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "pt_PT")
        formatter.numberStyle = .currency
        guard let formatedString = formatter.string(from: amount) else {
            fatalError("Failed to format \(amount)")
        }
        return formatedString
    }
    
    var eurosWord: String {
        euros == 1 ? "euro" : "euros"
    }
    
    var centsWord: String {
        cents == 1 ? "cêntimo" : "cêntimos"
    }
    
    var valueInWords: String {
        let eurosCardinal: CardinalNumber = Numbers.cardinal(euros)
        let centsCardinal: CardinalNumber = Numbers.cardinal(cents)
        let eurosString: String = eurosCardinal.wordString(gender: .masculine, number: .singular)
        let centsString: String = centsCardinal.wordString(gender: .masculine, number: .singular)
        switch (euros, cents) {
        case (0, 0):
            return "\(eurosString) \(eurosWord) e \(centsString) \(centsWord)"
        case (0, _):
            return "\(centsString) \(centsWord)"
        case (_, 0):
            return "\(eurosString) \(eurosWord)"
        default:
            return "\(eurosString) \(eurosWord) e \(centsString) \(centsWord)"
        }
    }
}
