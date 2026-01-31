# FocusTilt App Icons

## Created Icons

### Version 1: Classic Split-Circle
**File:** `FocusTiltIcon.svg`
- Split background (orange/teal)
- Clock face with hands
- Tilt arrows
- Mode labels

### Version 2: Detailed Split
**File:** `FocusTiltIcon-Version2.svg`
- More detailed clock face
- "WORK" and "BREAK" labels
- Glassmorphism center
- Arrows on sides

### Version 3: Minimal Modern (Recommended)
**File:** `FocusTiltIcon-Minimal.svg`
- Clean gradient background
- Simple white timer circle
- Minimal markers
- iOS 18 style

## PNG Sizes Generated

All icons converted to iOS-required sizes:
- 20x20, 29x29, 40x40 (@2x, @3x)
- 60x60 (@2x, @3x) - iPhone Home Screen
- 76x76, 83.5x83.5 (@2x) - iPad
- 1024x1024 - App Store

**Location:** `FocusTilt/Assets.xcassets/AppIcon.appiconset/`

## Installation

The icons are already copied to your Xcode project assets. 
Just rebuild and they'll appear!

```bash
cd /Users/jesse/clawd/app-factory/apps/FocusTilt
xcodegen generate
xcodebuild -project FocusTilt.xcodeproj -scheme FocusTilt build
```

## Preview

Open `FocusTiltIcon-Preview.png` to see how the icon looks at 512x512.

## To Use in Xcode

1. Open `FocusTilt.xcodeproj`
2. Go to `FocusTilt/Assets.xcassets/AppIcon`
3. All sizes should be populated automatically
4. Build and run to see on device/simulator
