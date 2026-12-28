import SwiftUI

private let appGroup = "group.com.example.MeganeRadioWidget"

struct StationSettingsView: View {
    @AppStorage("stationName", store: UserDefaults(suiteName: appGroup))
    private var stationName = "FENOMEN"

    @AppStorage("stationFrequency", store: UserDefaults(suiteName: appGroup))
    private var stationFrequency = "98.0 MHz"

    var body: some View {
        NavigationStack {
            Form {
                Section("Megane Radio Widget") {
                    TextField("İstasyon adı", text: $stationName)
                    TextField("Frekans", text: $stationFrequency)
                }
                Section {
                    Text("Bu bilgiler elle girilir. Uygulama R-Link radyosunu USB üzerinden okuyamaz.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Megane Radio")
        }
    }
}
