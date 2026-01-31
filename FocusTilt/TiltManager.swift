import CoreMotion
import Combine

class TiltManager: ObservableObject {
    private let motionManager = CMMotionManager()
    @Published var tiltState: TiltState = .neutral
    @Published var isMonitoring = false
    
    enum TiltState { case faceUp, faceDown, neutral }
    
    func startMonitoring() {
        guard motionManager.isAccelerometerAvailable else { return }
        motionManager.accelerometerUpdateInterval = 0.1
        isMonitoring = true
        motionManager.startAccelerometerUpdates(to: .main) { [weak self] data, _ in
            guard let z = data?.acceleration.z else { return }
            if z > 0.7 { self?.tiltState = .faceUp }
            else if z < -0.7 { self?.tiltState = .faceDown }
            else { self?.tiltState = .neutral }
        }
    }
    
    func stopMonitoring() {
        motionManager.stopAccelerometerUpdates()
        isMonitoring = false
    }
}