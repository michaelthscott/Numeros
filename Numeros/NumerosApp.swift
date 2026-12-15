//
//  NumerosApp.swift
//  Numeros
//
//  Created by Michael Scott on 15/12/2026.
//

import SwiftUI

@main
struct NumerosApp: App {
    @State private var settings = Settings()
    @State private var speaker = SpeakerService.shared
    @State private var listener = ListenerService.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .environment(settings)
        .environment(speaker)
        .environment(listener)
    }
}
