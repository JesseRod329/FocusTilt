import SwiftUI
import Charts
import SwiftData

struct StatsView: View {
    @ObservedObject var timerVM: TimerViewModel
    @Environment(\.horizontalSizeClass) private var sizeClass
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \FocusSession.startTime, order: .reverse) private var allSessions: [FocusSession]

    private var todaysSessions: [FocusSession] {
        let today = Calendar.current.startOfDay(for: Date())
        return allSessions.filter { $0.startTime >= today && $0.mode == "work" && $0.wasCompleted }
    }

    private var totalFocusMinutes: Int {
        todaysSessions.reduce(0) { $0 + Int($1.duration / 60) }
    }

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

                    HStack(spacing: FTSpacing.sm) {
                        statCard(title: "Sessions", value: "\(todaysSessions.count)", icon: "checkmark.circle.fill", color: Color.focusOrange)
                        statCard(title: "Focus Time", value: "\(totalFocusMinutes)m", icon: "clock.fill", color: Color.breakTeal)
                    }

                    HStack(spacing: FTSpacing.sm) {
                        statCard(title: "Streak", value: "\(timerVM.currentSessionStreak)/\(timerVM.sessionsBeforeLongBreak)", icon: "flame.fill", color: Color.accentGold)
                        statCard(title: "Total", value: "\(allSessions.filter { $0.mode == "work" && $0.wasCompleted }.count)", icon: "trophy.fill", color: Color.focusOrange)
                    }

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

    private var weekdayData: [(day: String, minutes: Int)] {
        let calendar = Calendar.current
        let today = Date()
        let dayNames = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]

        return (0..<7).map { offset in
            let date = calendar.date(byAdding: .day, value: -(6 - offset), to: today)!
            let startOfDay = calendar.startOfDay(for: date)
            let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay)!
            let dayIndex = calendar.component(.weekday, from: date) - 1

            let minutes = allSessions
                .filter { $0.startTime >= startOfDay && $0.startTime < endOfDay && $0.mode == "work" && $0.wasCompleted }
                .reduce(0) { $0 + Int($1.duration / 60) }

            return (dayNames[dayIndex], minutes)
        }
    }
}
