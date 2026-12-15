//
//  ListenerView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct ListenerView: View {
    @Environment(ListenerService.self) private var listener

    var body: some View {
        Button(action: {
            if listener.isListening {
                listener.stopListening()
            } else {
                listener.startListening()
            }
        }, label: {
            VStack {
                Image(systemName: listener.isListening ? "stop" : "ear")
                    .resizable()
                    .scaledToFit()
            }
        })
            .disabled(!listener.canListen)
    }
}

#Preview {
    ListenerView()
        .environment(ListenerService.shared)
}
