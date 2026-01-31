# FocusTilt - Advanced iOS Architecture
## Professional App Design Document

---

## 1. Design Philosophy: Liquid Glass + iOS 26

### Visual Design System

```swift
// MARK: - Design Tokens
struct DesignTokens {
    // Liquid Glass Effects (iOS 26+)
    static let glassRegular = GlassEffectStyle.regular
    static let glassProminent = GlassEffectStyle.prominent
    static let glassInteractive = GlassEffectStyle.regular.interactive()
    
    // Colors - System adaptive
    static let accentColor = Color("FocusOrange") // #FF6B35
    static let breakColor = Color("BreakTeal")    // #4ECDC4
    static let backgroundGradient = LinearGradient(
        colors: [.orange.opacity(0.1), .clear],
        startPoint: .top,
        endPoint: .bottom
    )
}

// MARK: - Glass Container Pattern
@available(iOS 26, *)
struct TimerCard: View {
    var body: some View {
        GlassEffectContainer(spacing: 16) {
            VStack(spacing: 16) {
                // Timer Display - Glass surface
                Text("25:00")
                    .font(.system(size: 96, weight: .thin, design: .rounded))
                    .glassEffect(
                        .prominent.tint(.orange.opacity(0.3)),
                        in: .rect(cornerRadius: 24)
                    )
                
                // Controls - Interactive glass
                HStack(spacing: 24) {
                    Button(action: {}) {
                        Image(systemName: "pause.fill")
                            .font(.title2)
                    }
                    .buttonStyle(.glass)
                    
                    Button(action: {}) {
                        Image(systemName: "arrow.clockwise")
                            .font(.title2)
                    }
                    .buttonStyle(.glassProminent)
                }
            }
            .padding(24)
        }
    }
}

// Fallback for iOS 25 and earlier
struct TimerCardLegacy: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("25:00")
                .font(.system(size: 96, weight: .thin, design: .rounded))
                .padding(32)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
            
            HStack(spacing: 24) {
                Button(action: {}) {
                    Image(systemName: "pause.fill")
                }
                .buttonStyle(.bordered)
                
                Button(action: {}) {
                    Image(systemName: "arrow.clockwise")
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding(24)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
    }
}
```

### Adaptive Layout

```swift
// MARK: - Responsive Design
struct AdaptiveTimerView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    
    var body: some View {
        Group {
            if horizontalSizeClass == .compact {
                // iPhone portrait
                CompactTimerLayout()
            } else if verticalSizeClass == .compact {
                // iPhone landscape
                LandscapeTimerLayout()
            } else {
                // iPad or large iPhone
                RegularTimerLayout()
            }
        }
    }
}

// Dynamic Type Support
struct AccessibleTimerText: View {
    let text: String
    
    var body: some View {
        Text(text)
            .font(.system(size: 96, weight: .thin, design: .rounded))
            .minimumScaleFactor(0.5)
            .lineLimit(1)
            .accessibilityTextContentType(.timer)
    }
}
```

---

## 2. iOS Ecosystem Integration

### Live Activities (iOS 16.1+)

```swift
// MARK: - Live Activity for Lock Screen
import ActivityKit

struct FocusTiltAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var endTime: Date
        var mode: TimerMode
        var progress: Double
    }
    
    var timerName: String
}

@available(iOS 16.1, *)
class LiveActivityManager {
    static let shared = LiveActivityManager()
    private var currentActivity: Activity<FocusTiltAttributes>?
    
    func startActivity(endTime: Date, mode: TimerMode) {
        let attributes = FocusTiltAttributes(timerName: "Focus")
        let contentState = FocusTiltAttributes.ContentState(
            endTime: endTime,
            mode: mode,
            progress: 0.0
        )
        
        do {
            currentActivity = try Activity.request(
                attributes: attributes,
                contentState: contentState,
                pushType: nil
            )
        } catch {
            print("Live Activity error: \(error)")
        }
    }
    
    func updateActivity(progress: Double) {
        guard let activity = currentActivity else { return }
        
        Task {
            let updatedState = FocusTiltAttributes.ContentState(
                endTime: activity.contentState.endTime,
                mode: activity.contentState.mode,
                progress: progress
            )
            await activity.update(using: updatedState)
        }
    }
    
    func endActivity() {
        guard let activity = currentActivity else { return }
        
        Task {
            await activity.end(dismissalPolicy: .default)
        }
    }
}

// Live Activity Widget Extension
@available(iOS 16.1, *)
struct FocusTiltLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: FocusTiltAttributes.self) { context in
            // Lock Screen / Notification Center
            LiveActivityView(context: context)
                .glassEffect(.regular, in: .rect(cornerRadius: 20))
        } dynamicIsland: { context in
            // Dynamic Island
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: context.state.mode == .work ? "briefcase.fill" : "cup.and.saucer.fill")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(timerInterval: Date()...context.state.endTime, countsDown: true)
                        .font(.caption)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    ProgressView(value: context.state.progress)
                        .tint(context.state.mode == .work ? .orange : .teal)
                }
            } compactLeading: {
                Image(systemName: context.state.mode == .work ? "briefcase.fill" : "cup.and.saucer.fill")
            } compactTrailing: {
                Text(timerInterval: Date()...context.state.endTime, countsDown: true)
                    .font(.caption2)
            } minimal: {
                Image(systemName: "timer")
            }
        }
    }
}
```

