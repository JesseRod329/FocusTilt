import SwiftUI
import AVFoundation

struct SettingsView: View {
    @ObservedObject var timerVM: TimerViewModel
    var storeManager: StoreManager? = nil
    @Environment(\.horizontalSizeClass) private var sizeClass
    @State private var showPremiumUpgrade = false

    private var isPremium: Bool { storeManager?.isPremium ?? false }

    var body: some View {
        ZStack {
            Color.deepNavy.ignoresSafeArea()

            ScrollView {
                VStack(spacing: FTSpacing.md) {
                    Text("SETTINGS")
                        .font(FTFont.sectionHeader)
                        .tracking(1.5)
                        .foregroundStyle(.white.opacity(0.5))
                        .padding(.top, FTSpacing.xl)

                    if !isPremium {
                        premiumBanner
                    }

                    timerDurationsSection
                    soundSection
                    themeSection
                    feedbackSection
                    aboutSection

                    Spacer(minLength: 100)
                }
                .padding(.horizontal)
                .frame(maxWidth: FTLayout.maxContentWidth)
                .frame(maxWidth: .infinity)
            }
        }
        .onDisappear { timerVM.saveSettings() }
        .sheet(isPresented: $showPremiumUpgrade) {
            if let storeManager {
                PremiumUpgradeView(storeManager: storeManager)
            }
        }
    }

    // MARK: - Premium Banner

