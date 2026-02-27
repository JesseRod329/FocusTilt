import WidgetKit
import SwiftUI

@main
struct FocusTiltWidgetBundle: WidgetBundle {
    var body: some Widget {
        FocusTiltTimerWidget()
        FocusTiltLiveActivity()
    }
}

struct FocusTiltTimerWidget: Widget {
    let kind: String = "FocusTiltTimerWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: TimerWidgetProvider()) { entry in
            TimerWidgetView(entry: entry)
                .containerBackground(Color(red: 0.10, green: 0.10, blue: 0.18), for: .widget)
        }
        .configurationDisplayName("Focus Timer")
        .description("See your current focus timer status.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular])
    }
}
