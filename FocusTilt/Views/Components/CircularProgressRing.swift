import SwiftUI

struct CircularProgressRing: View {
    let progress: Double // 0.0 to 1.0
    let primaryColor: Color
    let secondaryColor: Color
    var lineWidth: CGFloat = 12
    var size: CGFloat = 280

    var body: some View {
        ZStack {
            // Track
            Circle()
                .stroke(Color.white.opacity(0.1), lineWidth: lineWidth)

            // Progress
            Circle()
                .trim(from: 0, to: CGFloat(progress))
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [primaryColor, secondaryColor, primaryColor]),
                        center: .center,
                        startAngle: .degrees(0),
                        endAngle: .degrees(360)
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(FTAnimation.ringProgress, value: progress)

            // Glow at the tip
            Circle()
                .fill(primaryColor)
                .frame(width: lineWidth, height: lineWidth)
                .offset(y: -size / 2)
                .rotationEffect(.degrees(360 * progress - 90))
                .shadow(color: primaryColor.opacity(0.6), radius: 8)
                .opacity(progress > 0.01 ? 1 : 0)
                .animation(FTAnimation.ringProgress, value: progress)
        }
        .frame(width: size, height: size)
    }
}
