//
//  EuroService.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

final class EuroService {
    static let shared = EuroService()
    
    func randomAmount() -> EuroAmount {
        EuroAmount(euros: Int.random(in: Clamp.euros.range), cents: Int.random(in: Clamp.cents.range))
    }
}
