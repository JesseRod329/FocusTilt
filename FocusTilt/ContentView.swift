import SwiftUI
import AVFoundation

struct ContentView: View {
    @StateObject private var timerVM = TimerViewModel()
    @StateObject private var tiltManager = TiltManager()
    @State private var showingSettings = false
    
    private var themeColors: (primary: Color, secondary: Color, background: Color) {
        timerVM.getThemeColors()
    }
    
    var body: some View {
        ZStack {
            // Dynamic background based on theme
            themeGradient
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                // Header with settings
                HStack {
                    Spacer()
                    Button(action: { showingSettings = true }) {
                        Image(systemName: "gearshape.fill")
                            .font(.title2)
                            .foregroundStyle(.white)
                            .padding(12)
                            .background(.ultraThinMaterial)
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal)
                
                // Mode indicator
                ModeBadge(mode: timerVM.mode, color: themeColors.primary)
                
                // Timer display
                Text(timeString(from: timerVM.timeRemaining))
                    .font(.system(size: 96, weight: .thin, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(.white)
                    .shadow(radius: 10)
                
                // Session progress
                SessionProgressView(
                    current: timerVM.currentSessionStreak,
                    total: timerVM.sessionsBeforeLongBreak,
                    color: themeColors.primary
                )
                
                // Tilt indicator
                TiltIndicator(state: tiltManager.tiltState)
                
                // Controls
                HStack(spacing: 40) {
                    ControlButton(
                        icon: timerVM.isRunning ? "pause.circle.fill" : "play.circle.fill",
                        color: themeColors.primary,
                        action: { timerVM.toggleTimer() }
                    )
                    
                    ControlButton(
                        icon: "arrow.clockwise.circle.fill",
                        color: themeColors.secondary,
                        action: { timerVM.resetTimer() }
                    )
                    
                    ControlButton(
                        icon: "forward.circle.fill",
                        color: themeColors.secondary,
                        action: { skipToNextMode() }
                    )
                }
                
                // Session counter
                VStack(spacing: 4) {
                    Text("Sessions Completed")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.7))
                    Text("\(timerVM.completedSessions)")
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                }
                
                Spacer()
            }
            .padding()
        }
        .onAppear {
            tiltManager.startMonitoring()
        }
        .onDisappear {
            tiltManager.stopMonitoring()
        }
        .onChange(of: tiltManager.tiltState) { _, newState in
            handleTiltChange(newState)
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView(timerVM: timerVM)
        }
    }
    
    private var themeGradient: some View {
        let colors = timerVM.getThemeColors()
        return LinearGradient(
            colors: [
                colors.primary.opacity(0.4),
                colors.secondary.opacity(0.2),
                Color.black
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }
    
    private func handleTiltChange(_ state: TiltManager.TiltState) {
        guard timerVM.selectedTheme == .auto else { return }
        
        switch state {
        case .faceUp:
            if timerVM.mode != .work {
                withAnimation(.spring()) {
                    timerVM.switchMode(to: .work)
                    timerVM.startTimer()
                }
            }
        case .faceDown:
            if timerVM.mode == .work {
                withAnimation(.spring()) {
                    let nextMode: TimerViewModel.TimerMode = timerVM.currentSessionStreak >= timerVM.sessionsBeforeLongBreak - 1 ? .longBreak : .shortBreak
                    timerVM.switchMode(to: nextMode)
                    timerVM.startTimer()
                }
            }
        case .neutral:
            break
        }
    }
    
    private func skipToNextMode() {
        withAnimation(.spring()) {
            switch timerVM.mode {
            case .work:
                let nextMode: TimerViewModel.TimerMode = timerVM.currentSessionStreak >= timerVM.sessionsBeforeLongBreak - 1 ? .longBreak : .shortBreak
                timerVM.switchMode(to: nextMode)
            case .shortBreak, .longBreak:
                timerVM.switchMode(to: .work)
            }
        }
    }
    
    private func timeString(from interval: TimeInterval) -> String {
        let minutes = Int(interval) / 60
        let seconds = Int(interval) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

// MARK: - Supporting Views

struct ModeBadge: View {
    let mode: TimerViewModel.TimerMode
    let color: Color
    
    var body: some View {
        Text(modeText)
            .font(.caption.bold())
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(color)
            .foregroundStyle(.white)
            .clipShape(Capsule())
            .shadow(radius: 5)
    }
    
    private var modeText: String {
        switch mode {
        case .work: return "FOCUS TIME"
        case .shortBreak: return "SHORT BREAK"
        case .longBreak: return "LONG BREAK"
        }
    }
}

struct SessionProgressView: View {
    let current: Int
    let total: Int
    let color: Color
    
    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<total, id: \.self) { index in
                Circle()
                    .fill(index < current ? color : Color.white.opacity(0.3))
                    .frame(width: 10, height: 10)
                    .scaleEffect(index < current ? 1.2 : 1.0)
                    .animation(.spring(), value: current)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
    }
}

struct TiltIndicator: View {
    let state: TiltManager.TiltState
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: iconForState(state))
                .font(.title3)
            Text(textForState(state))
                .font(.subheadline)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
    
    private func iconForState(_ state: TiltManager.TiltState) -> String {
        switch state {
        case .faceUp: return "arrow.up.circle.fill"
        case .faceDown: return "arrow.down.circle.fill"
        case .neutral: return "circle.dashed"
        }
    }
    
    private func textForState(_ state: TiltManager.TiltState) -> String {
        switch state {
        case .faceUp: return "Face Up → Work"
        case .faceDown: return "Face Down → Break"
        case .neutral: return "Place Phone Flat"
        }
    }
}

struct ControlButton: View {
    let icon: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 56))
                .foregroundStyle(color)
                .shadow(radius: 5)
        }
    }
}
