import AppIntents

struct StartFocusTimerIntent: AppIntent {
    static var title: LocalizedStringResource = "Start Focus Timer"
    static var description = IntentDescription("Start a focus session in Focus Tilt")
    static var openAppWhenRun: Bool = true

    @Parameter(title: "Duration (minutes)", default: 25)
    var duration: Int

    func perform() async throws -> some IntentResult {
        // The app will read this via notification when it opens
        NotificationCenter.default.post(
            name: .startFocusFromIntent,
            object: nil,
            userInfo: ["duration": duration]
        )
        return .result()
    }
}

struct StartBreakTimerIntent: AppIntent {
    static var title: LocalizedStringResource = "Start Break Timer"
    static var description = IntentDescription("Start a break in Focus Tilt")
    static var openAppWhenRun: Bool = true

    func perform() async throws -> some IntentResult {
        NotificationCenter.default.post(
            name: .startBreakFromIntent,
            object: nil
        )
        return .result()
    }
}

struct FocusTiltShortcutsProvider: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: StartFocusTimerIntent(),
            phrases: [
                "Start focus in \(.applicationName)",
                "Start a focus session with \(.applicationName)",
                "Focus time in \(.applicationName)"
            ],
            shortTitle: "Start Focus",
            systemImageName: "flame.fill"
        )
        AppShortcut(
            intent: StartBreakTimerIntent(),
            phrases: [
                "Start a break in \(.applicationName)",
                "Take a break with \(.applicationName)",
                "Break time in \(.applicationName)"
            ],
            shortTitle: "Start Break",
            systemImageName: "cup.and.saucer.fill"
        )
    }
}

extension Notification.Name {
    static let startFocusFromIntent = Notification.Name("startFocusFromIntent")
    static let startBreakFromIntent = Notification.Name("startBreakFromIntent")
}
