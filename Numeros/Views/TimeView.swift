//
//  TimeView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct TimeView: View {
    @State private var time = Time.random()

    var body: some View {
        VStack {
            Spacer()
            PracticeCard(prompt: time.value, answer: time.valueInWords) {
                time = Time.random()
                return time.valueInWords
            }
            Spacer()
        }
        .padding([.leading, .trailing], 10)
    }
}

#Preview {
    TimeView()
        .environment(Settings())
        .environment(SpeakerService.shared)
}
