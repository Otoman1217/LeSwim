import SwiftUI

struct DrillListView: View {
    private let drills = Drill.samples

    var body: some View {
        NavigationStack {
            List(drills) { drill in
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
            .navigationTitle("Drills")
        }
    }
}
