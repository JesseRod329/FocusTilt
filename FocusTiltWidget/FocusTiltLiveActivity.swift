import ActivityKit
import WidgetKit
import SwiftUI

struct FocusTiltLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: FocusTiltAttributes.self) { context in
            // Lock screen view
            lockScreenView(context: context)
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded view
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: iconForMode(context.state.mode))
                        .font(.title2)
                        .foregroundStyle(colorForMode(context.state.mode))
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(context.state.endTime, style: .timer)
                        .font(.system(size: 20, weight: .semibold, design: .rounded))
                        .monospacedDigit()
                        .foregroundStyle(.white)
                        .frame(width: 80)
                }
                DynamicIslandExpandedRegion(.center) {
                    Text(labelForMode(context.state.mode))
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(colorForMode(context.state.mode))
                }
                DynamicIslandExpandedRegion(.bottom) {
                    ProgressView(value: context.state.progress)
                        .tint(colorForMode(context.state.mode))
                        .padding(.horizontal)
                }
            } compactLeading: {
                Image(systemName: iconForMode(context.state.mode))
                    .foregroundStyle(colorForMode(context.state.mode))
            } compactTrailing: {
                Text(context.state.endTime, style: .timer)
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .monospacedDigit()
                    .frame(width: 56)
            } minimal: {
                Image(systemName: iconForMode(context.state.mode))
                    .foregroundStyle(colorForMode(context.state.mode))
            }
        }
    }

    @ViewBuilder
    private func lockScreenView(context: ActivityViewContext<FocusTiltAttributes>) -> some View {
        HStack(spacing: 16) {
            Image(systemName: iconForMode(context.state.mode))
                .font(.title)
                .foregroundStyle(colorForMode(context.state.mode))

            VStack(alignment: .leading, spacing: 4) {
                Text(labelForMode(context.state.mode))
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(colorForMode(context.state.mode))

                ProgressView(value: context.state.progress)
                    .tint(colorForMode(context.state.mode))
            }

            Spacer()

            Text(context.state.endTime, style: .timer)
                .font(.system(size: 28, weight: .thin, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(.white)
        }
        .padding()
        .background(Color.black.opacity(0.8))
    }

    private func iconForMode(_ mode: String) -> String {
        switch mode {
        case "work": return "flame.fill"
        case "shortBreak": return "cup.and.saucer.fill"
        case "longBreak": return "moon.fill"
        default: return "timer"
        }
    }

    private func labelForMode(_ mode: String) -> String {
        switch mode {
        case "work": return "FOCUS TIME"
        case "shortBreak": return "SHORT BREAK"
        case "longBreak": return "LONG BREAK"
        default: return "TIMER"
        }
    }

    private func colorForMode(_ mode: String) -> Color {
        switch mode {
        case "work": return Color(red: 1.0, green: 0.42, blue: 0.21)
        case "shortBreak", "longBreak": return Color(red: 0.31, green: 0.80, blue: 0.77)
        default: return .white
        }
    }
}
