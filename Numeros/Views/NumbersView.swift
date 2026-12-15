//
//  NumbersView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct NumbersView: View {
    @Environment(Settings.self) private var settings
    @Environment(ListenerService.self) private var listener
    @State private var numberType: NumberType = .cardinal
    @State private var number = Numbers.randomNumber(of: .cardinal)
    @State private var grammaticalGender: GrammaticalGender = .masculine
    @State private var grammaticalNumber: GrammaticalNumber = .singular

    /// Derived from the current number and grammar selections, so it can never be stale.
    private var words: String {
        number.wordString(gender: grammaticalGender, number: grammaticalNumber)
    }

    private func updateNumber() {
        number = Numbers.randomNumber(of: numberType, in: settings.numbersRange)
    }

    var body: some View {
        VStack {
            Spacer()
            PracticeCard(prompt: number.numberString(gender: grammaticalGender, number: grammaticalNumber),
                         answer: words) {
                updateNumber()
                return words
            }
            Text(listener.formattedString)
                .frame(width: 300, height: 50, alignment: .leading)
                .border(.black, width: 3)
                .padding()
            ListenerView()
                .padding(.all, 100.0)
            Spacer()
            if numberType == .ordinal {
                ValuePicker(label: String(localized: "number"),
                            values: GrammaticalNumber.allCases,
                            selection: $grammaticalNumber)
            }
            ValuePicker(label: String(localized: "gender"),
                        values: GrammaticalGender.allCases,
                        selection: $grammaticalGender)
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
        .environment(SpeakerService.shared)
        .environment(ListenerService.shared)
}
