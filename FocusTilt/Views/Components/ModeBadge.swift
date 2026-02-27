import SwiftUI

struct ModeBadge: View {
    let mode: TimerViewModel.TimerMode
    let color: Color

    var body: some View {
        Text(modeText)
            .font(.system(size: 13, weight: .bold, design: .rounded))
            .tracking(1.5)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .foregroundStyle(.white)
            .background(
                Capsule()
                    .fill(color.opacity(0.8))
                    .overlay(
                        Capsule()
                            .stroke(color.opacity(0.5), lineWidth: 1)
                    )
                    .shadow(color: color.opacity(0.4), radius: 8)
            )
    }

    private var modeText: String {
        switch mode {
        case .work: return "FOCUS TIME"
        case .shortBreak: return "SHORT BREAK"
        case .longBreak: return "LONG BREAK"
        }
    }
}