### Home Screen Widgets

```swift
// MARK: - Widget Family
struct FocusTiltWidget: Widget {
    let kind: String = "FocusTiltWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: TimerProvider()) { entry in
            FocusTiltWidgetView(entry: entry)
        }
        .configurationDisplayName("Focus Timer")
        .description("See your current timer at a glance")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryInline, .accessoryCircular])
    }
}

struct TimerProvider: TimelineProvider {
    func placeholder(in context: Context) -> TimerEntry {
        TimerEntry(date: Date(), mode: .work, timeRemaining: 1500)
    }
    
    func getSnapshot(in context: Context, completion: @escaping (TimerEntry) -> ()) {
        let entry = TimerEntry(date: Date(), mode: .work, timeRemaining: 1500)
        completion(entry)
    }
    
    func getTimeline(in context: Context, completion: @escaping (Timeline<TimerEntry>) -> ()) {
        var entries: [TimerEntry] = []
        let currentDate = Date()
        
        // Update every minute
        for minuteOffset in 0..<60 {
            let entryDate = Calendar.current.date(byAdding: .minute, value: minuteOffset, to: currentDate)!
            let entry = TimerEntry(date: entryDate, mode: .work, timeRemaining: 1500 - (minuteOffset * 60))
            entries.append(entry)
        }
        
        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }
}

struct FocusTiltWidgetView: View {
    var entry: TimerProvider.Entry
    @Environment(\.widgetFamily) var family
    
    var body: some View {
        switch family {
        case .systemSmall:
            SmallWidgetView(entry: entry)
        case .systemMedium:
            MediumWidgetView(entry: entry)
        case .accessoryInline:
            InlineWidgetView(entry: entry)
        case .accessoryCircular:
            CircularWidgetView(entry: entry)
        default:
            SmallWidgetView(entry: entry)
        }
    }
}
```

### Siri Shortcuts

```swift
// MARK: - App Intents (iOS 16+)
import AppIntents

struct StartFocusTimerIntent: AppIntent {
    static var title: LocalizedStringResource = "Start Focus Timer"
    static var description = IntentDescription("Starts a focus timer session")
    
    @Parameter(title: "Duration", description: "Focus duration in minutes")
    var duration: Int
    
    static var parameterSummary: some ParameterSummary {
        Summary("Start a \($duration) minute focus timer")
    }
    
    @MainActor
    func perform() async throws -> some IntentResult {
        let timerManager = TimerManager.shared
        timerManager.startWorkTimer(minutes: duration)
        return .result()
    }
}

struct StartBreakTimerIntent: AppIntent {
    static var title: LocalizedStringResource = "Start Break Timer"
    static var description = IntentDescription("Starts a break timer session")
    
    @MainActor
    func perform() async throws -> some IntentResult {
        let timerManager = TimerManager.shared
        timerManager.startBreakTimer()
        return .result()
    }
}

// Siri Suggestions Provider
struct FocusTiltShortcutsProvider: AppShortcutsProvider {
    @AppShortcutsBuilder
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: StartFocusTimerIntent(),
            phrases: [
                "Start a focus timer in FocusTilt",
                "Begin focusing with FocusTilt",
                "Start working with FocusTilt"
            ]
        )
        
        AppShortcut(
            intent: StartBreakTimerIntent(),
            phrases: [
                "Start a break in FocusTilt",
                "Take a break with FocusTilt",
                "Begin break timer"
            ]
        )
    }
}
```

### CoreMotion Tilt Detection

