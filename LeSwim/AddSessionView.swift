import SwiftUI
import SwiftData

struct AddSessionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    private let session: SwimSession?   // nil = adding, non-nil = editing

    @State private var date: Date
    @State private var distance: Int
    @State private var timeText: String
    @State private var stroke: String
    @State private var effort: Int
    @State private var notes: String

    private let strokes = ["Freestyle", "Backstroke", "Breaststroke", "Butterfly", "Mixed"]

    init(session: SwimSession? = nil) {
        self.session = session
        _date = State(initialValue: session?.date ?? Date())
        _distance = State(initialValue: session?.distance ?? 1000)
        _timeText = State(initialValue: session.map { TimeFormat.string(from: $0.durationSeconds) } ?? "")
        _stroke = State(initialValue: session?.stroke ?? "Freestyle")
        _effort = State(initialValue: session?.effort ?? 3)
        _notes = State(initialValue: session?.notes ?? "")
    }

    private var seconds: Double? { parseTime(timeText) }

    // "12" or "12.5" = minutes, "12:30" = 12 min 30 sec
    private func parseTime(_ text: String) -> Double? {
        let trimmed = text.trimmingCharacters(in: .whitespaces)
        let value: Double?
        if trimmed.contains(":") {
            value = TimeFormat.seconds(from: trimmed)
        } else if let minutes = Double(trimmed) {
            value = minutes * 60
        } else {
            value = nil
        }
        guard let value, value > 0 else { return nil }
        return value
    }

    var body: some View {
        NavigationStack {
            Form {
                DatePicker("Date", selection: $date, displayedComponents: .date)
                Stepper("Distance: \(distance)m", value: $distance, in: 25...10000, step: 25)
                TextField("Total time (minutes, or m:ss)", text: $timeText)
                Picker("Stroke", selection: $stroke) {
                    ForEach(strokes, id: \.self) { Text($0) }
                }
                Stepper("Effort: \(effort)/5", value: $effort, in: 1...5)
                TextField("Notes", text: $notes, axis: .vertical)
            }
            .navigationTitle(session == nil ? "New session" : "Edit session")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(seconds == nil)
                }
            }
        }
    }

    private func save() {
        guard let seconds else { return }
        if let session {
            session.date = date
            session.distance = distance
            session.durationSeconds = seconds
            session.stroke = stroke
            session.effort = effort
            session.notes = notes
        } else {
            let newSession = SwimSession(date: date, distance: distance,
                                         durationSeconds: seconds, stroke: stroke,
                                         effort: effort, notes: notes)
            modelContext.insert(newSession)
        }
        dismiss()
    }
}
