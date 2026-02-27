import SwiftUI

struct TiltIndicator: View {
    let state: TiltManager.TiltState

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: iconForState(state))
                .font(.title3)
            Text(textForState(state))
                .font(FTFont.caption)
        }
        .foregroundStyle(.white.opacity(0.8))
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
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
        case .faceUp: return "Face Up - Work"
        case .faceDown: return "Face Down - Break"
        case .neutral: return "Place Phone Flat"
        }
    }
}
