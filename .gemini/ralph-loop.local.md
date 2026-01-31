---
active: true
iteration: 1
max_iterations: 20
completion_promise: "FOCUSTILT_COMPLETE"
started_at: "2026-01-31T12:00:00Z"
---

Build FocusTilt - a professional iOS focus timer app with tilt detection.

## PROJECT LOCATION
/Users/jesse/clawd/app-factory/apps/FocusTilt/

## COMPLETE ARCHITECTURE (Follow exactly)

### 1. APP STRUCTURE
Create Xcode project with:
- FocusTilt.xcodeproj
- iOS 17+ deployment target
- SwiftUI lifecycle
- SwiftData enabled

### 2. CORE FEATURES (MVP)
1. Work timer (25 min default, customizable)
2. Break timer (5 min default, customizable)
3. Tilt detection using CoreMotion:
   - Face UP = start work timer
   - Face DOWN = start break timer
4. Large timer display with minutes:seconds
5. Session counter (completed pomodoros)
6. Sound notifications when timer ends

### 3. TECH IMPLEMENTATION

Create these files:

**TiltManager.swift:**
```swift
import CoreMotion
import Combine

class TiltManager: ObservableObject {
    private let motionManager = CMMotionManager()
    @Published var tiltState: TiltState = .neutral
    @Published var isMonitoring = false
    
    enum TiltState { case faceUp, faceDown, neutral }
    
    func startMonitoring() {
        guard motionManager.isAccelerometerAvailable else { return }
        motionManager.accelerometerUpdateInterval = 0.1
        isMonitoring = true
        motionManager.startAccelerometerUpdates(to: .main) { [weak self] data, _ in
            guard let z = data?.acceleration.z else { return }
            if z > 0.7 { self?.tiltState = .faceUp }
            else if z < -0.7 { self?.tiltState = .faceDown }
            else { self?.tiltState = .neutral }
        }
    }
    
    func stopMonitoring() {
        motionManager.stopAccelerometerUpdates()
        isMonitoring = false
    }
}
```

**TimerViewModel.swift:**
```swift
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
```

**ContentView.swift:**
```swift
import SwiftUI

struct ContentView: View {
    @StateObject private var timerVM = TimerViewModel()
    @StateObject private var tiltManager = TiltManager()
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [timerVM.mode == .work ? Color.orange.opacity(0.15) : Color.teal.opacity(0.15), Color.black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                // Mode indicator
                ModeBadge(mode: timerVM.mode)
                
                // Timer display
                Text(timeString(from: timerVM.timeRemaining))
                    .font(.system(size: 96, weight: .thin, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(.primary)
                
                // Tilt indicator
                TiltIndicator(state: tiltManager.tiltState)
                
                // Controls
                HStack(spacing: 30) {
                    Button(action: {
                        timerVM.isRunning ? timerVM.pauseTimer() : timerVM.startTimer()
                    }) {
                        Image(systemName: timerVM.isRunning ? "pause.circle.fill" : "play.circle.fill")
                            .font(.system(size: 64))
                    }
                    
                    Button(action: { timerVM.resetTimer() }) {
                        Image(systemName: "arrow.clockwise.circle.fill")
                            .font(.system(size: 64))
                    }
                }
                .foregroundStyle(timerVM.mode == .work ? .orange : .teal)
                
                // Session counter
                Text("Completed: \(timerVM.completedSessions)")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .onAppear {
            tiltManager.startMonitoring()
        }
        .onDisappear {
            tiltManager.stopMonitoring()
        }
        .onChange(of: tiltManager.tiltState) { newState in
            handleTiltChange(newState)
        }
    }
    
    private func handleTiltChange(_ state: TiltManager.TiltState) {
        switch state {
        case .faceUp:
            if timerVM.mode != .work {
                timerVM.switchMode(to: .work)
                timerVM.startTimer()
            }
        case .faceDown:
            if timerVM.mode != .break {
                timerVM.switchMode(to: .break)
                timerVM.startTimer()
            }
        case .neutral:
            break
        }
    }
    
    private func timeString(from interval: TimeInterval) -> String {
        let minutes = Int(interval) / 60
        let seconds = Int(interval) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct ModeBadge: View {
    let mode: TimerViewModel.TimerMode
    
    var body: some View {
        Text(mode == .work ? "WORK" : "BREAK")
            .font(.caption.bold())
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(mode == .work ? Color.orange : Color.teal)
            .foregroundStyle(.white)
            .clipShape(Capsule())
    }
}

struct TiltIndicator: View {
    let state: TiltManager.TiltState
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: iconForState(state))
            Text(textForState(state))
                .font(.caption)
        }
        .foregroundStyle(.secondary)
        .padding(8)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    
    private func iconForState(_ state: TiltManager.TiltState) -> String {
        switch state {
        case .faceUp: return "arrow.up.circle.fill"
        case .faceDown: return "arrow.down.circle.fill"
        case .neutral: return "circle"
        }
    }
    
    private func textForState(_ state: TiltManager.TiltState) -> String {
        switch state {
        case .faceUp: return "Face Up - Work"
        case .faceDown: return "Face Down - Break"
        case .neutral: return "Neutral"
        }
    }
}
```

**FocusTiltApp.swift:**
```swift
import SwiftUI

@main
struct FocusTiltApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
```

### 4. REQUIREMENTS
- Add "Privacy - Motion Usage Description" to Info.plist: "FocusTilt uses motion detection to switch between work and break timers when you tilt your phone."
- Target iOS 17.0+
- iPhone and iPad support
- Portrait and landscape

### 5. BUILD SETTINGS
- Product Name: FocusTilt
- Bundle Identifier: com.yourname.focustilt
- Version: 1.0
- Build: 1

### 6. COMPLETION CRITERIA
1. All Swift files created with proper code
2. No build errors or warnings
3. App runs in simulator
4. Tilt detection works (test with simulator's Device > Shake)
5. Timer counts down correctly
6. Mode switches when tilt changes
7. Sound plays when timer ends
8. Session counter increments
9. Git init and commit
10. Output 'FOCUSTILT_COMPLETE'

### 7. SAFETY
- Git commit after each file: 'git add . && git commit -m "feat: add [filename]"'
- Test in simulator after each major feature
- If build errors, fix them before continuing
- Ask before major refactoring
- Keep code clean and commented

Build this complete app. Output 'FOCUSTILT_COMPLETE' when done.