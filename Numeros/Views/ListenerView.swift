//
//  ListenerView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct ListenerView: View {
    @Environment(SpeechService.self) private var speechService

    var body: some View {
        Button(action: {
            if speechService.isListening {
                speechService.stopListening()
            } else {
                speechService.startListening()
            }
        }, label: {
            VStack {
                Image(systemName: speechService.isListening ? "stop" : "ear")
                    .resizable()
                    .scaledToFit()
            }
        })
            .disabled(!speechService.isSpeechRecognitionAuthorized)
    }
}

#Preview {
    ListenerView()
        .environment(SpeechService.shared)
}
