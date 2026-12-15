//
//  ClosedRangeSlider.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct ClosedRangeSlider: View {
    
    struct Thumb: View {
        static let radius: CGFloat = 14.0
        var body: some View {
            Circle()
                .foregroundColor(Color.white)
                .shadow(color: Color.gray.opacity(0.5), radius: 5, x: 3, y: 3)
                .frame(width: Self.radius * 2, height: Self.radius * 2, alignment: .center)
        }
    }

    private let backgroundColor: Color = Color(UIColor.systemFill)
    private let selectionColor: Color = Color.accentColor
    private let range: ClosedRange<Int>
    @Binding var selection: ClosedRange<Int>
    @State private var scaleFactor: CGFloat = 1.0

    init(range: ClosedRange<Int>, selection: Binding<ClosedRange<Int>>) {
        self.range = range
        _selection = selection
    }
    
    var rangeWidth: CGFloat {
        CGFloat(range.upperBound - range.lowerBound)
    }
    
    var selectionWidth: CGFloat {
        CGFloat(selection.upperBound - selection.lowerBound)
    }
    
    var scaledSelectionWidth: CGFloat {
        selectionWidth * scaleFactor
    }
    
    var scaledSelectionStart: CGFloat {
        CGFloat(selection.lowerBound) * scaleFactor
    }
    
    var scaledSelectionCenter: CGFloat {
        CGFloat((selection.upperBound + selection.lowerBound) / 2)  * scaleFactor
    }
    
    var scaledSelectionEnd: CGFloat {
        CGFloat(selection.upperBound) * scaleFactor
    }
    
    var body: some View {
        VStack {
            GeometryReader { geometry in
                ZStack(alignment: .center) {
                    Rectangle()
                        .foregroundColor(backgroundColor)
                        .frame(width: geometry.size.width, height: 4.0)
                    Rectangle()
                        .foregroundColor(selectionColor)
                        .frame(width: scaledSelectionWidth, height: 4.0)
                        .position(x: scaledSelectionCenter, y: geometry.size.height/2.0)
                    Thumb()
                        .position(x: scaledSelectionStart, y: geometry.size.height/2.0)
                        .gesture(DragGesture()
                            .onChanged({ value in
                                let newValue = Int(value.location.x / scaleFactor)
                                if range.contains(newValue) && newValue < selection.upperBound {
                                    selection = newValue...selection.upperBound
                                }
                            })
                        )
                    Thumb()
                        .position(x: scaledSelectionEnd, y: geometry.size.height/2.0)
                        .gesture(DragGesture()
                            .onChanged({ value in
                                let newValue = Int(value.location.x / scaleFactor)
                                if range.contains(newValue) && newValue > selection.lowerBound {
                                    selection = selection.lowerBound...newValue
                                }
                            })
                        )
                }
                .onAppear() {
                    scaleFactor = geometry.size.width / rangeWidth
                }
                .onChange(of: geometry.size.width) {
                    scaleFactor = geometry.size.width / rangeWidth
                }
            }
            HStack {
                Spacer()
                Text("\(String(selection.lowerBound)) ... \(String(selection.upperBound))")
                Spacer()
            }
        }.padding(EdgeInsets(top: Thumb.radius, leading: Thumb.radius, bottom: 0, trailing: Thumb.radius))
    }
}

#Preview {
    @Previewable @State var range = 0...100
    @Previewable @State var selection = 0...100
    ClosedRangeSlider(range: range, selection: $selection)
}
