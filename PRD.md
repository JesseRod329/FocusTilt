# FocusTilt - Product Requirements Document (PRD)

## 1. Executive Summary

**Product Name:** FocusTilt  
**Version:** 1.0  
**Platform:** iOS 17+  
**Developer:** [Your Name/Team]  
**Date:** January 31, 2026

**Product Vision:**  
FocusTilt revolutionizes the Pomodoro technique by eliminating friction. Instead of manually switching between work and break timers, users simply tilt their phone—face up for work, face down for break. The app tracks productivity sessions automatically, letting users stay in flow state without interruptions.

---

## 2. Problem Statement

### Pain Points with Existing Timer Apps:
1. **Manual switching** - Users must unlock phone and tap buttons to switch modes
2. **Context switching** - Breaking flow to interact with the app reduces productivity
3. **Forgetfulness** - Users forget to start break timers, leading to burnout
4. **Clunky UX** - Too many features, too much cognitive load

### Target Users:
- Remote workers using Pomodoro technique
- Students studying with timed sessions
- Developers/designers in flow state
- Anyone wanting hands-free productivity tracking

---

## 3. Product Goals

### Primary Goals:
| Goal | Metric | Target |
|------|--------|--------|
| Zero-friction switching | Time to switch modes | < 1 second (tilt) |
| Maintain flow state | User interruptions | Minimal |
| Accurate tracking | Sessions completed | 100% captured |
| Delightful UX | App Store rating | 4.5+ stars |

### Secondary Goals:
- Encourage healthy work/break balance
- Reduce phone distraction during focus time
- Provide insights into productivity patterns (v2.0)

---

## 4. Feature Requirements

### 4.1 Core Features (MVP)

#### FR-001: Work Timer
- **Description:** 25-minute countdown timer for focus sessions
- **Priority:** P0 (Critical)
- **Acceptance Criteria:**
  - Default duration: 25 minutes
  - Customizable in settings (15-60 min)
  - Large, readable display (96pt font)
  - Counts down in MM:SS format
  - Audio alert on completion

#### FR-002: Break Timer
- **Description:** 5-minute countdown timer for rest periods
- **Priority:** P0 (Critical)
- **Acceptance Criteria:**
  - Default duration: 5 minutes
  - Customizable in settings (1-30 min)
  - Same UI as work timer with different color
  - Audio alert on completion

#### FR-003: Tilt Detection
- **Description:** CoreMotion-based phone orientation detection
- **Priority:** P0 (Critical)
- **Acceptance Criteria:**
  - Face UP (> 0.7g on Z-axis) = Work mode
  - Face DOWN (< -0.7g on Z-axis) = Break mode
  - NEUTRAL (between thresholds) = No change
  - Update interval: 0.1 seconds
  - Must request motion permission on first launch

#### FR-004: Auto-Switch
- **Description:** Automatically switch modes and start timers on tilt
- **Priority:** P0 (Critical)
- **Acceptance Criteria:**
  - Face UP tilt → Switch to Work mode, start timer
  - Face DOWN tilt → Switch to Break mode, start timer
  - Only switch if different from current mode
  - Immediate response (< 0.5s latency)

#### FR-005: Session Counter
- **Description:** Track completed Pomodoro sessions
- **Priority:** P0 (Critical)
- **Acceptance Criteria:**
  - Increment when work timer completes successfully
  - Display count on main screen
  - Persist between app launches
  - Reset option in settings

### 4.2 UI/UX Features

