import SwiftUI
import WidgetKit

struct TimerWidgetView: View {
    let entry: TimerWidgetEntry
    @Environment(\.widgetFamily) var family

    private var modeColor: Color {
        entry.mode == "work"
            ? Color(red: 1.0, green: 0.42, blue: 0.21)
            : Color(red: 0.31, green: 0.80, blue: 0.77)
    }

    private var modeLabel: String {
        switch entry.mode {
        case "work": return "FOCUS"
        case "shortBreak": return "BREAK"
        case "longBreak": return "LONG BREAK"
        default: return "READY"
        }
    }

    private var timeString: String {
        let mins = Int(entry.timeRemaining) / 60
        let secs = Int(entry.timeRemaining) % 60
        return String(format: "%02d:%02d", mins, secs)
    }

    var body: some View {
        switch family {
        case .systemSmall:
            smallWidget
        case .systemMedium:
            mediumWidget
        case .accessoryCircular:
            circularWidget
        default:
            smallWidget
        }
    }

    private var smallWidget: some View {
        VStack(spacing: 8) {
            Image(systemName: entry.mode == "work" ? "flame.fill" : "cup.and.saucer.fill")
                .font(.title2)
                .foregroundStyle(modeColor)

            Text(entry.isRunning ? timeString : "Ready")
                .font(.system(size: 28, weight: .thin, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(.white)

            Text(modeLabel)
                .font(.system(size: 10, weight: .bold, design: .rounded))
                .tracking(1)
                .foregroundStyle(modeColor.opacity(0.8))
        }
    }

    private var mediumWidget: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: entry.mode == "work" ? "flame.fill" : "cup.and.saucer.fill")
                    .font(.title2)
                    .foregroundStyle(modeColor)

                Text(modeLabel)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .tracking(1)
                    .foregroundStyle(modeColor.opacity(0.8))

                Text("\(entry.sessionsCompleted) sessions")
                    .font(.system(size: 11, design: .rounded))
                    .foregroundStyle(.white.opacity(0.5))
            }

            Spacer()

            Text(entry.isRunning ? timeString : "Ready")
                .font(.system(size: 40, weight: .thin, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(.white)
        }
        .padding(.horizontal, 4)
    }

    private var circularWidget: some View {
        ZStack {
            AccessoryWidgetBackground()
            VStack(spacing: 2) {
                Image(systemName: entry.mode == "work" ? "flame.fill" : "cup.and.saucer.fill")
                    .font(.caption)
                Text(entry.isRunning ? timeString : "--:--")
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .monospacedDigit()
            }
        }
    }
}
