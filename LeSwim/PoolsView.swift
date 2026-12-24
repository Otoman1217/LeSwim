import SwiftUI
import MapKit
import CoreLocation

struct PoolsView: View {
    @State private var locationManager = CLLocationManager()
    @State private var locationDenied = false
    @State private var userLocation: CLLocation?
    @State private var results: [MKMapItem] = []
    @State private var position: MapCameraPosition = .automatic
    @State private var query = "swimming pool"

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Search", selection: $query) {
                    Text("Pools").tag("swimming pool")
                    Text("Gyms").tag("gym")
                }
                .pickerStyle(.segmented)
                .padding()

                Map(position: $position) {
                    UserAnnotation()
                    ForEach(results, id: \.self) { item in
                        Marker(item.name ?? "Place", coordinate: item.placemark.coordinate)
                    }
                }
                .frame(height: 280)

                List(results, id: \.self) { item in
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(item.name ?? "Unnamed place")
                                .font(.headline)
                            if let distance = distanceText(to: item) {
                                Text(distance)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        Spacer()
                        Button("Open in Maps") {
                            item.openInMaps()
                        }
                        .buttonStyle(.bordered)
                        .font(.footnote)
                    }
                }
                .overlay {
                    if locationDenied {
                        Text("Location access is off. Turn it on in Settings > Privacy & Security > Location Services > LeSwim.")
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)
                            .padding()
                    } else if userLocation == nil {
                        Text("Waiting for your location...")
                            .foregroundStyle(.secondary)
                    } else if results.isEmpty {
                        Text("No results nearby.")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Find a pool")
            .task { await trackLocation() }
            .task(id: query) { await search() }
        }
    }

    private func trackLocation() async {
        if locationManager.authorizationStatus == .notDetermined {
            locationManager.requestWhenInUseAuthorization()
            while locationManager.authorizationStatus == .notDetermined {
                try? await Task.sleep(for: .milliseconds(300))
            }
        }

        let status = locationManager.authorizationStatus
        guard status == .authorizedWhenInUse || status == .authorizedAlways else {
            locationDenied = true
            return
        }
        locationDenied = false

        do {
            for try await update in CLLocationUpdate.liveUpdates() {
                if let location = update.location {
                    userLocation = location
                    await search()
                    break
                }
            }
        } catch {
            print("Location error: \(error)")
        }
    }
    private func search() async {
        guard let userLocation else { return }
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = query
        request.region = MKCoordinateRegion(center: userLocation.coordinate,
                                            latitudinalMeters: 16000,
                                            longitudinalMeters: 16000)
        do {
            let response = try await MKLocalSearch(request: request).start()
            results = response.mapItems
            position = .region(response.boundingRegion)
        } catch {
            results = []
        }
    }

    private func distanceText(to item: MKMapItem) -> String? {
        guard let userLocation, let itemLocation = item.placemark.location else { return nil }
        let miles = userLocation.distance(from: itemLocation) / 1609.34
        return String(format: "%.1f mi away", miles)
    }
}
