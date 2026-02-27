import SwiftUI
import SwiftData

@main
struct FocusTiltApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [FocusSession.self, UserSettings.self])
    }
}
