//
//  Drink.swift
//  horizon
//
//  Created by Darren Batarina on 28/8/2026.
//

import SwiftUI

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
