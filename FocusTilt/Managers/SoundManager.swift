import AVFoundation
import UIKit

struct SoundManager {
    static func playSound(_ sound: TimerViewModel.AlarmSound) {
        guard sound != .none, let soundID = sound.systemSoundID else { return }
        AudioServicesPlaySystemSound(soundID)
    }

    // MARK: - Haptic Choreography

    static func hapticStart() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
    }

    static func hapticPause() {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
    }

    static func hapticComplete() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }

    static func hapticModeSwitch() {
        let generator = UIImpactFeedbackGenerator(style: .heavy)
        generator.impactOccurred()
    }

    static func hapticReset() {
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
    }
}
