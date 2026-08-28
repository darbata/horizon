//
//  ContentView.swift
//  horizon Watch App
//
//  Created by Darren Batarina on 28/8/2026.
//

import SwiftUI
var userCalendar = Calendar.autoupdatingCurrent;

let halfLife: Double = 5.5;

struct Drink : Codable {
    var id: UUID
    var mg: Double
    var time: Date
}

func caffeine(drinks: [Drink]) -> Double {
    var total = 0.0;
    let now = Date();
    
    for drink in drinks {
        let hoursElapsed = now.timeIntervalSince(drink.time) / 3600;
        total += drink.mg * pow(0.5, hoursElapsed / halfLife);
    }
    
    return total;
}

func hoursUntilBelow(drinks: [Drink], threshold : Double) -> TimeInterval {
    let totalMg = caffeine(drinks: drinks);
    
    if totalMg <= 0 || threshold <= 0 {
        return 0;
    }
    
    let hours = halfLife * log(totalMg / threshold);
    
    return TimeInterval(hours);
}

func nextBedTime(after date: Date, bedTimeOffset: TimeInterval = 22 * 3600) -> Date {
    // Get the start of today
    let startOfToday = userCalendar.startOfDay(for: date)
    
    // Calculate today's bedtime
    let todayBedtime = startOfToday.addingTimeInterval(bedTimeOffset)
    
    // If today's bedtime hasn't passed yet, return it
    if todayBedtime > date {
        return todayBedtime
    } else {
        // Otherwise, return tomorrow's bedtime (add 24 hours)
        return todayBedtime.addingTimeInterval(24 * 3600)
    }
}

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

extension Drink {
    static let samples: [Drink] = [
        Drink(id: UUID(), mg: 95,  time: Date().addingTimeInterval(-1 * 3600)),
        Drink(id: UUID(), mg: 150, time: Date().addingTimeInterval(-4 * 3600)),
        Drink(id: UUID(), mg: 60,  time: Date().addingTimeInterval(-9 * 3600)),
    ]
}

struct ContentView: View {
    
    let drinks = Drink.samples
    
    var body: some View {
        List {
            Text("\(Int(caffeine(drinks: drinks))) mg")
                .font(.title2)

            ForEach(drinks, id: \.id) { drink in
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
}
