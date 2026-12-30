import SwiftUI
import MapKit

struct Place: Identifiable {
    let id = UUID(); let name: String; let lat: Double; let lng: Double
}

struct ContentView: View {
    let presets = [
        Place(name: "德州科技职业学院德城校区", lat: 37.3954, lng: 116.5415),
        Place(name: "北京·天安门", lat: 39.9087, lng: 116.3975),
        Place(name: "上海·外滩", lat: 31.2400, lng: 121.4900),
        Place(name: "广州·塔", lat: 23.1065, lng: 113.3245),
        Place(name: "深圳", lat: 22.5333, lng: 114.0500),
        Place(name: "成都", lat: 30.6570, lng: 104.0658),
        Place(name: "杭州·西湖", lat: 30.2431, lng: 120.1505),
    ]
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.3954, longitude: 116.5415),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01))
    @State private var selected: Place?
    var body: some View {
        NavigationView {
            VStack {
                Map(coordinateRegion: $region,
                    annotationItems: selected.map { [$0] } ?? []) { p in
                    MapMarker(coordinate: CLLocationCoordinate2D(latitude: p.lat, longitude: p.lng))
                }.frame(height: 320)
                List(presets) { p in
                    Button(p.name) {
                        selected = p
                        region.center = CLLocationCoordinate2D(latitude: p.lat, longitude: p.lng)
                    }
                }
                Text("iOS 16.6 适配版。普通 IPA 改不了系统 GPS，\n全系统模拟请用电脑版工具（USB 开发者通道）。")
                    .font(.footnote).foregroundColor(.secondary)
                    .multilineTextAlignment(.center).padding()
            }.navigationTitle("FakeLocation")
        }
    }
}
