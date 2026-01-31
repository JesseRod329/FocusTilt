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