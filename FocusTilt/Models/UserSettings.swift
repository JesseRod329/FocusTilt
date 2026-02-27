import Foundation
import SwiftData

@Model
final class UserSettings {
    var workDuration: TimeInterval
    var breakDuration: TimeInterval
    var longBreakDuration: TimeInterval
    var sessionsBeforeLongBreak: Int
    var selectedSound: String
    var selectedTheme: String
    var hapticEnabled: Bool

    init(
        workDuration: TimeInterval = 25 * 60,
        breakDuration: TimeInterval = 5 * 60,
        longBreakDuration: TimeInterval = 15 * 60,
        sessionsBeforeLongBreak: Int = 4,
        selectedSound: String = "Digital",
        selectedTheme: String = "Auto",
        hapticEnabled: Bool = true
    ) {
        self.workDuration = workDuration
        self.breakDuration = breakDuration
        self.longBreakDuration = longBreakDuration
        self.sessionsBeforeLongBreak = sessionsBeforeLongBreak
        self.selectedSound = selectedSound
        self.selectedTheme = selectedTheme
        self.hapticEnabled = hapticEnabled
    }
}
