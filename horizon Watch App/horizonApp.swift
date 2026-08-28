//
//  horizonApp.swift
//  horizon Watch App
//
//  Created by Darren Batarina on 28/8/2026.
//

import SwiftUI

@main
struct horizon_Watch_AppApp: App {
    
    @State private var store = DrinkStore(drinks: [
        Drink(id: UUID(), mg: 180.0, time: Date.now),
        Drink(id: UUID(), mg: 95.0, time: Date.now.addingTimeInterval(-7200))  // 2 hours ago
    ])
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}
