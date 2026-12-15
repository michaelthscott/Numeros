//
//  TimeView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct TimeView: View {
    private let timeService = TimeService.shared
    @Environment(Settings.self) private var settings
    @Environment(SpeechService.self) private var speechService
    @State private var time = TimeService.shared.randomTime()
    @State private var showText = false

    var body: some View {
        VStack {
            Spacer()
            Button(action: {
                time = timeService.randomTime()
                showText = false
                if !settings.hideWords {
                    speechService.speak(time.valueInWords)
                }
            }) {
                Text(time.value)
                    .font(Font(settings.numbersFont))
            }
            Spacer()
            Button(action: {
                showText = true
                speechService.speak(time.valueInWords)
            }, label: {
                if showText || !settings.hideWords {
                    Text(time.valueInWords)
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
    TimeView()
        .environment(Settings())
        .environment(SpeechService.shared)
}
