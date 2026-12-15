//
//  ClosedRangeSlider.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

/// A slider with two thumbs for choosing a sub-range of `range`.
struct ClosedRangeSlider: View {

    struct Thumb: View {
        static let radius: CGFloat = 14.0
        var body: some View {
            Circle()
                .foregroundStyle(.white)
                .shadow(color: .gray.opacity(0.5), radius: 5, x: 3, y: 3)
                .frame(width: Self.radius * 2, height: Self.radius * 2, alignment: .center)
        }
    }

    private static let trackSpace = "ClosedRangeSlider.track"
    private let backgroundColor = Color(uiColor: .systemFill)
    private let selectionColor = Color.accentColor
    private let range: ClosedRange<Int>
    @Binding var selection: ClosedRange<Int>

    init(range: ClosedRange<Int>, selection: Binding<ClosedRange<Int>>) {
        self.range = range
        _selection = selection
    }

    var body: some View {
        VStack {
            GeometryReader { geometry in
                let width = geometry.size.width
                let midY = geometry.size.height / 2
                let lowerX = xPosition(of: selection.lowerBound, width: width)
                let upperX = xPosition(of: selection.upperBound, width: width)
                ZStack {
                    Rectangle()
                        .foregroundStyle(backgroundColor)
                        .frame(width: width, height: 4)
                        .position(x: width / 2, y: midY)
                    Rectangle()
                        .foregroundStyle(selectionColor)
                        .frame(width: upperX - lowerX, height: 4)
                        .position(x: (lowerX + upperX) / 2, y: midY)
                    Thumb()
                        .position(x: lowerX, y: midY)
                        .gesture(dragGesture(width: width) { newValue in
                            if newValue < selection.upperBound {
                                selection = newValue...selection.upperBound
                            }
                        })
                    Thumb()
                        .position(x: upperX, y: midY)
                        .gesture(dragGesture(width: width) { newValue in
                            if newValue > selection.lowerBound {
                                selection = selection.lowerBound...newValue
                            }
                        })
                }
                .coordinateSpace(.named(Self.trackSpace))
            }
            Text(verbatim: "\(selection.lowerBound) ... \(selection.upperBound)")
        }
        .padding(EdgeInsets(top: Thumb.radius, leading: Thumb.radius, bottom: 0, trailing: Thumb.radius))
    }

    /// The x position of `value` along a track of the given width, offset by the range's lower bound.
    private func xPosition(of value: Int, width: CGFloat) -> CGFloat {
        let span = CGFloat(max(range.upperBound - range.lowerBound, 1))
        return CGFloat(value - range.lowerBound) / span * width
    }

    /// Measures the drag in the track's coordinate space (not the thumb's), converts it to a
    /// value clamped to `range`, and passes it to `update`.
    private func dragGesture(width: CGFloat, update: @escaping (Int) -> Void) -> some Gesture {
        DragGesture(coordinateSpace: .named(Self.trackSpace))
            .onChanged { drag in
                guard width > 0 else { return }
                let fraction = min(max(drag.location.x / width, 0), 1)
                let span = Double(range.upperBound - range.lowerBound)
                update(range.lowerBound + Int((fraction * span).rounded()))
            }
    }
}

#Preview {
    @Previewable @State var selection = 10...90
    ClosedRangeSlider(range: 0...100, selection: $selection)
}
