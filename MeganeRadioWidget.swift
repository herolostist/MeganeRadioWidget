import WidgetKit
import SwiftUI

private let appGroup = "group.com.example.MeganeRadioWidget"

struct StationEntry: TimelineEntry {
    let date: Date
    let name: String
    let frequency: String
}

struct StationProvider: TimelineProvider {
    func placeholder(in context: Context) -> StationEntry {
        StationEntry(date: .now, name: "FENOMEN", frequency: "98.0 MHz")
    }

    func getSnapshot(in context: Context, completion: @escaping (StationEntry) -> Void) {
        completion(loadEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<StationEntry>) -> Void) {
        let entry = loadEntry()
        completion(Timeline(entries: [entry], policy: .after(.now.addingTimeInterval(60 * 30))))
    }

    private func loadEntry() -> StationEntry {
        let defaults = UserDefaults(suiteName: appGroup)
        return StationEntry(
            date: .now,
            name: defaults?.string(forKey: "stationName") ?? "FENOMEN",
            frequency: defaults?.string(forKey: "stationFrequency") ?? "98.0 MHz"
        )
    }
}

struct MeganeRadioWidgetView: View {
    let entry: StationEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            HStack(spacing: 5) {
                Image(systemName: "antenna.radiowaves.left.and.right")
                Text("MEGANE RADIO")
                    .font(.caption2.weight(.semibold))
            }
            Spacer(minLength: 2)
            Text(entry.name)
                .font(.system(size: 20, weight: .bold))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            Text(entry.frequency)
                .font(.system(size: 17, weight: .medium, design: .rounded))
            Spacer(minLength: 0)
        }
        .padding()
        .containerBackground(.clear, for: .widget)
    }
}

@main
struct MeganeRadioWidget: Widget {
    let kind = "MeganeRadioWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: StationProvider()) { entry in
            MeganeRadioWidgetView(entry: entry)
        }
        .configurationDisplayName("Megane Radio")
        .description("FM istasyon adını ve frekansını gösterir.")
        .supportedFamilies([.systemSmall])
    }
}
