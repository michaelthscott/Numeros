//
//  ClampingTests.swift
//  NumerosTests
//
//  Created by Michael Scott on 04/11/2025.
//

import Testing
@testable import Numeros

@MainActor
struct ClampingTests {

    @Test func testClamped() async throws {
        #expect((-1).clamped(to: .cardinals) == 0)
        #expect(0.clamped(to: .cardinals) == 0)
        #expect(1000.clamped(to: .cardinals) == 1000)
        #expect(1001.clamped(to: .cardinals) == 1000)
    }

}
