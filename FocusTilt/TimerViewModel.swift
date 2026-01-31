import SwiftUI
import Combine
import AVFoundation

class TimerViewModel: ObservableObject {
    @Published var timeRemaining: TimeInterval = 25 * 60
    @Published var isRunning = false
    @Published var mode: TimerMode = .work
    @Published var completedSessions = 0
    
    enum TimerMode: String { case work, break }
    
    private var timer: Timer?
    private var audioPlayer: AVAudioPlayer?
    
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
        timeRemaining = mode == .work ? 25 * 60 : 5 * 60
    }
    
    func switchMode(to newMode: TimerMode) {
        pauseTimer()
        mode = newMode
        timeRemaining = newMode == .work ? 25 * 60 : 5 * 60
    }
    
    private func timerComplete() {
        pauseTimer()
        playCompletionSound()
        if mode == .work { completedSessions += 1 }
    }
    
    private func playCompletionSound() {
        // Use system sound
        AudioServicesPlaySystemSound(1005)
    }
}