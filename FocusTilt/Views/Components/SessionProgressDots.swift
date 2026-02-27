import SwiftUI

struct SessionProgressDots: View {
    let current: Int
    let total: Int
    let color: Color

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<total, id: \.self) { index in
                Circle()
                    .fill(index < current ? color : Color.white.opacity(0.3))
                    .frame(width: 10, height: 10)
                    .scaleEffect(index < current ? 1.2 : 1.0)
                    .animation(FTAnimation.snappy, value: current)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(
            Capsule()
                .fill(.ultraThinMaterial)
                .overlay(
                    Capsule()
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
    }
}
