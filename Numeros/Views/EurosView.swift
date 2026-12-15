//
//  EurosView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI
import AVFoundation

struct EurosView: View {
    @Environment(Settings.self) private var settings
    @Environment(SpeechService.self) private var speechService
    @State private var amount =  EuroService.shared.randomAmount()
    @State private var showText = false

    var body: some View {
        VStack {
            Spacer()
            Button(action: {
                amount = EuroService.shared.randomAmount()
                showText = false
                if !settings.hideWords {
                    speechService.speak(amount.valueInWords)
                }
            }) {
                Text(amount.value)
                    .font(Font(settings.numbersFont))
            }
            Spacer()
            Button(action: {
                showText = true
                speechService.speak(amount.valueInWords)
            }, label: {
                if showText || !settings.hideWords {
                    Text(amount.valueInWords)
                        .font(Font(settings.wordsFont))
                } else {
                    Text(String(localized: "show_words"))
                }
            })
            Spacer()
        }
        .padding([.leading, .trailing], 10)
    }
}

#Preview {
    EurosView()
        .environment(Settings())
        .environment(SpeechService.shared)
}
