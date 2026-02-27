import SwiftUI
import Combine
import AVFoundation
import SwiftData
import ActivityKit

class TimerViewModel: ObservableObject {
    @Published var timeRemaining: TimeInterval = 25 * 60
    @Published var isRunning = false
    @Published var mode: TimerMode = .work
    @Published var completedSessions = 0
    @Published var selectedSound: AlarmSound = .digital
    @Published var selectedTheme: AppTheme = .auto
    @Published var hapticEnabled = true
    @Published var workDuration: TimeInterval = 25 * 60
    @Published var breakDuration: TimeInterval = 5 * 60
    @Published var longBreakDuration: TimeInterval = 15 * 60
    @Published var sessionsBeforeLongBreak = 4
    @Published var currentSessionStreak = 0

    enum TimerMode: String { case work, shortBreak, longBreak }

    enum AlarmSound: String, CaseIterable {
        case digital = "Digital"
        case bell = "Bell"
        case chime = "Chime"
        case retro = "Retro"
        case zen = "Zen"
        case none = "None"

        var systemSoundID: SystemSoundID? {
            switch self {
            case .digital: return 1005
            case .bell: return 1016
            case .chime: return 1025
            case .retro: return 1052
            case .zen: return 1070
            case .none: return nil
            }
        }
    }

    enum AppTheme: String, CaseIterable {
        case auto = "Auto"
        case light = "Light"
        case dark = "Dark"
        case forest = "Forest"
        case ocean = "Ocean"
        case sunset = "Sunset"
    }

    private var timer: Timer?
    private var sessionStartTime: Date?
    private var modelContext: ModelContext?

    // MARK: - SwiftData Integration

    func configure(with modelContext: ModelContext) {
        self.modelContext = modelContext
        loadSettings()
        loadSessionCount()
    }

    private func loadSettings() {
        guard let modelContext else { return }
        let descriptor = FetchDescriptor<UserSettings>()
        guard let settings = try? modelContext.fetch(descriptor).first else { return }

        workDuration = settings.workDuration
        breakDuration = settings.breakDuration
        longBreakDuration = settings.longBreakDuration
        sessionsBeforeLongBreak = settings.sessionsBeforeLongBreak
        selectedSound = AlarmSound(rawValue: settings.selectedSound) ?? .digital
        selectedTheme = AppTheme(rawValue: settings.selectedTheme) ?? .auto
        hapticEnabled = settings.hapticEnabled
        timeRemaining = workDuration
    }

