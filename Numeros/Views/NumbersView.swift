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
    @State private var words: String = ""
    @State private var grammaticalGender: GrammaticalGender = .masculine
    @State private var grammaticalNumber: GrammaticalNumber = .singular
    @State private var showText = false

    init() {
        self.words = number.wordString(gender: .masculine, number: .singular)
    }

    func updateNumberAndWords() {
        let range = settings.numbersRange
        number = numberService.randomNumber(of: numberType, in: Int(range.lowerBound)...Int(range.upperBound))
        updateWords()
    }
    
    func updateWords() {
        words = number.wordString(gender: grammaticalGender, number: grammaticalNumber)
    }
    
    var body: some View {
        VStack {
            Spacer()
            Button(action: {
                updateNumberAndWords()
                showText = false
                if !settings.hideWords {
                    SpeechService.shared.speak(words)
                }
            }) {
                Text(number.numberString(gender: grammaticalGender, number: grammaticalNumber))
                    .font(Font(settings.numbersFont))
            }
            Spacer()
            Button(action: {
                showText = true
                SpeechService.shared.speak(words)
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
                            action: updateWords)
            }
            ValuePicker(label: String(localized: "gender"),
                        values: GrammaticalGender.allCases,
                        selection: $grammaticalGender,
                        action: updateWords)
            ValuePicker(label: String(localized: "number_type"),
                        values: NumberType.allCases,
                        selection: $numberType,
                        action: updateNumberAndWords)
        }
        .padding([.leading, .trailing], 10)
    }
}

#Preview {
    NumbersView()
        .environment(Settings())
        .environment(SpeechService.shared)
}
