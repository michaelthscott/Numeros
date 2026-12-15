//
//  Clamping.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

protocol Clamping {
    var range: ClosedRange<Int> { get }
}

enum Clamp: Clamping {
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
        return Swift.min(Swift.max(self, clamp.range.lowerBound), clamp.range.upperBound)
    }
}

extension ClosedRange where Bound == Int {
    func clamped(to clamp: Clamp) -> ClosedRange<Int> {
        return self.lowerBound.clamped(to: clamp)...self.upperBound.clamped(to: clamp)
    }
}
