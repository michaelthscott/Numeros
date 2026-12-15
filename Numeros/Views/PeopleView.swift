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
            Picker(selection: $personType, label: Text("person_type")) {
                Text("monarch").tag(PersonType.monarch)
                Text("pope").tag(PersonType.pope)
            }
            .pickerStyle(.segmented)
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
