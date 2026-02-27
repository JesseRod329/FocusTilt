import WidgetKit
import SwiftUI

struct TimerWidgetEntry: TimelineEntry {
    let date: Date
    let mode: String
    let timeRemaining: TimeInterval
    let isRunning: Bool
    let sessionsCompleted: Int
}

struct TimerWidgetProvider: TimelineProvider {
    private let defaults = UserDefaults(suiteName: "group.com.jesserodriguez.focustilt")

    func placeholder(in context: Context) -> TimerWidgetEntry {
        TimerWidgetEntry(date: .now, mode: "work", timeRemaining: 25 * 60, isRunning: false, sessionsCompleted: 0)
    }

    func getSnapshot(in context: Context, completion: @escaping (TimerWidgetEntry) -> Void) {
        completion(currentEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<TimerWidgetEntry>) -> Void) {
        let entry = currentEntry()
        let timeline = Timeline(entries: [entry], policy: .after(Date().addingTimeInterval(60)))
        completion(timeline)
    }

    private func currentEntry() -> TimerWidgetEntry {
        let mode = defaults?.string(forKey: "widgetMode") ?? "work"
        let remaining = defaults?.double(forKey: "widgetTimeRemaining") ?? 25 * 60
        let running = defaults?.bool(forKey: "widgetIsRunning") ?? false
        let sessions = defaults?.integer(forKey: "widgetSessionsCompleted") ?? 0

        return TimerWidgetEntry(
            date: .now,
            mode: mode,
            timeRemaining: remaining,
            isRunning: running,
            sessionsCompleted: sessions
        )
    }
}
