import SwiftUI

struct OnboardingView: View {
    @Binding var hasSeenOnboarding: Bool
    @State private var currentPage = 0

    var body: some View {
        ZStack {
            Color.deepNavy.ignoresSafeArea()

            TabView(selection: $currentPage) {
                welcomePage.tag(0)
                tiltFocusPage.tag(1)
                flipBreakPage.tag(2)
                letsGoPage.tag(3)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
        }
    }

    // MARK: - Pages

    private var welcomePage: some View {
        VStack(spacing: FTSpacing.md) {
            Spacer()
            Image(systemName: "timer")
                .font(.system(size: 80))
                .foregroundStyle(Color.focusOrange)
                .shadow(color: Color.focusOrange.opacity(0.5), radius: 20)

            Text("Focus Tilt")
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text("A Pomodoro timer that responds\nto how you hold your phone.")
                .font(FTFont.bodyText)
                .foregroundStyle(.white.opacity(0.7))
                .multilineTextAlignment(.center)
            Spacer()
            Spacer()
        }
        .padding()
    }

    private var tiltFocusPage: some View {
        VStack(spacing: FTSpacing.md) {
            Spacer()
            ZStack {
                Circle()
                    .fill(Color.focusOrange.opacity(0.15))
                    .frame(width: 200, height: 200)
                Image(systemName: "iphone.gen3")
                    .font(.system(size: 80))
                    .foregroundStyle(Color.focusOrange)
                    .rotationEffect(.degrees(0))
            }

            Text("Tilt to Focus")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text("Place your phone face-up on a surface\nto start your focus session.")
                .font(FTFont.bodyText)
                .foregroundStyle(.white.opacity(0.7))
                .multilineTextAlignment(.center)
            Spacer()
            Spacer()
        }
        .padding()
    }

    private var flipBreakPage: some View {
        VStack(spacing: FTSpacing.md) {
            Spacer()
            ZStack {
                Circle()
                    .fill(Color.breakTeal.opacity(0.15))
                    .frame(width: 200, height: 200)
                Image(systemName: "iphone.gen3")
                    .font(.system(size: 80))
                    .foregroundStyle(Color.breakTeal)
                    .rotationEffect(.degrees(180))
            }

            Text("Flip to Break")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text("Turn your phone face-down\nwhen it's time for a break.")
                .font(FTFont.bodyText)
                .foregroundStyle(.white.opacity(0.7))
                .multilineTextAlignment(.center)
            Spacer()
            Spacer()
        }
        .padding()
    }

    private var letsGoPage: some View {
        VStack(spacing: FTSpacing.md) {
            Spacer()
            Image(systemName: "sparkles")
                .font(.system(size: 60))
                .foregroundStyle(Color.accentGold)

            Text("Ready to Focus")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text("Your focus sessions are tracked\nand your settings are saved.")
                .font(FTFont.bodyText)
                .foregroundStyle(.white.opacity(0.7))
                .multilineTextAlignment(.center)

            Spacer()

            Button(action: { hasSeenOnboarding = true }) {
                Text("Let's Go")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        Capsule()
                            .fill(Color.focusOrange)
                            .shadow(color: Color.focusOrange.opacity(0.4), radius: 10)
                    )
            }
            .padding(.horizontal, FTSpacing.lg)
            .padding(.bottom, FTSpacing.xl)
        }
        .padding()
    }
}
