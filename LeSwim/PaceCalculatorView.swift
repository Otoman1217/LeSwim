import SwiftUI

struct PaceMath {
    static func cssPer100(time200: Double, time400: Double) -> Double? {
        guard time400 > time200 else { return nil }
        let cssMetersPerSecond = 200 / (time400 - time200)
        return 100 / cssMetersPerSecond
    }
}


struct PaceCalculatorView: View {
    @State private var time200 = ""
    @State private var time400 = ""

    private var pace: Double? {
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
                Section("Your CSS pace") {
                    if let pace {
                        Text("\(TimeFormat.string(from: pace)) per 100m")
                            .font(.title2.bold())
                    } else {
                        Text("Enter both times")
                            .foregroundStyle(.secondary)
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
