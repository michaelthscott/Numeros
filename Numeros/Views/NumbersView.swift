//
//  NumbersView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct NumbersView: View {
    private let numberService = NumberService.shared
    @Environment(Settings.self) private var settings
    @Environment(SpeechService.self) private var speechService
    @State private var numberType: NumberType = .cardinal
    @State private var number = NumberService.shared.randomNumber(of: .cardinal)
    @State private var grammaticalGender: GrammaticalGender = .masculine
    @State private var grammaticalNumber: GrammaticalNumber = .singular
    @State private var showText = false

    /// Derived from the current number and grammar selections, so it can never be stale.
    private var words: String {
        number.wordString(gender: grammaticalGender, number: grammaticalNumber)
    }

    func updateNumber() {
        number = numberService.randomNumber(of: numberType, in: settings.numbersRange)
    }

    var body: some View {
        VStack {
            Spacer()
            Button(action: {
                updateNumber()
                showText = false
                if !settings.hideWords {
                    speechService.speak(words)
                }
            }) {
                Text(number.numberString(gender: grammaticalGender, number: grammaticalNumber))
                    .font(Font(settings.numbersFont))
            }
            Spacer()
            Button(action: {
                showText = true
                speechService.speak(words)
            }, label: {
                if showText || !settings.hideWords {
                    Text(words)
                        .font(Font(settings.wordsFont))
                } else {
                    Text(String(localized: "show_words"))
                }
            })
            Text("\(speechService.formattedString)")
                .frame(width: 300, height: 50, alignment: .leading)
                .border(.black, width: 3)
                .padding()
            ListenerView()
                .padding(.all, 100.0)
            Spacer()
            if numberType == .ordinal {
                ValuePicker(label: String(localized: "number"),
                            values: GrammaticalNumber.allCases,
                            selection: $grammaticalNumber,
                            action: {})
            }
            ValuePicker(label: String(localized: "gender"),
                        values: GrammaticalGender.allCases,
                        selection: $grammaticalGender,
                        action: {})
            ValuePicker(label: String(localized: "number_type"),
                        values: NumberType.allCases,
                        selection: $numberType,
                        action: updateNumber)
        }
        .padding([.leading, .trailing], 10)
    }
}

#Preview {
    NumbersView()
        .environment(Settings())
        .environment(SpeechService.shared)
}
