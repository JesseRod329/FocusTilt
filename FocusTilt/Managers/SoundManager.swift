import AVFoundation
import UIKit

struct SoundManager {
    static func playSound(_ sound: TimerViewModel.AlarmSound) {
        guard sound != .none, let soundID = sound.systemSoundID else { return }
        AudioServicesPlaySystemSound(soundID)
    }

    static func playHaptic() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}
