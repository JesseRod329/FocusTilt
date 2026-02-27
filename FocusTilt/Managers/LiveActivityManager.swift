import ActivityKit
import SwiftUI

struct FocusTiltAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var endTime: Date
        var mode: String
        var progress: Double
        var isRunning: Bool
    }

    var sessionName: String
}

@available(iOS 16.1, *)
class LiveActivityManager {
    static let shared = LiveActivityManager()
    private var currentActivity: Activity<FocusTiltAttributes>?

    func startActivity(mode: String, endTime: Date) {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }

        let attributes = FocusTiltAttributes(sessionName: mode)
        let state = FocusTiltAttributes.ContentState(
            endTime: endTime,
            mode: mode,
            progress: 0,
            isRunning: true
        )

        do {
            let content = ActivityContent(state: state, staleDate: endTime)
            currentActivity = try Activity.request(
                attributes: attributes,
                content: content,
                pushType: nil
            )
        } catch {
            // Activity creation failed silently
        }
    }

    func updateActivity(mode: String, endTime: Date, progress: Double, isRunning: Bool) {
        guard let activity = currentActivity else { return }

        let state = FocusTiltAttributes.ContentState(
            endTime: endTime,
            mode: mode,
            progress: progress,
            isRunning: isRunning
        )

        Task {
            let content = ActivityContent(state: state, staleDate: endTime)
            await activity.update(content)
        }
    }

    func endActivity() {
        guard let activity = currentActivity else { return }

        let state = FocusTiltAttributes.ContentState(
            endTime: Date(),
            mode: "done",
            progress: 1.0,
            isRunning: false
        )

        Task {
            let content = ActivityContent(state: state, staleDate: nil)
            await activity.end(content, dismissalPolicy: .immediate)
        }
        currentActivity = nil
    }
}
