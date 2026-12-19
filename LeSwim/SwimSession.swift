import Foundation
import SwiftData

@Model
class SwimSession {
    var date: Date
    var distance: Int          
    var durationSeconds: Double
    var stroke: String
    var effort: Int
    var notes: String

    init(date: Date, distance: Int, durationSeconds: Double,
         stroke: String, effort: Int, notes: String) {
        self.date = date
        self.distance = distance
        self.durationSeconds = durationSeconds
        self.stroke = stroke
        self.effort = effort
        self.notes = notes
    }

    var pacePer100: Double {
        durationSeconds / Double(distance) * 100
    }
}
