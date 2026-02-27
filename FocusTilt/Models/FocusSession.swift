import Foundation
import SwiftData

@Model
final class FocusSession {
    var startTime: Date
    var endTime: Date
    var duration: TimeInterval
    var mode: String // "work", "shortBreak", "longBreak"
    var wasCompleted: Bool

    init(startTime: Date, endTime: Date, duration: TimeInterval, mode: String, wasCompleted: Bool) {
        self.startTime = startTime
        self.endTime = endTime
        self.duration = duration
        self.mode = mode
        self.wasCompleted = wasCompleted
    }
}
