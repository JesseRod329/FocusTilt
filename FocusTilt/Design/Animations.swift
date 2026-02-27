import SwiftUI

struct FTAnimation {
    static let snappy: Animation = .spring(response: 0.3, dampingFraction: 0.7)
    static let smooth: Animation = .spring(response: 0.5, dampingFraction: 0.8)
    static let bouncy: Animation = .spring(response: 0.4, dampingFraction: 0.6)
    static let modeSwitch: Animation = .spring(response: 0.6, dampingFraction: 0.75)
    static let ringProgress: Animation = .easeInOut(duration: 0.8)
}

// MARK: - Matched Geometry IDs

enum FTGeometryID: String {
    case timerRing
    case modeBadge
    case sessionDots
}
