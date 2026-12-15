//
//  TimeService.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

final class TimeService {
    static let shared = TimeService()
    
    func randomTime() -> Time {
        Time(hours: Int.random(in: 0..<24), minutes: Int.random(in: 0..<60))
    }
}
