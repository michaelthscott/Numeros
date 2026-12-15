//
//  Clamping.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

/// The supported range for each kind of value the app generates.
enum Clamp {
    case cardinals
    case ordinals
    case euros
    case cents
    case hours
    case minutes
    
    var range: ClosedRange<Int> {
        switch self {
        case .cardinals:
            return 0...1000
        case .ordinals:
            return 1...1000
        case .euros:
            return 0...1000
        case .cents:
            return 0...99
        case .hours:
            return 0...23
        case .minutes:
            return 0...59
        }
    }
}

extension Int {
    func clamped(to clamp: Clamp) -> Int {
        Swift.min(Swift.max(self, clamp.range.lowerBound), clamp.range.upperBound)
    }
}

extension ClosedRange where Bound == Int {
    func clamped(to clamp: Clamp) -> ClosedRange<Int> {
        lowerBound.clamped(to: clamp)...upperBound.clamped(to: clamp)
    }
}
