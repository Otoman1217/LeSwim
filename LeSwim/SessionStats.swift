import Foundation

struct SessionStats {
    let sessions: [SwimSession]

    var totalDistance: Int {
        sessions.reduce(0) { $0 + $1.distance }
    }

    var distanceThisMonth: Int {
        sessions
            .filter { Calendar.current.isDate($0.date, equalTo: Date(), toGranularity: .month) }
            .reduce(0) { $0 + $1.distance }
    }

    var longestSession: SwimSession? {
        sessions.max { $0.distance < $1.distance }
    }

    var bestPaceSession: SwimSession? {
        sessions
            .filter { $0.distance >= 200 }
            .min { $0.pacePer100 < $1.pacePer100 }
    }
}
