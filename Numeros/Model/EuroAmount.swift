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
    
    private static let currencyStyle = Decimal.FormatStyle.Currency(code: "EUR")
        .locale(Locale(identifier: "pt_PT"))

    /// The amount in Portuguese currency format, e.g. "1,99 €".
    var value: String {
        // Decimal avoids binary floating-point rounding of the cents.
        (Decimal(euros) + Decimal(cents) / 100).formatted(Self.currencyStyle)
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
        case (_, 0):
            // Includes zero: "zero euros".
            return "\(eurosString) \(eurosWord)"
        case (0, _):
            return "\(centsString) \(centsWord)"
        default:
            return "\(eurosString) \(eurosWord) e \(centsString) \(centsWord)"
        }
    }
}
