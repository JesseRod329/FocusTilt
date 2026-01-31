# Focus Tilt - Development & App Store Submission Log

## Project Overview
**App Name:** Focus Tilt  
**Type:** iOS Productivity Timer App  
**Location:** `/Users/jesse/clawd/app-factory/apps/FocusTilt/`  
**Created:** January 31, 2026  

---

## Features Implemented

### Core Functionality
- **Tilt-Based Timer Control**: Face-up = Work mode, Face-down = Break mode
- **Pomodoro Technique**: Customizable work/break durations
- **Auto Mode Switching**: Automatically switches between work and break based on phone orientation
- **Session Tracking**: Counts completed focus sessions and streaks
- **Long Break Support**: Automatically offers long break after configurable session streak

### Settings & Customization
- **6 Alarm Sounds**: Digital, Bell, Chime, Retro, Zen, None
- **6 Themes**: Auto, Light, Dark, Forest, Ocean, Sunset
- **Custom Durations**: Work, short break, and long break timers
- **Haptic Feedback**: Toggle on/off
- **Session Streak**: Configurable sessions before long break

### UI/UX
- Clean iOS 18-style design
- Animated transitions
- Session progress dots
- Settings panel with statistics
- Skip button for manual mode switching

---

## Technical Stack

### Language & Framework
- Swift 5
- SwiftUI
- Combine (for state management)
- CoreMotion (for tilt detection)
- AVFoundation (for sounds)

### Build System
- XcodeGen (project.yml)
- Git version control

### Project Structure
```
FocusTilt/
├── FocusTilt/
│   ├── ContentView.swift          # Main UI
│   ├── SettingsView.swift         # Settings panel
│   ├── TimerViewModel.swift       # Business logic
│   ├── TiltManager.swift          # Motion detection
│   ├── FocusTiltApp.swift         # App entry
│   ├── Info.plist                 # App configuration
│   └── Assets.xcassets/           # Icons & colors
├── project.yml                    # XcodeGen config
├── FocusTiltIcon-Minimal.svg      # App icon source
└── FocusTilt.xcodeproj            # Generated Xcode project
```

---

## Issues Encountered & Fixes

### 1. App Icon Issues
**Problem:** App Store rejected icon for transparency/alpha channel  
**Error:** "The large app icon can't be transparent or contain an alpha channel"  

**Fix:**
- Removed `fill-opacity` from SVG
- Removed `opacity` from elements
- Regenerated all PNGs with solid backgrounds using `--background-color` flag
- Used orange gradient background for all icons

---

### 2. Missing Orientations
**Problem:** App Store rejected for missing iPad multitasking support  
**Error:** "No orientations were specified in the bundle"  

**Fix:** Added to Info.plist:
```xml
<key>UISupportedInterfaceOrientations</key>
<array>
    <string>UIInterfaceOrientationPortrait</string>
    <string>UIInterfaceOrientationPortraitUpsideDown</string>
    <string>UIInterfaceOrientationLandscapeLeft</string>
    <string>UIInterfaceOrientationLandscapeRight</string>
</array>
<key>UISupportedInterfaceOrientations~ipad</key>
<array>
    <!-- Same orientations for iPad -->
</array>
```

---

### 3. App Name Already Taken
**Problem:** "FocusTilt" (no space) already existed in App Store Connect  
**Error:** "The app name you entered is already being used for another app"  

**Fix:** Changed name to "Focus Tilt" (with space)
- Updated `PRODUCT_NAME` in project.yml
- Added `CFBundleDisplayName` to Info.plist

---

### 4. Encryption Export Compliance
**Problem:** App Store Connect asking about encryption algorithms  
**Question:** "What type of encryption algorithms does your app implement?"  

**Fix:** Added to Info.plist:
```xml
<key>ITSAppUsesNonExemptEncryption</key>
<false/>
```
This declares the app uses no custom encryption, bypassing documentation requirements.

---

### 5. Screenshot Dimensions
**Problem:** Screenshots rejected for wrong size  
**Error:** Multiple dimension errors for iPhone and iPad  

**Accepted Sizes:**
- **iPhone 6.5"**: 1284 × 2778 px or 1242 × 2688 px
- **iPhone 5.5"**: 1242 × 2208 px  
- **iPad 13"**: 2048 × 2732 px

**Fix:** Used `sips` command to resize:
```bash
sips -z 2778 1284 input.png --out output.png
```

---

