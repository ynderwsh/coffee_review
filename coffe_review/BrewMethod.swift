import SwiftUI

struct BrewMethod: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let defaultWeight: Double
    let defaultRatio: Double
    let minWeight: Double
    let maxWeight: Double
}

let brewMethods: [BrewMethod] = [
    BrewMethod(name: "V60", defaultWeight: 15, defaultRatio: 16, minWeight: 10, maxWeight: 35),
    BrewMethod(name: "OREA O1", defaultWeight: 12, defaultRatio: 15.5, minWeight: 10, maxWeight: 25),
    BrewMethod(name: "Origami", defaultWeight: 15, defaultRatio: 16, minWeight: 10, maxWeight: 30),
    BrewMethod(name: "Aeropress", defaultWeight: 14, defaultRatio: 14, minWeight: 10, maxWeight: 25),
    BrewMethod(name: "Hario Switch", defaultWeight: 15, defaultRatio: 16, minWeight: 12, maxWeight: 30),
    BrewMethod(name: "Clever Dripper", defaultWeight: 18, defaultRatio: 16, minWeight: 15, maxWeight: 35),
    BrewMethod(name: "Kalita Wave", defaultWeight: 15, defaultRatio: 16, minWeight: 12, maxWeight: 30),
    BrewMethod(name: "French Press", defaultWeight: 20, defaultRatio: 15, minWeight: 15, maxWeight: 60),
    BrewMethod(name: "Espresso", defaultWeight: 18, defaultRatio: 2, minWeight: 7, maxWeight: 24)
]
