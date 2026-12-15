//
//  ValuePicker.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct ValuePicker<T: Hashable & CustomStringConvertible>: View {
    var label: String
    var values: [T]
    @Binding var selection: T
    /// Called after the selection changes.
    var action: () -> Void = {}

    var body: some View {
        Picker(selection: $selection, label: Text(label)) {
            ForEach(values, id: \.self) {value in
                Text(value.description).tag(value)
            }
        }
        .pickerStyle(SegmentedPickerStyle())
        .onChange(of: selection) {
            action()
        }
    }
}

struct ValuePicker_Previews: PreviewProvider {
    enum SomeValues: String, CaseIterable, CustomStringConvertible {
        case one = "1"
        case two = "2"
        case three = "3"
        var description: String {
            rawValue
        }
    }

    static var previews: some View {
        ValuePicker(label: "Test",
                    values: SomeValues.allCases,
                    selection: .constant(.one),
                    action: {})
    }
}