### 6. App Store Connect Validation Errors
**Problem:** Description contained invalid characters  
**Error:** "This field contains one or more invalid characters"  

**Invalid Characters Found:**
- ✓ (checkmark symbol)
- → (arrow symbol)  
- — (em-dash)
- ' (smart quotes)

**Fix:** Replaced with plain text:
- ✓ → - (hyphen)
- → → "to" (word)
- — → - (hyphen)
- Smart quotes → straight quotes

---

### 7. Missing Required Fields
**Required Fields for Submission:**

| Field | Solution |
|-------|----------|
| Privacy Policy URL | Created GitHub Pages repo: `JesseRod329.github.io/focustilt-privacy` |
| Terms & Conditions | Included on same privacy policy page |
| Copyright | `© 2026 Jesse Rodriguez` |
| Primary Category | Productivity |
| Content Rights | "No third-party content" |
| Age Rating | 4+ (no objectionable content) |
| Pricing | Free |
| Build | Archive and upload via Xcode |

---

### 8. Development Team Required
**Problem:** Xcode requires signing team to build  
**Error:** "Signing for 'FocusTilt' requires a development team"  

**Fix:** In Xcode, select your Apple Developer account in:
- Project Settings → Signing & Capabilities → Team

---

### 9. Code Issues During Development

#### Missing AVFoundation Import
**Error:** "Cannot find 'AudioServicesPlaySystemSound' in scope"  
**Fix:** Added `import AVFoundation` to SettingsView.swift

#### onChange Deprecation
**Error:** "'onChange(of:perform:)' was deprecated in iOS 17.0"  
**Fix:** Updated syntax:
```swift
// Old:
.onChange(of: value) { newValue in }

// New (iOS 17+):
.onChange(of: value) { _, newValue in }
```

---

### 10. Xcode Cache Issues
**Problem:** Xcode showing stale errors after fixes  
**Symptoms:** References to deleted files, old icon names  

**Fix:**
```bash
# Clean build folder in Xcode
Cmd+Shift+K

# Delete derived data
rm -rf ~/Library/Developer/Xcode/DerivedData/FocusTilt*

# Regenerate project
rm -rf FocusTilt.xcodeproj
xcodegen generate
```

---

## App Store Submission Checklist

### ✅ Completed
- [x] App icon (13 sizes, no alpha)
- [x] Screenshots (iPhone 6.5" and iPad 13")
- [x] Description (clean text, no special chars)
- [x] Keywords
- [x] Promotional text
- [x] Privacy Policy URL
- [x] Terms & Conditions
- [x] Support URL
- [x] Copyright info
- [x] Primary category (Productivity)
- [x] Content rights (none)
- [x] Age rating (4+)
- [x] Pricing (Free)
- [x] Build uploaded
- [x] Encryption compliance declared

### 📋 Final Steps
1. Select build from dropdown
2. Click "Add for Review"
3. Wait for App Review (24-48 hours typically)

---

## Commands Reference

### Generate Icons
```bash
# Generate all icon sizes from SVG
cd /Users/jesse/clawd/app-factory/apps/FocusTilt
for size in 40 60 58 87 80 120 152 167 180 1024; do
    rsvg-convert -w $size -h $size --background-color=#FF6B35 \
        FocusTiltIcon-Minimal.svg -o Icon-${size}.png
done
```

### Resize Screenshots
```bash
# iPhone 6.5" (1284 x 2778)
sips -z 2778 1284 input.png --out output.png

# iPad 13" (2048 x 2732)
sips -z 2732 2048 input.png --out output.png
```

### Regenerate Project
```bash
cd /Users/jesse/clawd/app-factory/apps/FocusTilt
rm -rf FocusTilt.xcodeproj
xcodegen generate
```

### Build for App Store
```bash
# In Xcode:
Product → Archive
Distribute App → App Store Connect → Upload
```

---

## Useful Links

- **Privacy Policy:** https://JesseRod329.github.io/focustilt-privacy/
- **Support:** https://x.com/jesserodriguez
- **App Store Connect:** https://appstoreconnect.apple.com

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | Jan 31, 2026 | Initial release with tilt control, settings, themes, sounds |

---

## Notes

- App uses CoreMotion for accelerometer access
- No network permissions required
- All data stored locally (UserDefaults)
- No third-party analytics or tracking
- Supports iOS 17.0+

---

*Generated: January 31, 2026*  
*Project: Focus Tilt*  
*Developer: Jesse Rodriguez*