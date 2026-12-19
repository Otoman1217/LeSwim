import SwiftUI
import SwiftData

struct AddSessionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var date = Date()
    @State private var distance = 1000
    @State private var timeText = ""
    @State private var stroke = "Freestyle"
    @State private var effort = 3
    @State private var notes = ""

    private let strokes = ["Freestyle", "Backstroke", "Breaststroke", "Butterfly", "Mixed"]

    private var seconds: Double? { TimeFormat.seconds(from: timeText) }

    var body: some View {
        NavigationStack {
            Form {
                DatePicker("Date", selection: $date, displayedComponents: .date)
                Stepper("Distance: \(distance)m", value: $distance, in: 25...10000, step: 25)
                TextField("Total time (m:ss)", text: $timeText)
                Picker("Stroke", selection: $stroke) {
                    ForEach(strokes, id: \.self) { Text($0) }
                }
                Stepper("Effort: \(effort)/5", value: $effort, in: 1...5)
                TextField("Notes", text: $notes, axis: .vertical)
            }
            .navigationTitle("New session")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard let seconds else { return }
                        let session = SwimSession(date: date, distance: distance,
                                                  durationSeconds: seconds, stroke: stroke,
                                                  effort: effort, notes: notes)
                        modelContext.insert(session)
                        dismiss()
                    }
                    .disabled(seconds == nil)
                }
            }
        }
    }
}
