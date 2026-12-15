//
//  PeopleView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct PeopleView: View {
    @State private var personType: PersonType = .monarch
    @State private var person = People.random(.monarch)

    var body: some View {
        VStack {
            Spacer()
            PracticeCard(prompt: person.fullName, answer: person.fullNameInWords) {
                person = People.random(personType)
                return person.fullNameInWords
            }
            Spacer()
            Picker(selection: $personType, label: Text(String(localized: "person_type"))) {
                Text(String(localized: "monarch")).tag(PersonType.monarch)
                Text(String(localized: "pope")).tag(PersonType.pope)
            }
            .pickerStyle(SegmentedPickerStyle())
            .onChange(of: personType) {
                person = People.random(personType)
            }
        }
        .padding([.leading, .trailing], 10)
    }
}

#Preview {
    PeopleView()
        .environment(Settings())
        .environment(SpeakerService.shared)
}
