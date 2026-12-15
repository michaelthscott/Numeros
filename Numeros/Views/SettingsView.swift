//
//  SettingsView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct SettingsView: View {
    @Environment(Settings.self) var settings
    
    @State private var numbersRange: ClosedRange<Int> = 1...100
    @State private var inputMethod: InputMethod = .none
    @State private var hideWords: Bool = false

    var body: some View {
        Form {
            Section(header: Text(String(localized: "score"))) {
                HStack {
                    Spacer()
                    Text(String(describing: settings.score))
                }
            }
//            Section(header: Text(String(localized: "input_method"))) {
//                ValuePicker(label: String(localized: "input_method"),
//                            values: InputMethod.allCases,
//                            selection: $inputMethod,
//                            action: {})
//            }
//            Section(header: Text(String(localized: "text"))) {
//                Toggle(isOn: $hideWords) {
//                    Text(String(localized: "hide_words"))
//                }
//            }
//            Section(header: Text(String(localized: "numbers_range"))) {
//                ClosedRangeSlider(range: settings.defaultNumbersRange,
//                                  selection: $numbersRange)
//            }
//            Section(header: Text(String(localized: "numbers_font"))) {
//                FontPicker(name: settings.$numbersFontName,
//                           size: settings.$numbersFontSize,
//                           sizeRange: 100.0...200.0)
//            }
//            Section(header: Text(String(localized: "words_font"))) {
//                FontPicker(name: settings.$wordsFontName,
//                           size: settings.$wordsFontSize,
//                           sizeRange: 12.0...60.0)
//            }
        }
    }
}

#Preview {
    SettingsView()
        .environment(Settings())
}
