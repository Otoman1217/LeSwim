import SwiftUI
import SwiftData
import Charts

struct LogView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \SwimSession.date, order: .reverse) private var sessions: [SwimSession]
    @State private var showingAdd = false
    @State private var sessionToEdit: SwimSession?

    var body: some View {
        NavigationStack {
            List {
                if !sessions.isEmpty {
                    let stats = SessionStats(sessions: sessions)
                    Section("Stats") {
                        LabeledContent("Sessions logged", value: "\(sessions.count)")
                        LabeledContent("This month", value: "\(stats.distanceThisMonth)m")
                        LabeledContent("All time", value: "\(stats.totalDistance)m")
                        if let longest = stats.longestSession {
                            LabeledContent("Longest session", value: "\(longest.distance)m")
                        }
                        if let best = stats.bestPaceSession {
                            LabeledContent("Best pace (200m+)",
                                           value: "\(TimeFormat.string(from: best.pacePer100)) /100m")
                        }
                    }
                }

                if sessions.count >= 2 {
                    Section("Pace per 100m") {
                        Chart(sessions.sorted { $0.date < $1.date }) { session in
                            LineMark(x: .value("Date", session.date),
                                     y: .value("Seconds", session.pacePer100))
                            PointMark(x: .value("Date", session.date),
                                      y: .value("Seconds", session.pacePer100))
                        }
                        .chartYScale(domain: .automatic(includesZero: false))
                        .frame(height: 180)
                    }
                }

                Section("Sessions") {
                    if sessions.isEmpty {
                        Text("No sessions yet. Tap + to log one.")
                            .foregroundStyle(.secondary)
                    }
                    ForEach(sessions) { session in
                        Button {
                            sessionToEdit = session
                        } label: {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("\(session.distance)m \(session.stroke)")
                                    .font(.headline)
                                Text("\(session.date.formatted(date: .abbreviated, time: .omitted)) · \(TimeFormat.string(from: session.pacePer100))/100m · effort \(session.effort)/5")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }
                    .onDelete { offsets in
                        for index in offsets {
                            modelContext.delete(sessions[index])
                        }
                    }
                }
            }
            .navigationTitle("Log")
            .toolbar {
                Button("Add", systemImage: "plus") { showingAdd = true }
            }
            .sheet(isPresented: $showingAdd) {
                AddSessionView()
            }
            .sheet(item: $sessionToEdit) { session in
                AddSessionView(session: session)
            }
        }
    }
}
