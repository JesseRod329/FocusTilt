# FocusTilt

FocusTilt is a professional iOS focus timer app with tilt detection.

## Setup Instructions

1. **Create a New Xcode Project**:
   - Open Xcode.
   - Select "Create a new Xcode project".
   - Choose **App** (iOS).
   - Name it `FocusTilt`.
   - Interface: **SwiftUI**.
   - Language: **Swift**.

2. **Import Files**:
   - Delete the default `ContentView.swift` and `FocusTiltApp.swift` created by Xcode.
   - Drag and drop the following files from this folder into your Xcode project navigator (ensure "Copy items if needed" is checked):
     - `FocusTiltApp.swift`
     - `ContentView.swift`
     - `TimerViewModel.swift`
     - `TiltManager.swift`

3. **Configure Permissions**:
   - Open your target's **Info** tab (or `Info.plist`).
   - Add the key: **Privacy - Motion Usage Description** (`NSMotionUsageDescription`).
   - Value: "FocusTilt uses motion data to detect when your device is face down to start the timer."
   - *Note: I have provided a sample `Info.plist` you can reference.*

4. **Run**:
   - Build and run on a Simulator or Device.
   - **Note**: Tilt detection (Accelerometer) works best on a real device. Simulators do not simulate `CMMotionManager` data by default without specific debug settings or external tools.

## Features

- **Work/Break Timer**: 25min / 5min defaults.
- **Tilt Logic**: Place device **Face Down** to automatically start the timer. Lift it to pause.
- **Visuals**: Large, clear timer display.
