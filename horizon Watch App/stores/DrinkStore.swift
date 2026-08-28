//
//  DrinkStore.swift
//  horizon
//
//  Created by Darren Batarina on 28/8/2026.
//

import Foundation
import Observation

@Observable
final class DrinkStore {
    private(set) var drinks: [Drink];
    
    init(drinks: [Drink]) {
        self.drinks = drinks;
    }
    
    func add(drink: Drink) {
        drinks.append(drink)
    }
}
