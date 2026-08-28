//
//  ContentView.swift
//  horizon Watch App
//
//  Created by Darren Batarina on 28/8/2026.
//

import SwiftUI

var userCalendar = Calendar.autoupdatingCurrent;

func formatDuration(time: TimeInterval) -> String {
    let totalMinutes = Int(time / 60)
    let hours = totalMinutes / 60
    let minutes = totalMinutes % 60
    
    if hours > 0 {
        if minutes > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(hours)h"
        }
    } else {
        return "\(minutes)m"
    }
}

struct ContentView: View {
    
    @Environment(DrinkStore.self) private var store;
    
    var body: some View {
        List {
            Text("\(Int(caffeine(drinks: store.drinks))) mg")
                .font(.title2)

            ForEach(store.drinks, id: \.id) { drink in
                HStack {
                    Text("\(Int(drink.mg)) mg")
                    Spacer()
                    Text(drink.time, style: .relative)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
    
}

#Preview {
    ContentView()
        .environment(DrinkStore(drinks: [
            Drink(id: UUID(), mg: 180.0, time: Date.now),
            Drink(id: UUID(), mg: 95.0, time: Date.now.addingTimeInterval(-7200)),
        ]))
}
