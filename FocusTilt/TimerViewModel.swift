import SwiftUI
import Combine
import AVFoundation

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
    private var audioPlayer: AVAudioPlayer?
    
    // MARK: - Timer Controls
    
    func startTimer() {
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if self.timeRemaining > 0 {
                self.timeRemaining -= 1
            } else {
                self.timerComplete()
            }
        }
    }
    
    func pauseTimer() {
        isRunning = false
        timer?.invalidate()
    }
    
    func resetTimer() {
        pauseTimer()
        timeRemaining = getDurationForCurrentMode()
    }
    
    func switchMode(to newMode: TimerMode) {
        pauseTimer()
        mode = newMode
        timeRemaining = getDurationForCurrentMode()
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
    
    private func timerComplete() {
        pauseTimer()
        playCompletionSound()
        playHapticFeedback()
        
        if mode == .work {
            completedSessions += 1
            currentSessionStreak += 1
            
            // Auto-switch to long break after sessionsBeforeLongBreak
            if currentSessionStreak >= sessionsBeforeLongBreak {
                switchMode(to: .longBreak)
                currentSessionStreak = 0
            } else {
                switchMode(to: .shortBreak)
            }
        } else {
            // After any break, go back to work
            switchMode(to: .work)
        }
    }
    
    private func playCompletionSound() {
        if selectedSound == .none { return }
        if let soundID = selectedSound.systemSoundID {
            AudioServicesPlaySystemSound(soundID)
        }
    }
    
    private func playHapticFeedback() {
        guard hapticEnabled else { return }
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
    
    // MARK: - Theme Colors
    
    func getThemeColors() -> (primary: Color, secondary: Color, background: Color) {
        switch selectedTheme {
        case .auto:
            return mode == .work 
                ? (Color.orange, Color.teal, Color.black)
                : (Color.teal, Color.orange, Color.black)
        case .light:
            return (Color.blue, Color.purple, Color.white)
        case .dark:
            return (Color.pink, Color.cyan, Color.black)
        case .forest:
            return (Color.green, Color.yellow, Color.black)
        case .ocean:
            return (Color.cyan, Color.blue, Color.black)
        case .sunset:
            return (Color.pink, Color.orange, Color.black)
        }
    }
}
