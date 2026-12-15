//
//  PeopleView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct PeopleView: View {
    private let peopleService = PeopleService.shared
    @Environment(Settings.self) private var settings: Settings
    @Environment(SpeechService.self) private var speechService: SpeechService
    @State private var personType: PersonType = .monarch
    @State private var person = PeopleService.shared.randomPerson(.monarch)
    @State private var showText = false
    
    var body: some View {
        VStack {
            Spacer()
            Button(action: {
                person = peopleService.randomPerson(personType)
                showText = false
                if !settings.hideWords {
                    SpeechService.shared.speak(person.fullNameInWords)
                }
            }) {
                Text(person.fullName)
                    .font(Font(settings.numbersFont))
            }
            Spacer()
            Button(action: {
                showText = true
                SpeechService.shared.speak(person.fullNameInWords)
            }, label: {
                if showText || !settings.hideWords {
                    Text(person.fullNameInWords)
                        .font(Font(settings.wordsFont))
                } else {
                    Text(String(localized: "show_words"))
                }
            })
            Spacer()
            Picker(selection: $personType, label: Text(String(localized: "person_type"))) {
                Text(String(localized: "monarch")).tag(PersonType.monarch)
                Text(String(localized: "pope")).tag(PersonType.pope)
            }
            .pickerStyle(SegmentedPickerStyle())
            .onChange(of: personType) {
                person = peopleService.randomPerson(personType)
            }
        }
        .padding([.leading, .trailing], 10)
    }
}

#Preview {
    PeopleView()
        .environment(Settings())
        .environment(SpeechService.shared)
}
