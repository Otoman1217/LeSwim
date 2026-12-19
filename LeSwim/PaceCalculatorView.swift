import SwiftUI
import SwiftData

struct PaceMath {
    static func cssPer100(time200: Double, time400: Double) -> Double? {
        guard time400 > time200 else { return nil }
        let cssMetersPerSecond = 200 / (time400 - time200)
        return 100 / cssMetersPerSecond
    }
}


struct PaceCalculatorView: View {
    @Query(sort: \SwimSession.date, order: .reverse) private var sessions: [SwimSession]
    @State private var useLogPace = false
    @State private var time200 = ""
    @State private var time400 = ""
    @State private var reps = 8
    @State private var distance = 100
    @State private var rest = 15
    @State private var effort: Effort = .css

    private var pace: Double? {
        if useLogPace, let latest = sessions.first {
            return latest.pacePer100
        }
        guard let t200 = TimeFormat.seconds(from: time200),
              let t400 = TimeFormat.seconds(from: time400) else { return nil }
        return PaceMath.cssPer100(time200: t200, time400: t400)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Test results (m:ss)") {
                    TextField("200m time, e.g. 3:20", text: $time200)
                    TextField("400m time, e.g. 7:00", text: $time400)
                }
                if let latest = sessions.first {
                    Section {
                        Toggle("Use latest logged session pace", isOn: $useLogPace)
                        if useLogPace {
                            Text("\(TimeFormat.string(from: latest.pacePer100)) per 100m, from your \(latest.distance)m \(latest.stroke) swim on \(latest.date.formatted(date: .abbreviated, time: .omitted))")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                Section("Your CSS pace") {
                    if let pace {
                        Text("\(TimeFormat.string(from: pace)) per 100m")
                            .font(.title2.bold())
                    } else {
                        Text("Enter both times")
                            .foregroundStyle(.secondary)
                    }
                    
                }
                    if let pace {
                        Section("Set builder") {
                            Picker("Distance", selection: $distance) {
                                ForEach([25, 50, 100, 200], id: \.self) { Text("\($0)m").tag($0) }
                            }
                            Picker("Effort", selection: $effort) {
                                ForEach(Effort.allCases) { Text($0.rawValue).tag($0) }
                            }
                            .pickerStyle(.segmented)
                            Stepper("Reps: \(reps)", value: $reps, in: 1...30)
                            Stepper("Rest: \(rest)s", value: $rest, in: 0...60, step: 5)
                        }

                        Section("Your set: \(reps) x \(distance)m") {
                            let target = (pace + effort.offsetPer100) * Double(distance) / 100
                            LabeledContent("Target per rep", value: TimeFormat.string(from: target))
                            LabeledContent("Send-off", value: TimeFormat.string(from: target + Double(rest)))
                            LabeledContent("Total distance", value: "\(reps * distance)m")
                        }
                    }
            }
            .navigationTitle("Pace")
        }
    }
}

enum TimeFormat {
    static func seconds(from text: String) -> Double? {
        let parts = text.split(separator: ":").map(String.init)
        switch parts.count {
        case 1:
            return Double(parts[0])
        case 2:
            guard let m = Double(parts[0]), let s = Double(parts[1]) else { return nil }
            return m * 60 + s
        default:
            return nil
        }
    }

    static func string(from seconds: Double) -> String {
        let total = Int(seconds.rounded())
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}

enum Effort: String, CaseIterable, Identifiable {
    case easy = "Easy"
    case css = "CSS"
    case fast = "Fast"

    var id: String { rawValue }

    var offsetPer100: Double {
        switch self {
        case .easy: return 8
        case .css:  return 0
        case .fast: return -4
        }
    }
}