```swift
// MARK: - Advanced Tilt Manager
import CoreMotion
import Combine

class TiltManager: ObservableObject {
    private let motionManager = CMMotionManager()
    private var cancellables = Set<AnyCancellable>()
    
    @Published var tiltState: TiltState = .neutral
    @Published var isMonitoring = false
    
    enum TiltState {
        case faceUp      // Face up (start work)
        case faceDown    // Face down (start break)
        case neutral     // In between
    }
    
    private let tiltThreshold: Double = 0.7
    
    func startMonitoring() {
        guard motionManager.isAccelerometerAvailable else { return }
        
        motionManager.accelerometerUpdateInterval = 0.1
        isMonitoring = true
        
        motionManager.startAccelerometerUpdates(to: .main) { [weak self] data, error in
            guard let data = data else { return }
            
            let z = data.acceleration.z
            
            // Determine tilt state
            if z > self?.tiltThreshold ?? 0.7 {
                self?.tiltState = .faceUp
            } else if z < -(self?.tiltThreshold ?? 0.7) {
                self?.tiltState = .faceDown
            } else {
                self?.tiltState = .neutral
            }
        }
    }
    
    func stopMonitoring() {
        motionManager.stopAccelerometerUpdates()
        isMonitoring = false
    }
}
```

---

## 3. StoreKit 2 - In-App Purchases

```swift
// MARK: - StoreKit 2 Implementation
import StoreKit

enum ProductID: String, CaseIterable {
    case premiumUnlock = "com.focustilt.premium"
    case tipSmall = "com.focustilt.tip.small"
    case tipMedium = "com.focustilt.tip.medium"
    case tipLarge = "com.focustilt.tip.large"
}

@MainActor
class StoreManager: ObservableObject {
    static let shared = StoreManager()
    
    @Published var products: [Product] = []
    @Published var purchasedProductIDs: Set<String> = []
    @Published var isPremium = false
    
    private var updates: Task<Void, Never>?
    
    init() {
        updates = observeTransactionUpdates()
    }
    
    // MARK: - Product Loading
    func loadProducts() async {
        do {
            products = try await Product.products(for: ProductID.allCases.map { $0.rawValue })
        } catch {
            print("Failed to load products: \(error)")
        }
    }
    
    // MARK: - Purchase
    func purchase(_ product: Product) async throws {
        let result = try await product.purchase()
        
        switch result {
        case .success(let verification):
            let transaction = try checkVerified(verification)
            await transaction.finish()
            await updatePurchasedProducts()
            
        case .userCancelled:
            throw StoreError.userCancelled
            
        case .pending:
            throw StoreError.pending
            
        @unknown default:
            throw StoreError.unknown
        }
    }
    
    // MARK: - Restore
    func restorePurchases() async {
        for await result in Transaction.currentEntitlements {
            guard case .verified(let transaction) = result else { continue }
            await transaction.finish()
        }
        await updatePurchasedProducts()
    }
    
    // MARK: - Helpers
    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified:
            throw StoreError.failedVerification
        case .verified(let safe):
            return safe
        }
    }
    
    private func updatePurchasedProducts() async {
        var purchased: Set<String> = []
        
        for await result in Transaction.currentEntitlements {
            if case .verified(let transaction) = result {
                purchased.insert(transaction.productID)
            }
        }
        
        purchasedProductIDs = purchased
        isPremium = purchased.contains(ProductID.premiumUnlock.rawValue)
    }
    
    private func observeTransactionUpdates() -> Task<Void, Never> {
        Task(priority: .background) { [unowned self] in
            for await _ in Transaction.updates {
                await self.updatePurchasedProducts()
            }
        }
    }
}

enum StoreError: Error {
    case userCancelled
    case pending
    case failedVerification
    case unknown
}

// MARK: - Premium Features Gating
struct PremiumFeature<Content: View>: View {
    @EnvironmentObject var store: StoreManager
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        if store.isPremium {
            content
        } else {
            LockedFeatureView()
        }
    }
}

struct LockedFeatureView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "lock.fill")
                .font(.largeTitle)
                .foregroundStyle(.secondary)
            
            Text("Premium Feature")
                .font(.headline)
            
            Text("Upgrade to unlock")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Button("Upgrade") {
                // Show upgrade sheet
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .glassEffect(.regular, in: .rect(cornerRadius: 16))
    }
}
```

---

## 4. SwiftData Persistence

