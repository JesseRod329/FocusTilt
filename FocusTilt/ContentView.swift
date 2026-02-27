import SwiftUI
import SwiftData

struct ContentView: View {
    @StateObject private var timerVM = TimerViewModel()
    @StateObject private var tiltManager = TiltManager()
    @StateObject private var storeManager = StoreManager()
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    @State private var selectedTab: Tab = .timer
    @Environment(\.modelContext) private var modelContext

    enum Tab: String {
        case timer, stats, settings
    }

    var body: some View {
        Group {
            if !hasSeenOnboarding {
                OnboardingView(hasSeenOnboarding: $hasSeenOnboarding)
            } else {
                mainTabView
            }
        }
        .onAppear { timerVM.configure(with: modelContext) }
    }

    private var mainTabView: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .timer:
                    TimerView(timerVM: timerVM, tiltManager: tiltManager)
                case .stats:
                    StatsView(timerVM: timerVM)
                case .settings:
                    SettingsView(timerVM: timerVM, storeManager: storeManager)
                }
            }

            tabBar
        }
    }

    private var tabBar: some View {
        HStack(spacing: 0) {
            tabButton(tab: .timer, icon: "timer", label: "Timer")
            tabButton(tab: .stats, icon: "chart.bar.fill", label: "Stats")
            tabButton(tab: .settings, icon: "gearshape.fill", label: "Settings")
        }
        .padding(.horizontal, FTSpacing.md)
        .padding(.top, FTSpacing.xs)
        .padding(.bottom, FTSpacing.xxs)
        .background(
            RoundedRectangle(cornerRadius: FTLayout.cornerRadius)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: FTLayout.cornerRadius)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.3), radius: 15, y: -5)
        )
        .padding(.horizontal)
        .padding(.bottom, 4)
    }

    private func tabButton(tab: Tab, icon: String, label: String) -> some View {
        Button(action: {
            withAnimation(FTAnimation.snappy) { selectedTab = tab }
        }) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                Text(label)
                    .font(.system(size: 10, weight: .medium))
            }
            .foregroundStyle(selectedTab == tab ? .white : .white.opacity(0.4))
            .frame(maxWidth: .infinity)
        }
    }
}
