import SwiftUI

// MARK: - Color Palette

extension Color {
    static let focusOrange = Color(red: 1.0, green: 0.42, blue: 0.21)      // #FF6B35
    static let breakTeal = Color(red: 0.31, green: 0.80, blue: 0.77)       // #4ECDC4
    static let deepNavy = Color(red: 0.10, green: 0.10, blue: 0.18)        // #1A1A2E
    static let midnightBlue = Color(red: 0.09, green: 0.13, blue: 0.24)    // #16213E
    static let accentGold = Color(red: 0.96, green: 0.65, blue: 0.14)      // #F5A623
    static let surfaceGlass = Color.white.opacity(0.08)
}

// MARK: - Typography

struct FTFont {
    static func timerDisplay(_ size: CGFloat = 80) -> Font {
        .system(size: size, weight: .thin, design: .rounded)
    }
    static let sectionHeader: Font = .system(size: 13, weight: .bold, design: .rounded)
    static let bodyText: Font = .system(size: 16, weight: .regular, design: .rounded)
    static let caption: Font = .system(size: 12, weight: .medium, design: .rounded)
}

// MARK: - Spacing

struct FTSpacing {
    static let xxxs: CGFloat = 4
    static let xxs: CGFloat = 8
    static let xs: CGFloat = 12
    static let sm: CGFloat = 16
    static let md: CGFloat = 24
    static let lg: CGFloat = 32
    static let xl: CGFloat = 48
}

// MARK: - Layout

struct FTLayout {
    static let maxContentWidth: CGFloat = 500
    static let cornerRadius: CGFloat = 20
    static let cardCornerRadius: CGFloat = 16
}

// MARK: - Theme Colors for Modes

struct ModeColors {
    let primary: Color
    let secondary: Color
    let gradientTop: Color
    let gradientBottom: Color

    static func forMode(_ mode: TimerViewModel.TimerMode, theme: TimerViewModel.AppTheme) -> ModeColors {
        switch theme {
        case .auto:
            return mode == .work
                ? ModeColors(primary: .focusOrange, secondary: .breakTeal, gradientTop: .focusOrange.opacity(0.4), gradientBottom: .deepNavy)
                : ModeColors(primary: .breakTeal, secondary: .focusOrange, gradientTop: .breakTeal.opacity(0.4), gradientBottom: .deepNavy)
        case .dark:
            return ModeColors(primary: .pink, secondary: .cyan, gradientTop: .pink.opacity(0.3), gradientBottom: .deepNavy)
        case .forest:
            return ModeColors(primary: .green, secondary: .yellow, gradientTop: .green.opacity(0.3), gradientBottom: .deepNavy)
        case .ocean:
            return ModeColors(primary: .cyan, secondary: .blue, gradientTop: .cyan.opacity(0.3), gradientBottom: .deepNavy)
        case .sunset:
            return ModeColors(primary: .pink, secondary: .orange, gradientTop: .pink.opacity(0.3), gradientBottom: .deepNavy)
        case .light:
            return ModeColors(primary: .blue, secondary: .purple, gradientTop: .blue.opacity(0.2), gradientBottom: Color(.systemBackground))
        }
    }
}