#### FR-006: Visual Mode Indicator
- **Description:** Clear visual distinction between Work and Break modes
- **Priority:** P0
- **Acceptance Criteria:**
  - Work mode: Orange (#FF6B35) accent color
  - Break mode: Teal (#4ECDC4) accent color
  - Mode badge with "WORK" or "BREAK" text
  - Background gradient matches mode

#### FR-007: Tilt Status Display
- **Description:** Show current phone orientation
- **Priority:** P1 (High)
- **Acceptance Criteria:**
  - Icon + text showing: Face Up / Face Down / Neutral
  - Updates in real-time
  - Subtle, non-distracting design

#### FR-008: Manual Controls
- **Description:** Play/Pause and Reset buttons
- **Priority:** P0
- **Acceptance Criteria:**
  - Large touch targets (64x64pt minimum)
  - Play/Pause toggles timer state
  - Reset returns to current mode's default duration
  - Visual feedback on tap

### 4.3 Technical Features

#### FR-009: Audio Notifications
- **Description:** Sound alert when timer completes
- **Priority:** P0
- **Acceptance Criteria:**
  - Use system notification sound (1005)
  - Respects system volume
  - Works in background
  - Option to disable in settings (v1.1)

#### FR-010: Background Persistence
- **Description:** Continue tracking when app is backgrounded
- **Priority:** P1
- **Acceptance Criteria:**
  - Timer continues counting in background
  - Notification fires at completion
  - Correct state when returning to app

#### FR-011: Data Persistence
- **Description:** Save session count across app launches
- **Priority:** P1
- **Acceptance Criteria:**
  - Use SwiftData or UserDefaults
  - Store session count
  - Load on app launch
  - No data loss on app termination

---

## 5. Non-Functional Requirements

### 5.1 Performance
- **Cold start time:** < 2 seconds
- **Tilt detection latency:** < 0.5 seconds
- **Battery usage:** < 5% per hour of active use
- **Memory footprint:** < 50MB

### 5.2 Compatibility
- **iOS Version:** 17.0+
- **Devices:** iPhone, iPad
- **Orientations:** Portrait, Landscape
- **Accessibility:** Support Dynamic Type, VoiceOver

### 5.3 Security & Privacy
- Motion sensor data used locally only
- No network requests
- No user data collection
- Privacy policy provided

### 5.4 Localization
- **v1.0:** English only
- **v1.1:** Spanish, French, German

---

## 6. User Interface Specifications

### 6.1 Main Screen Layout

```
┌─────────────────────────────┐
│                             │
│      ┌──────────────┐       │
│      │   [WORK]     │       │ ← Mode Badge
│      └──────────────┘       │
│                             │
│          25:00              │ ← Timer Display
│        (96pt font)          │
│                             │
│   ┌─────────────────────┐   │
│   │ ↑ Face Up - Work    │   │ ← Tilt Indicator
│   └─────────────────────┘   │
│                             │
│   [⏸️]         [🔄]        │ ← Controls
│   (play/pause)  (reset)     │
│                             │
│    Completed: 3             │ ← Session Counter
│                             │
└─────────────────────────────┘
```

### 6.2 Color Scheme

| Element | Work Mode | Break Mode |
|---------|-----------|------------|
| Background Gradient | Orange → Black | Teal → Black |
| Accent Color | #FF6B35 (Orange) | #4ECDC4 (Teal) |
| Mode Badge | Orange background | Teal background |
| Controls | Orange tint | Teal tint |
| Timer Text | White | White |

### 6.3 Typography
- **Timer Display:** SF Pro Rounded, 96pt, Thin weight
- **Mode Badge:** SF Pro, 12pt, Bold, Uppercase
- **Session Counter:** SF Pro, 17pt, Regular
- **Tilt Indicator:** SF Pro, 12pt, Regular

---

## 7. Technical Architecture

### 7.1 Architecture Pattern
- **MVVM (Model-View-ViewModel)**
- SwiftUI for UI
- Combine for reactive state

### 7.2 Key Classes

#### TiltManager
```swift
class TiltManager: ObservableObject {
    @Published var tiltState: TiltState
    func startMonitoring()
    func stopMonitoring()
}
```

#### TimerViewModel
```swift
class TimerViewModel: ObservableObject {
    @Published var timeRemaining: TimeInterval
    @Published var isRunning: Bool
    @Published var mode: TimerMode
    @Published var completedSessions: Int
    func startTimer()
    func pauseTimer()
    func switchMode(to: TimerMode)
}
```

### 7.3 Frameworks Used
- **SwiftUI** - UI framework
- **CoreMotion** - Accelerometer access
- **AVFoundation** - Audio playback
- **Combine** - Reactive programming
- **SwiftData** - Data persistence

---

## 8. Release Criteria

### 8.1 MVP Release (v1.0)
- [x] Work timer (25 min)
- [x] Break timer (5 min)
- [x] Tilt detection
- [x] Auto-switch on tilt
- [x] Session counter
- [x] Audio notifications
- [x] Clean UI with mode colors
- [x] Settings for durations

### 8.2 Future Releases

#### v1.1 - Polish
- [ ] Long break after 4 sessions
- [ ] Customizable sounds
- [ ] Haptic feedback
- [ ] Widget support
- [ ] App icon

#### v1.2 - Insights
- [ ] Daily/weekly stats
- [ ] Session history
- [ ] Productivity trends
- [ ] Export data

#### v2.0 - Premium
- [ ] iCloud sync
- [ ] Siri Shortcuts
- [ ] Live Activities
- [ ] Multiple timers
- [ ] Themes

---

## 9. Monetization Strategy

### v1.0 - Free
- Basic timer functionality
- Limited customization

### v2.0 - Freemium
- **Free:** Basic features, ads
- **Premium ($2.99):** 
  - No ads
  - Statistics
  - Custom themes
  - iCloud sync

---

## 10. Success Metrics

### Launch Metrics (First 30 Days)
- Downloads: 1,000+
- Daily Active Users: 200+
- Retention (Day 7): 40%+
- App Store Rating: 4.5+

### Engagement Metrics
- Average sessions per user per day: 4+
- Average session completion rate: 80%+
- Tilt feature usage: 90%+

---

## 11. Risks & Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Tilt detection unreliable | High | Calibrate thresholds, manual fallback |
| Battery drain | Medium | Optimize update interval, background handling |
| User confusion | Medium | Onboarding tutorial, clear UI |
| App Store rejection | Low | Follow guidelines, privacy compliance |

---

## 12. Appendix

### A. Assets
- App Icon: 1024x1024 PNG
- Screenshots: iPhone 15 Pro, iPad Pro
- App Preview: 30-second video

### B. Legal
- Privacy Policy: [Link]
- Terms of Use: Standard Apple
- Copyright: 2026 [Your Name]

### C. Contact
- Support: [Email]
- Twitter: [@handle]
- Website: [URL]

---

**Document Status:** APPROVED  
**Last Updated:** January 31, 2026  
**Next Review:** Post-launch (30 days)

---

*FocusTilt - Productivity through motion.* 🍅📱