    private func loadSessionCount() {
        guard let modelContext else { return }
        let today = Calendar.current.startOfDay(for: Date())
        let predicate = #Predicate<FocusSession> { session in
            session.startTime >= today && session.mode == "work" && session.wasCompleted
        }
        let descriptor = FetchDescriptor<FocusSession>(predicate: predicate)
        completedSessions = (try? modelContext.fetchCount(descriptor)) ?? 0
    }

    func saveSettings() {
        guard let modelContext else { return }
        let descriptor = FetchDescriptor<UserSettings>()
        let existing = try? modelContext.fetch(descriptor).first

        let settings = existing ?? UserSettings()
        if existing == nil { modelContext.insert(settings) }

        settings.workDuration = workDuration
        settings.breakDuration = breakDuration
        settings.longBreakDuration = longBreakDuration
        settings.sessionsBeforeLongBreak = sessionsBeforeLongBreak
        settings.selectedSound = selectedSound.rawValue
        settings.selectedTheme = selectedTheme.rawValue
        settings.hapticEnabled = hapticEnabled

        try? modelContext.save()
    }

    // MARK: - Timer Controls

    func startTimer() {
        isRunning = true
        if hapticEnabled { SoundManager.hapticStart() }
        if sessionStartTime == nil { sessionStartTime = Date() }
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if self.timeRemaining > 0 {
                self.timeRemaining -= 1
                self.updateLiveActivity()
                self.updateWidgetData()
            } else {
                self.timerComplete()
            }
        }
        startLiveActivity()
        updateWidgetData()
    }

    func pauseTimer() {
        if isRunning && hapticEnabled { SoundManager.hapticPause() }
        isRunning = false
        timer?.invalidate()
        if #available(iOS 16.1, *) {
            LiveActivityManager.shared.updateActivity(
                mode: mode.rawValue,
                endTime: Date().addingTimeInterval(timeRemaining),
                progress: 1.0 - (timeRemaining / getDurationForCurrentMode()),
                isRunning: false
            )
        }
        updateWidgetData()
    }

    func resetTimer() {
        pauseTimer()
        if hapticEnabled { SoundManager.hapticReset() }
        sessionStartTime = nil
        timeRemaining = getDurationForCurrentMode()
        if #available(iOS 16.1, *) {
            LiveActivityManager.shared.endActivity()
        }
        updateWidgetData()
    }

    func switchMode(to newMode: TimerMode) {
        pauseTimer()
        if hapticEnabled { SoundManager.hapticModeSwitch() }
        sessionStartTime = nil
        if #available(iOS 16.1, *) {
            LiveActivityManager.shared.endActivity()
        }
        mode = newMode
        timeRemaining = getDurationForCurrentMode()
        updateWidgetData()
    }

    func toggleTimer() {
        isRunning ? pauseTimer() : startTimer()
    }

    // MARK: - Duration Helpers

    func getDurationForMode(_ mode: TimerMode) -> TimeInterval {
        switch mode {
        case .work: return workDuration
        case .shortBreak: return breakDuration
        case .longBreak: return longBreakDuration
        }
    }

    private func getDurationForCurrentMode() -> TimeInterval {
        getDurationForMode(mode)
    }

    // MARK: - Completion

    private func timerComplete() {
        pauseTimer()
        SoundManager.playSound(selectedSound)
        if hapticEnabled { SoundManager.hapticComplete() }

        // Record session
        if let start = sessionStartTime {
            recordSession(startTime: start, mode: mode, completed: true)
        }
        sessionStartTime = nil

        if mode == .work {
            completedSessions += 1
            currentSessionStreak += 1

            if currentSessionStreak >= sessionsBeforeLongBreak {
                switchMode(to: .longBreak)
                currentSessionStreak = 0
            } else {
                switchMode(to: .shortBreak)
            }
        } else {
            switchMode(to: .work)
        }
    }

    private func recordSession(startTime: Date, mode: TimerMode, completed: Bool) {
        guard let modelContext else { return }
        let session = FocusSession(
            startTime: startTime,
            endTime: Date(),
            duration: getDurationForMode(mode),
            mode: mode.rawValue,
            wasCompleted: completed
        )
        modelContext.insert(session)
        try? modelContext.save()
    }

    // MARK: - Live Activity

    private func startLiveActivity() {
        if #available(iOS 16.1, *) {
            let endTime = Date().addingTimeInterval(timeRemaining)
            LiveActivityManager.shared.startActivity(mode: mode.rawValue, endTime: endTime)
        }
    }

    private func updateLiveActivity() {
        if #available(iOS 16.1, *) {
            let total = getDurationForCurrentMode()
            let progress = total > 0 ? 1.0 - (timeRemaining / total) : 0
            LiveActivityManager.shared.updateActivity(
                mode: mode.rawValue,
                endTime: Date().addingTimeInterval(timeRemaining),
                progress: progress,
                isRunning: true
            )
        }
    }

    // MARK: - Widget Data

    private func updateWidgetData() {
        let defaults = UserDefaults(suiteName: "group.com.jesserodriguez.focustilt")
        defaults?.set(mode.rawValue, forKey: "widgetMode")
        defaults?.set(timeRemaining, forKey: "widgetTimeRemaining")
        defaults?.set(isRunning, forKey: "widgetIsRunning")
        defaults?.set(completedSessions, forKey: "widgetSessionsCompleted")
    }

    // MARK: - Theme Colors (legacy compat)

    func getThemeColors() -> (primary: Color, secondary: Color, background: Color) {
        let colors = ModeColors.forMode(mode, theme: selectedTheme)
        return (colors.primary, colors.secondary, Color.deepNavy)
    }
}
