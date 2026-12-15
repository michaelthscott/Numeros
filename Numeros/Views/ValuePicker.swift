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
        .pickerStyle(.segmented)
        .onChange(of: selection) {
            action()
        }
    }
}

private enum PreviewValues: String, CaseIterable, CustomStringConvertible {
    case one = "1"
    case two = "2"
    case three = "3"
    var description: String {
        rawValue
    }
}

#Preview {
    @Previewable @State var selection = PreviewValues.one
    ValuePicker(label: "Test",
                values: PreviewValues.allCases,
                selection: $selection)
}