    private var premiumBanner: some View {
        Button(action: { showPremiumUpgrade = true }) {
            HStack(spacing: FTSpacing.xs) {
                Image(systemName: "crown.fill")
                    .foregroundStyle(Color.accentGold)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Upgrade to Premium")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white)
                    Text("Unlock all themes, sounds & stats")
                        .font(FTFont.caption)
                        .foregroundStyle(.white.opacity(0.5))
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(.white.opacity(0.3))
            }
            .padding(FTSpacing.sm)
            .background(
                RoundedRectangle(cornerRadius: FTLayout.cardCornerRadius)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: FTLayout.cardCornerRadius)
                            .stroke(Color.accentGold.opacity(0.3), lineWidth: 1)
                    )
            )
        }
    }

    // MARK: - Timer Durations

    private var timerDurationsSection: some View {
        settingsCard(title: "TIMER DURATIONS") {
            VStack(spacing: FTSpacing.sm) {
                durationRow(label: "Work", value: $timerVM.workDuration, range: 60...3600, step: 60)
                Divider().overlay(Color.white.opacity(0.1))
                durationRow(label: "Short Break", value: $timerVM.breakDuration, range: 60...1800, step: 60)
                Divider().overlay(Color.white.opacity(0.1))
                durationRow(label: "Long Break", value: $timerVM.longBreakDuration, range: 300...3600, step: 300)
                Divider().overlay(Color.white.opacity(0.1))
                HStack {
                    Text("Sessions Before Long Break")
                        .font(FTFont.bodyText)
                        .foregroundStyle(.white)
                    Spacer()
                    Stepper("\(timerVM.sessionsBeforeLongBreak)", value: $timerVM.sessionsBeforeLongBreak, in: 2...8)
                        .foregroundStyle(.white)
                        .labelsHidden()
                    Text("\(timerVM.sessionsBeforeLongBreak)")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundStyle(Color.focusOrange)
                        .frame(width: 24)
                }
            }
        }
    }

    private func durationRow(label: String, value: Binding<TimeInterval>, range: ClosedRange<TimeInterval>, step: TimeInterval) -> some View {
        HStack {
            Text(label)
                .font(FTFont.bodyText)
                .foregroundStyle(.white)
            Spacer()
            Stepper("\(Int(value.wrappedValue / 60)) min", value: value, in: range, step: step)
                .labelsHidden()
            Text("\(Int(value.wrappedValue / 60)) min")
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundStyle(Color.focusOrange)
                .frame(width: 60, alignment: .trailing)
        }
    }

    // MARK: - Sound

    private var soundSection: some View {
        settingsCard(title: "ALARM SOUND") {
            VStack(spacing: FTSpacing.xxs) {
                ForEach(TimerViewModel.AlarmSound.allCases, id: \.self) { sound in
                    Button(action: {
                        timerVM.selectedSound = sound
                        if let soundID = sound.systemSoundID {
                            AudioServicesPlaySystemSound(soundID)
                        }
                    }) {
                        HStack {
                            Image(systemName: timerVM.selectedSound == sound ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(timerVM.selectedSound == sound ? Color.focusOrange : Color.white.opacity(0.3))
                            Text(sound.rawValue)
                                .font(FTFont.bodyText)
                                .foregroundStyle(.white)
                            Spacer()
                            if sound != .none {
                                Image(systemName: "speaker.wave.2.fill")
                                    .font(.caption)
                                    .foregroundStyle(.white.opacity(0.3))
                            }
                        }
                        .padding(.vertical, FTSpacing.xxs)
                    }
                }
            }
        }
    }

    // MARK: - Theme

    private var themeSection: some View {
        settingsCard(title: "THEME") {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 80))], spacing: FTSpacing.xs) {
                ForEach(TimerViewModel.AppTheme.allCases, id: \.self) { theme in
                    let colors = ModeColors.forMode(.work, theme: theme)
                    let isLocked = !isPremium && !StoreManager.freeThemes.contains(theme)
                    Button(action: {
                        if isLocked {
                            showPremiumUpgrade = true
                        } else {
                            timerVM.selectedTheme = theme
                        }
                    }) {
                        VStack(spacing: FTSpacing.xxs) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [colors.primary, colors.secondary],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 44, height: 44)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.white, lineWidth: timerVM.selectedTheme == theme ? 2 : 0)
                                    )
                                if isLocked {
                                    Image(systemName: "lock.fill")
                                        .font(.caption2)
                                        .foregroundStyle(.white)
                                }
                            }
                            Text(theme.rawValue)
                                .font(FTFont.caption)
                                .foregroundStyle(.white.opacity(isLocked ? 0.4 : 0.7))
                        }
                    }
                }
            }
        }
    }

    // MARK: - Feedback

    private var feedbackSection: some View {
        settingsCard(title: "FEEDBACK") {
            Toggle(isOn: $timerVM.hapticEnabled) {
                Text("Haptic Feedback")
                    .font(FTFont.bodyText)
                    .foregroundStyle(.white)
            }
            .tint(Color.focusOrange)
        }
    }

    // MARK: - About

    private var aboutSection: some View {
        settingsCard(title: "ABOUT") {
            VStack(spacing: FTSpacing.xs) {
                HStack {
                    Text("Version")
                        .font(FTFont.bodyText)
                        .foregroundStyle(.white)
                    Spacer()
                    Text("2.0.0")
                        .font(FTFont.bodyText)
                        .foregroundStyle(.white.opacity(0.5))
                }
                Divider().overlay(Color.white.opacity(0.1))
                Link(destination: URL(string: "https://focustilt.app/privacy")!) {
                    HStack {
                        Text("Privacy Policy")
                            .font(FTFont.bodyText)
                            .foregroundStyle(.white)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.white.opacity(0.3))
                    }
                }
                Divider().overlay(Color.white.opacity(0.1))
                Link(destination: URL(string: "mailto:support@focustilt.app")!) {
                    HStack {
                        Text("Support")
                            .font(FTFont.bodyText)
                            .foregroundStyle(.white)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.white.opacity(0.3))
                    }
                }
            }
        }
    }

    // MARK: - Card Helper

    private func settingsCard<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: FTSpacing.xs) {
            Text(title)
                .font(FTFont.sectionHeader)
                .tracking(1.5)
                .foregroundStyle(.white.opacity(0.5))
                .padding(.leading, FTSpacing.xxxs)

            VStack(spacing: 0) {
                content()
            }
            .padding(FTSpacing.sm)
            .background(
                RoundedRectangle(cornerRadius: FTLayout.cardCornerRadius)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: FTLayout.cardCornerRadius)
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
        }
    }
}