```swift
// MARK: - Data Models
import SwiftData

@Model
class FocusSession {
    var startTime: Date
    var endTime: Date
    var duration: TimeInterval
    var mode: SessionMode
    var wasCompleted: Bool
    var notes: String?
    
    enum SessionMode: String, Codable {
        case work
        case shortBreak
        case longBreak
    }
    
    init(startTime: Date, endTime: Date, duration: TimeInterval, mode: SessionMode, wasCompleted: Bool, notes: String? = nil) {
        self.startTime = startTime
        self.endTime = endTime
        self.duration = duration
        self.mode = mode
        self.wasCompleted = wasCompleted
        self.notes = notes
    }
}

@Model
class UserSettings {
    var workDuration: TimeInterval
    var shortBreakDuration: TimeInterval
    var longBreakDuration: TimeInterval
    var sessionsBeforeLongBreak: Int
    var soundEnabled: Bool
    var hapticEnabled: Bool
    
    init() {
        self.workDuration = 25 * 60  // 25 minutes
        self.shortBreakDuration = 5 * 60
        self.longBreakDuration = 15 * 60
        self.sessionsBeforeLongBreak = 4
        self.soundEnabled = true
        self.hapticEnabled = true
    }
}

// MARK: - SwiftData Container
@main
struct FocusTiltApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [FocusSession.self, UserSettings.self])
    }
}

// MARK: - Statistics Queries
extension FocusSession {
    static func todaySessions() -> FetchDescriptor<FocusSession> {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: Date())
        
        var descriptor = FetchDescriptor<FocusSession>(
            predicate: #Predicate { session in
                session.startTime >= startOfDay
            },
            sortBy: [SortDescriptor(\.startTime, order: .reverse)]
        )
        return descriptor
    }
    
    static func weeklyStats() -> FetchDescriptor<FocusSession> {
        let calendar = Calendar.current
        let oneWeekAgo = calendar.date(byAdding: .day, value: -7, to: Date())!
        
        var descriptor = FetchDescriptor<FocusSession>(
            predicate: #Predicate { session in
                session.startTime >= oneWeekAgo
            }
        )
        return descriptor
    }
}
```

---

## 5. Complete Architecture

```
FocusTilt/
├── FocusTilt.xcodeproj
├── FocusTilt/
│   ├── App/
│   │   ├── FocusTiltApp.swift
│   │   └── AppDelegate.swift
│   ├── Views/
│   │   ├── ContentView.swift
│   │   ├── TimerView/
│   │   │   ├── TimerView.swift
│   │   │   ├── TimerDisplay.swift
│   │   │   └── TimerControls.swift
│   │   ├── StatsView/
│   │   │   ├── StatsView.swift
│   │   │   ├── DailyChart.swift
│   │   │   └── WeeklySummary.swift
│   │   ├── SettingsView/
│   │   │   ├── SettingsView.swift
│   │   │   ├── DurationSettings.swift
│   │   │   └── PremiumSettings.swift
│   │   └── Components/
│   │       ├── GlassCard.swift
│   │       ├── TiltIndicator.swift
│   │       └── ModeBadge.swift
│   ├── ViewModels/
│   │   ├── TimerViewModel.swift
│   │   ├── StatsViewModel.swift
│   │   └── SettingsViewModel.swift
│   ├── Managers/
│   │   ├── TiltManager.swift
│   │   ├── SoundManager.swift
│   │   ├── StoreManager.swift
│   │   ├── LiveActivityManager.swift
│   │   └── NotificationManager.swift
│   ├── Models/
│   │   ├── FocusSession.swift
│   │   ├── UserSettings.swift
│   │   └── AppIntents.swift
│   ├── Design/
│   │   ├── DesignTokens.swift
│   │   ├── GlassStyles.swift
│   │   └── Animations.swift
│   └── Resources/
│       ├── Assets.xcassets
│       ├── Sounds/
│       └── Localizable.strings
├── FocusTiltWidget/
│   ├── FocusTiltWidget.swift
│   ├── TimerWidgetView.swift
│   └── Provider.swift
├── FocusTiltLiveActivity/
│   └── FocusTiltLiveActivity.swift
└── Tests/
    ├── UnitTests/
    └── UITests/
```

---

## 6. Premium Feature Matrix

| Feature | Free | Premium |
|---------|------|---------|
| Basic Timer | ✅ | ✅ |
| Tilt Detection | ✅ | ✅ |
| Session History | Last 7 days | Unlimited |
| Statistics | Basic | Advanced + Export |
| Widgets | 1 style | All styles |
| Live Activities | ✅ | ✅ |
| Custom Durations | ❌ | ✅ |
| Custom Sounds | ❌ | ✅ |
| Themes | 2 | 10+ |
| Siri Shortcuts | Basic | Advanced |
| iCloud Sync | ❌ | ✅ |

**Premium Price:** $2.99 one-time (or $0.99/month subscription)

---

This architecture demonstrates:
- ✅ **Liquid Glass** design (iOS 26+)
- ✅ **iOS Ecosystem** (Widgets, Live Activities, Siri)
- ✅ **StoreKit 2** (Modern IAP)
- ✅ **SwiftData** (Native persistence)
- ✅ **Accessibility** (Dynamic Type, VoiceOver)
- ✅ **Adaptive Layout** (iPhone/iPad)

**Ready to build with Ralph?** 🦞📱