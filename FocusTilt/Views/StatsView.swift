import SwiftUI
import Charts

struct StatsView: View {
    @ObservedObject var timerVM: TimerViewModel
    @Environment(\.horizontalSizeClass) private var sizeClass

    var body: some View {
        ZStack {
            Color.deepNavy.ignoresSafeArea()

            ScrollView {
                VStack(spacing: FTSpacing.md) {
                    Text("STATISTICS")
                        .font(FTFont.sectionHeader)
                        .tracking(1.5)
                        .foregroundStyle(.white.opacity(0.5))
                        .padding(.top, FTSpacing.xl)

                    // Summary cards
                    HStack(spacing: FTSpacing.sm) {
                        statCard(title: "Sessions", value: "\(timerVM.completedSessions)", icon: "checkmark.circle.fill", color: .focusOrange)
                        statCard(title: "Focus Time", value: "\(timerVM.completedSessions * Int(timerVM.workDuration / 60))m", icon: "clock.fill", color: .breakTeal)
                    }

                    HStack(spacing: FTSpacing.sm) {
                        statCard(title: "Streak", value: "\(timerVM.currentSessionStreak)/\(timerVM.sessionsBeforeLongBreak)", icon: "flame.fill", color: .accentGold)
                        statCard(title: "Best", value: "\(timerVM.completedSessions)", icon: "trophy.fill", color: .focusOrange)
                    }

                    // Weekly chart placeholder
                    weeklyChart
                        .padding(.top, FTSpacing.sm)

                    Spacer(minLength: 100)
                }
                .padding(.horizontal)
                .frame(maxWidth: FTLayout.maxContentWidth)
                .frame(maxWidth: .infinity)
            }
        }
    }

    private func statCard(title: String, value: String, icon: String, color: Color) -> some View {
        VStack(spacing: FTSpacing.xxs) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)
            Text(value)
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
            Text(title)
                .font(FTFont.caption)
                .foregroundStyle(.white.opacity(0.5))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, FTSpacing.sm)
        .background(
            RoundedRectangle(cornerRadius: FTLayout.cardCornerRadius)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: FTLayout.cardCornerRadius)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
    }

    private var weeklyChart: some View {
        VStack(alignment: .leading, spacing: FTSpacing.xs) {
            Text("THIS WEEK")
                .font(FTFont.sectionHeader)
                .tracking(1.5)
                .foregroundStyle(.white.opacity(0.5))

            Chart {
                ForEach(weekdayData, id: \.day) { item in
                    BarMark(
                        x: .value("Day", item.day),
                        y: .value("Minutes", item.minutes)
                    )
                    .foregroundStyle(Color.focusOrange.gradient)
                    .cornerRadius(4)
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) { _ in
                    AxisValueLabel()
                        .foregroundStyle(.white.opacity(0.5))
                }
            }
            .chartXAxis {
                AxisMarks { _ in
                    AxisValueLabel()
                        .foregroundStyle(.white.opacity(0.5))
                }
            }
            .frame(height: 180)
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

    // Placeholder data until SwiftData is integrated
    private var weekdayData: [(day: String, minutes: Int)] {
        let days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
        let today = Calendar.current.component(.weekday, from: Date())
        // Show today's sessions, rest as 0 until persistence
        return days.enumerated().map { index, day in
            let adjustedIndex = (index + 2) % 7 // Monday = 0
            if adjustedIndex == (today - 1) % 7 {
                return (day, timerVM.completedSessions * Int(timerVM.workDuration / 60))
            }
            return (day, 0)
        }
    }
}
