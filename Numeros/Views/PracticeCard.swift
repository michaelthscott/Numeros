//
//  PracticeCard.swift
//  Numeros
//
//  Created by Michael Scott on 15/12/2026.
//

import SwiftUI

/// The shared practice layout: a large prompt (digits, time, amount or name) and its answer in words below.
///
/// Tapping the prompt moves to a new one; tapping the answer reveals it (when words are hidden) and speaks it.
struct PracticeCard: View {
    let prompt: String
    let answer: String
    /// Advances to a new prompt and returns its answer, so the new answer can be spoken straight away.
    let next: () -> String

    @Environment(Settings.self) private var settings
    @Environment(SpeakerService.self) private var speaker
    @State private var showText = false

    var body: some View {
        VStack {
            Button {
                let newAnswer = next()
                showText = false
                if !settings.hideWords {
                    speaker.speak(newAnswer)
                }
            } label: {
                Text(prompt)
                    .font(settings.numbersFont)
                    // The prompt is very large and scales with Dynamic Type, so let long
                    // values like "1000,00 €" shrink to fit on one line instead of wrapping.
                    .lineLimit(1)
                    .minimumScaleFactor(0.3)
            }
            Spacer()
            Button {
                showText = true
                speaker.speak(answer)
            } label: {
                if showText || !settings.hideWords {
                    Text(answer)
                        .font(settings.wordsFont)
                } else {
                    Text("show_words")
                }
            }
        }
    }
}

#Preview {
    PracticeCard(prompt: "21", answer: "vinte e um", next: { "vinte e dois" })
        .environment(Settings())
        .environment(SpeakerService.shared)
}
