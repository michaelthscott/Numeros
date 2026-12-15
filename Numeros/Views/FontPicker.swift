//
//  FontPicker.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct FontPicker: View {
    @Binding var name: String
    @Binding var size: Double
    @State private var sizeValue: Double
    private let sizeRange: ClosedRange<Double>
    
    init(name: Binding<String>, size: Binding<Double>, sizeRange: ClosedRange<Double>) {
        _name = name
        _size = size
        self.sizeRange = sizeRange
        // Start the slider at the current size (clamped to the range), not at the range's midpoint.
        _sizeValue = State(initialValue: min(max(size.wrappedValue, sizeRange.lowerBound), sizeRange.upperBound))
    }
    
    var body: some View {
        VStack {
            Picker("Name", selection: $name) {
                ForEach(UIFont.familyNames, id: \.self) { name in
                    Text(name)
                }
            }
            Slider(value: $sizeValue, in: sizeRange, step: 1.0) { isEditing in
                if !isEditing {
                    size = sizeValue
                }
            }
            Text(verbatim: "\(Int(sizeValue))")
        }
    }
}

#Preview {
    FontPicker(name: .constant("Name"),
               size: .constant(24.0),
               sizeRange: 24.0...200.0)
}
