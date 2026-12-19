import SwiftUI

struct DrillListView: View {
    private let drills = Drill.samples
    private let strokes = ["All", "Freestyle", "Backstroke", "Breaststroke", "Butterfly"]

    @State private var selectedStroke = "All"

    private var filteredDrills: [Drill] {
        if selectedStroke == "All" {
            return drills
        }
        return drills.filter { $0.stroke == selectedStroke }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Stroke", selection: $selectedStroke) {
                    ForEach(strokes, id: \.self) { Text($0) }
                }
                .pickerStyle(.menu)
                .padding(.horizontal)

                List(filteredDrills) { drill in
                    NavigationLink {
                        DrillDetailView(drill: drill)
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(drill.name)
                                .font(.headline)
                            Text("\(drill.stroke) · \(drill.focus)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .overlay {
                    if filteredDrills.isEmpty {
                        Text("No drills for this stroke yet.")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Drills")
        }
    }
}
