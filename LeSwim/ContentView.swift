import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            PaceCalculatorView()
                .tabItem { Label("Pace", systemImage: "stopwatch") }

            DrillListView()
                .tabItem { Label("Drills", systemImage: "figure.pool.swim") }

            LogView()
                .tabItem { Label("Log", systemImage: "chart.line.uptrend.xyaxis") }
            
            PoolsView()
                .tabItem { Label("Pools", systemImage: "mappin.and.ellipse") }
        }
    }
}
