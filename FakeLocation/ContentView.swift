import SwiftUI
import MapKit
import UIKit

struct Place: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let detail: String
    let lat: Double
    let lng: Double
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: lat, longitude: lng)
    }
}

struct ContentView: View {
    let presets = [
        Place(name: "德城校区", detail: "德州科技职业学院", lat: 37.3954, lng: 116.5415),
        Place(name: "天安门", detail: "北京", lat: 39.9087, lng: 116.3975),
        Place(name: "外滩", detail: "上海", lat: 31.2400, lng: 121.4900),
        Place(name: "广州塔", detail: "广州", lat: 23.1065, lng: 113.3245),
        Place(name: "深圳", detail: "广东", lat: 22.5333, lng: 114.0500),
        Place(name: "成都", detail: "四川", lat: 30.6570, lng: 104.0658),
        Place(name: "西湖", detail: "杭州", lat: 30.2431, lng: 120.1505),
    ]

    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.3954, longitude: 116.5415),
        span: MKCoordinateSpan(latitudeDelta: 0.008, longitudeDelta: 0.008))
    @State private var selected: Place?
    @State private var customLat = ""
    @State private var customLng = ""
    @State private var copied = false
    @State private var showCustom = false

    var body: some View {
        ZStack(alignment: .bottom) {
            Map(coordinateRegion: $region,
                annotationItems: selected.map { [$0] } ?? []) { p in
                MapAnnotation(coordinate: p.coordinate) {
                    VStack(spacing: 2) {
                        ZStack {
                            Circle().fill(Color.blue).frame(width: 34, height: 34)
                                .shadow(color: .black.opacity(0.3), radius: 4, y: 2)
                            Image(systemName: "location.fill")
                                .foregroundColor(.white).font(.system(size: 15, weight: .bold))
                        }
                        Image(systemName: "arrowtriangle.down.fill")
                            .foregroundColor(.blue).font(.system(size: 10))
                            .offset(y: -4)
                    }
                }
            }
            .ignoresSafeArea()

            VStack(spacing: 0) {
                header
                Spacer()
                bottomCard
            }
        }
    }

    private var header: some View {
        HStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(LinearGradient(colors: [.blue, .purple],
                                         startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 42, height: 42)
                Image(systemName: "location.fill").foregroundColor(.white)
            }
            VStack(alignment: .leading, spacing: 1) {
                Text("FakeLocation").font(.headline)
                Text(selected.map { "已选：\($0.detail) · \($0.name)" } ?? "选一个地点开始")
                    .font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            if selected != nil {
                Circle().fill(Color.green).frame(width: 9, height: 9)
            }
        }
        .padding(14)
        .background(.ultraThinMaterial)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.12), radius: 12, y: 4)
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }

    private var bottomCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Capsule().fill(Color.secondary.opacity(0.4))
                .frame(width: 40, height: 5)
                .frame(maxWidth: .infinity)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(presets) { p in
                        Button { select(p) } label: {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(p.name).font(.subheadline.weight(.semibold))
                                Text(p.detail).font(.caption2).opacity(0.75)
                            }
                            .padding(.horizontal, 14).padding(.vertical, 10)
                            .foregroundColor(selected == p ? .white : .primary)
                            .background(selected == p
                                ? AnyShapeStyle(LinearGradient(colors: [.blue, .purple],
                                                               startPoint: .leading, endPoint: .trailing))
                                : AnyShapeStyle(Color.secondary.opacity(0.14)))
                            .cornerRadius(14)
                        }
                    }
                    Button { withAnimation { showCustom.toggle() } } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("自定义").font(.subheadline.weight(.semibold))
                            Text("输坐标").font(.caption2).opacity(0.75)
                        }
                        .padding(.horizontal, 14).padding(.vertical, 10)
                        .foregroundColor(.primary)
                        .background(Color.secondary.opacity(0.14))
                        .cornerRadius(14)
                    }
                }
                .padding(.horizontal, 2)
            }

            if showCustom {
                HStack(spacing: 10) {
                    TextField("纬度 lat", text: $customLat)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                    TextField("经度 lng", text: $customLng)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                    Button("定位") { goCustom() }
                        .buttonStyle(.borderedProminent)
                }
            }

            if let p = selected {
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 3) {
                        Text("\(p.detail) · \(p.name)").font(.headline)
                        Text(String(format: "%.5f, %.5f", p.lat, p.lng))
                            .font(.system(.subheadline, design: .monospaced))
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    Button {
                        UIPasteboard.general.string = String(format: "%.5f,%.5f", p.lat, p.lng)
                        copied = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { copied = false }
                    } label: {
                        Label(copied ? "已复制" : "复制坐标",
                              systemImage: copied ? "checkmark" : "doc.on.doc")
                            .font(.subheadline.weight(.semibold))
                            .padding(.horizontal, 14).padding(.vertical, 10)
                            .background(Color.blue.opacity(0.14))
                            .cornerRadius(12)
                    }
                }
            }

            Text("普通 IPA 改不了系统 GPS，全系统模拟请连电脑用 USB 工具。")
                .font(.caption2).foregroundColor(.secondary)
        }
        .padding(18)
        .background(.ultraThinMaterial)
        .cornerRadius(26)
        .shadow(color: .black.opacity(0.15), radius: 16, y: -2)
        .padding(.horizontal, 12)
        .padding(.bottom, 10)
    }

    private func select(_ p: Place) {
        withAnimation(.easeInOut(duration: 0.4)) {
            selected = p
            region.center = p.coordinate
            region.span = MKCoordinateSpan(latitudeDelta: 0.008, longitudeDelta: 0.008)
        }
    }

    private func goCustom() {
        guard let la = Double(customLat), let lo = Double(customLng),
              (-90...90).contains(la), (-180...180).contains(lo) else { return }
        select(Place(name: "自定义地点", detail: "手动坐标", lat: la, lng: lo))
    }
}
