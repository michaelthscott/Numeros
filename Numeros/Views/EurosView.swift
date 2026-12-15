//
//  EurosView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct EurosView: View {
    @State private var amount = EuroAmount.random()

    var body: some View {
        VStack {
            Spacer()
            PracticeCard(prompt: amount.value, answer: amount.valueInWords) {
                amount = EuroAmount.random()
                return amount.valueInWords
            }
            Spacer()
        }
        .padding([.leading, .trailing], 10)
    }
}

#Preview {
    EurosView()
        .environment(Settings())
        .environment(SpeakerService.shared)
}
