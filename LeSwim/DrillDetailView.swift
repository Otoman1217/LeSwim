import SwiftUI

struct DrillDetailView: View {
    let drill: Drill

    var body: some View {
        List {
            Section("Focus") {
                Text(drill.focus)
            }
            Section("What it does") {
                Text(drill.summary)
            }
            Section("How to do it") {
                ForEach(Array(drill.steps.enumerated()), id: \.offset) { index, step in
                    Text("\(index + 1). \(step)")
                }
            }
        }
        .navigationTitle(drill.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
