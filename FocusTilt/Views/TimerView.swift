import SwiftUI

struct TimerView: View {
    @ObservedObject var timerVM: TimerViewModel
    @ObservedObject var tiltManager: TiltManager
    @Environment(\.horizontalSizeClass) private var sizeClass

    private var colors: ModeColors {
        ModeColors.forMode(timerVM.mode, theme: timerVM.selectedTheme)
    }

    private var progress: Double {
        let total = timerVM.getDurationForMode(timerVM.mode)
        guard total > 0 else { return 0 }
        return 1.0 - (timerVM.timeRemaining / total)
    }

    var body: some View {
        ZStack {
            backgroundGradient
                .ignoresSafeArea()

            VStack(spacing: sizeClass == .regular ? FTSpacing.lg : FTSpacing.md) {
                Spacer().frame(height: FTSpacing.sm)
                ModeBadge(mode: timerVM.mode, color: colors.primary)
                timerRing
                sessionDots
                controlButtons
                tiltIndicator
                Spacer()
            }
            .padding()
            .frame(maxWidth: FTLayout.maxContentWidth)
        }
        .onAppear { tiltManager.startMonitoring() }
        .onDisappear { tiltManager.stopMonitoring() }
        .onChange(of: tiltManager.tiltState) { _, newState in
            handleTiltChange(newState)
        }
    }

    // MARK: - Background

    private var backgroundGradient: some View {
        ZStack {
            Color.deepNavy

            // Radial glow top
            RadialGradient(
                colors: [colors.gradientTop, .clear],
                center: .top,
                startRadius: 50,
                endRadius: 500
            )

            // Secondary glow bottom-right
            RadialGradient(
                colors: [colors.secondary.opacity(0.15), .clear],
                center: .bottomTrailing,
                startRadius: 30,
                endRadius: 400
            )
        }
    }

    // MARK: - Timer Ring

    private var timerRing: some View {
        let ringSize: CGFloat = sizeClass == .regular ? 300 : 260

        return ZStack {
            CircularProgressRing(
                progress: progress,
                primaryColor: colors.primary,
                secondaryColor: colors.secondary,
                lineWidth: 14,
                size: ringSize
            )

            VStack(spacing: 4) {
                Text(timeString(from: timerVM.timeRemaining))
                    .font(FTFont.timerDisplay(sizeClass == .regular ? 72 : 64))
                    .monospacedDigit()
                    .foregroundStyle(.white)
                    .contentTransition(.numericText())
                    .minimumScaleFactor(0.6)

                Text("\(timerVM.completedSessions) sessions")
                    .font(FTFont.caption)
                    .foregroundStyle(.white.opacity(0.5))
            }
        }
        .animation(FTAnimation.smooth, value: timerVM.timeRemaining)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(timeString(from: timerVM.timeRemaining)) remaining, \(timerVM.completedSessions) sessions completed")
    }

    // MARK: - Session Dots

    private var sessionDots: some View {
        SessionProgressDots(
            current: timerVM.currentSessionStreak,
            total: timerVM.sessionsBeforeLongBreak,
            color: colors.primary
        )
    }

    // MARK: - Controls

    private var controlButtons: some View {
        HStack(spacing: 40) {
            controlButton(
                icon: timerVM.isRunning ? "pause.circle.fill" : "play.circle.fill",
                color: colors.primary,
                size: 64,
                action: { timerVM.toggleTimer() }
            )
            .accessibilityLabel(timerVM.isRunning ? "Pause timer" : "Start timer")
            controlButton(
                icon: "arrow.clockwise.circle.fill",
                color: colors.secondary.opacity(0.7),
                size: 48,
                action: { timerVM.resetTimer() }
            )
            .accessibilityLabel("Reset timer")
            controlButton(
                icon: "forward.circle.fill",
                color: colors.secondary.opacity(0.7),
                size: 48,
                action: { skipToNextMode() }
            )
            .accessibilityLabel("Skip to next mode")
        }
        .padding(.vertical, FTSpacing.xs)
        .padding(.horizontal, FTSpacing.md)
        .background(
            RoundedRectangle(cornerRadius: FTLayout.cornerRadius)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: FTLayout.cornerRadius)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
    }

    private func controlButton(icon: String, color: Color, size: CGFloat, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: size))
                .foregroundStyle(color)
                .shadow(color: color.opacity(0.3), radius: 5)
        }
    }

    // MARK: - Tilt

    private var tiltIndicator: some View {
        TiltIndicator(state: tiltManager.tiltState)
    }

    // MARK: - Logic

    private func handleTiltChange(_ state: TiltManager.TiltState) {
        guard timerVM.selectedTheme == .auto else { return }

        switch state {
        case .faceUp:
            if timerVM.mode != .work {
                withAnimation(FTAnimation.modeSwitch) {
                    timerVM.switchMode(to: .work)
                    timerVM.startTimer()
                }
            }
        case .faceDown:
            if timerVM.mode == .work {
                withAnimation(FTAnimation.modeSwitch) {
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
        withAnimation(FTAnimation.modeSwitch) {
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
