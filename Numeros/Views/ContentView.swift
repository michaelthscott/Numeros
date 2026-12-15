//
//  ContentView.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import SwiftUI

struct ContentView: View {
    enum Tabs {
        case numbers, time, euros, people, settings
    }
    
    @State private var selectedTab: Tabs = .numbers
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NumbersView().tabItem {
                Image(systemName: "1.square")
            }.tag(Tabs.numbers)
            TimeView().tabItem {
                Image(systemName: "clock")
            }.tag(Tabs.time)
            EurosView().tabItem {
                Image(systemName: "eurosign.square")
            }.tag(Tabs.euros)
            PeopleView().tabItem {
                Image(systemName: "crown")
            }.tag(Tabs.people)
            SettingsView().tabItem {
                Image(systemName: "gear")
            }.tag(Tabs.settings)
        }
    }
}

#Preview {
    ContentView()
        .environment(Settings())
        .environment(SpeakerService.shared)
        .environment(ListenerService.shared)
}
