# Focus Tilt - App Store Submission Playbook

**Date:** January 31, 2026  
**App:** Focus Tilt (iOS Productivity Timer)  
**Status:** ✅ LIVE on TestFlight  
**Link:** https://testflight.apple.com/join/xbDGEhX5

---

## COMPLETE SUBMISSION CHECKLIST

Use this for EVERY future iOS app submission.

---

## PHASE 1: DEVELOPMENT

### 1.1 Project Setup
```bash
# Create project with XcodeGen
cd /Users/jesse/clawd/app-factory/apps/[APP-NAME]
# Create project.yml, Info.plist, source files
xcodegen generate
```

### 1.2 Required Info.plist Entries
```xml
<!-- App Display Name -->
<key>CFBundleDisplayName</key>
<string>App Name With Spaces</string>

<!-- Orientation Support (REQUIRED for iPad) -->
<key>UISupportedInterfaceOrientations</key>
<array>
    <string>UIInterfaceOrientationPortrait</string>
    <string>UIInterfaceOrientationPortraitUpsideDown</string>
    <string>UIInterfaceOrientationLandscapeLeft</string>
    <string>UIInterfaceOrientationLandscapeRight</string>
</array>
<key>UISupportedInterfaceOrientations~ipad</key>
<array>
    <string>UIInterfaceOrientationPortrait</string>
    <string>UIInterfaceOrientationPortraitUpsideDown</string>
    <string>UIInterfaceOrientationLandscapeLeft</string>
    <string>UIInterfaceOrientationLandscapeRight</string>
</array>

<!-- Encryption Compliance (bypass export docs) -->
<key>ITSAppUsesNonExemptEncryption</key>
<false/>

<!-- Launch Screen -->
<key>UILaunchScreen</key>
<dict/>
```

---

## PHASE 2: APP ICONS

### 2.1 Icon Requirements
- **Format:** PNG
- **NO transparency/alpha channel** (App Store rejects this!)
- **Source:** SVG or 1024×1024 master

### 2.2 Required Sizes
| File | Size | Usage |
|------|------|-------|
| Icon-20@2x.png | 40×40 | iPhone notification |
| Icon-20@3x.png | 60×60 | iPhone notification |
| Icon-29@2x.png | 58×58 | iPhone settings |
| Icon-29@3x.png | 87×87 | iPhone settings |
| Icon-40@2x.png | 80×80 | iPhone spotlight |
| Icon-40@3x.png | 120×120 | iPhone spotlight |
| Icon-60@2x.png | 120×120 | iPhone app icon |
| Icon-60@3x.png | 180×180 | iPhone app icon (@3x) |
| Icon-76@2x.png | 152×152 | iPad app icon |
| Icon-83.5@2x.png | 167×167 | iPad Pro app icon |
| Icon-1024.png | 1024×1024 | App Store (NO ALPHA!) |

### 2.3 Generate Icons Script
```bash
# From SVG - use solid background color
rsvg-convert -w 1024 -h 1024 --background-color=#FF6B35 icon.svg -o Icon-1024.png

# For all sizes
for size in 40 60 58 87 80 120 152 167 180; do
    rsvg-convert -w $size -h $size --background-color=#FF6B35 icon.svg -o Icon-${size}.png
done
```

### 2.4 Contents.json Structure
```json
{
  "images": [
    {
      "filename": "Icon-20@2x.png",
      "idiom": "universal",
      "platform": "ios",
      "scale": "2x",
      "size": "20x20"
    },
    // ... more entries
  ]
}
```

---

## PHASE 3: SCREENSHOTS

### 3.1 Required Screenshot Sizes

| Device | Portrait Size | Landscape Size | Simulator |
|--------|---------------|----------------|-----------|
| iPhone 6.5" | 1284×2778 | 2778×1284 | iPhone 15 Pro Max |
| iPhone 6.7" | 1290×2796 | 2796×1290 | iPhone 15 Pro Max |
| iPhone 5.5" | 1242×2208 | 2208×1242 | iPhone 8 Plus |
| iPad 13" | 2048×2732 | 2732×2048 | iPad Pro (12.9") |
| iPad 11" | 1668×2388 | 2388×1668 | iPad Pro (11") |

### 3.2 Resize Screenshots
```bash
# iPhone 6.5" (1284×2778)
sips -z 2778 1284 input.png --out iphone65.png

# iPhone 5.5" (1242×2208)
sips -z 2208 1242 input.png --out iphone55.png

# iPad 13" (2048×2732)
sips -z 2732 2048 input.png --out ipad13.png
```

### 3.3 Screenshot Best Practices
- Show the app in use
- Include 3-5 screenshots
- First screenshot is most important
- Can use Figma/Sketch to create device frames
- No status bar in screenshots (cleaner look)

---

## PHASE 4: PRIVACY POLICY & TERMS

### 4.1 Quick Setup (GitHub Pages)

**Step 1:** Create GitHub repo
```bash
# Create privacy policy repo
mkdir privacy-policy
cd privacy-policy
git init
```

**Step 2:** Create index.html
```html
<!DOCTYPE html>
<html>
<head>
    <title>App Name - Privacy Policy</title>
    <style>
        body { font-family: -apple-system, sans-serif; max-width: 800px; margin: 0 auto; padding: 40px; }
    </style>
</head>
<body>
    <h1>Privacy Policy</h1>
    <p><strong>Last updated:</strong> [DATE]</p>
    
    <h2>Information Collection</h2>
    <p>[App Name] does not collect, store, or share any personal information. 
    All data is stored locally on your device.</p>
    
    <h2>Contact</h2>
    <p>[YOUR EMAIL]</p>
</body>
</html>
```

**Step 3:** Deploy
```bash
git add -A
git commit -m "Initial privacy policy"
git remote add origin https://github.com/[USERNAME]/[REPO].git
git push -u origin main
```

**Step 4:** Enable GitHub Pages
- Go to repo Settings → Pages
- Source: Deploy from branch
- Branch: main
- URL will be: `https://[USERNAME].github.io/[REPO]/`

### 4.2 Privacy Policy Generators
- https://app-privacy-policy-generator.firebaseapp.com/
- https://www.privacypolicies.com/
- https://www.termsfeed.com/

---

## PHASE 5: APP STORE CONNECT SETUP

### 5.1 App Information
| Field | Value Example |
|-------|---------------|
| Name | Focus Tilt (with space if original taken) |
| Subtitle | Pomodoro timer with tilt control |
| Category | Productivity |
| Secondary Category | Health & Fitness (optional) |
| Copyright | © 2026 [Your Name] |

### 5.2 Pricing & Availability
- **Price:** Free (or select tier)
- **Availability:** All countries/regions

### 5.3 App Review Information
| Field | Example |
|-------|---------|
| First Name | Jesse |
| Last Name | Rodriguez |
| Email | your@email.com |
| Phone | +1-xxx-xxx-xxxx |

### 5.4 Age Rating
- Select "None" or "Infrequent/Mild" for all categories
- Should result in 4+ rating for productivity apps

### 5.5 Content Rights
- Select: "This app does not contain any third-party content"

---

## PHASE 6: TEXT CONTENT (NO SPECIAL CHARACTERS!)

### 6.1 Description
- **Max:** 4000 characters
- **NO:** ✓ → — ' " (smart quotes)
- **USE:** - (hyphen), straight quotes

### 6.2 Promotional Text
- **Max:** 170 characters
- Appears above description

### 6.3 Keywords
- **Max:** 100 characters
- **Format:** comma,separated,no,spaces
- Example: `pomodoro,timer,focus,tilt,productivity,study`

### 6.4 Support URL
- Can be Twitter/X: `https://x.com/username`
- Or email: `mailto:email@example.com`

---

## PHASE 7: COMMON ERRORS & FIXES

### Error: "Icon has alpha channel"
**Fix:** Regenerate with solid background
```bash
rsvg-convert --background-color=#HEX input.svg -o output.png
```

### Error: "No orientations specified"
**Fix:** Add UISupportedInterfaceOrientations to Info.plist

### Error: "App name already in use"
**Fix:** Add space or suffix (e.g., "Focus Tilt" instead of "FocusTilt")

### Error: "Invalid characters in description"
**Fix:** Remove emojis, arrows, smart quotes, checkmarks

### Error: "Screenshot dimensions wrong"
**Fix:** Use exact sizes listed in Phase 3

### Error: "Missing privacy policy"
**Fix:** Create GitHub Pages site (Phase 4)

### Error: "Encryption compliance required"
**Fix:** Add `ITSAppUsesNonExemptEncryption` = false to Info.plist

---

## PHASE 8: BUILD & UPLOAD

### 8.1 Archive in Xcode
1. Select device: "Any iOS Device (arm64)"
2. Product → Archive
3. Wait for archive to complete
4. Click "Distribute App"
5. Select "App Store Connect"
6. Upload

### 8.2 Wait for Processing
- Takes 10-30 minutes
- Check App Store Connect → Activity → All Builds
- Build will appear in dropdown on app version page

### 8.3 Select Build
1. Go to App Store Connect → My Apps → [App] → [Version]
2. Scroll to "Build" section
3. Select build from dropdown
4. Save

---

## PHASE 9: FINAL SUBMISSION

### 9.1 Pre-Submission Checklist
- [ ] All screenshots uploaded
- [ ] Description complete (no special chars)
- [ ] Keywords entered
- [ ] Privacy policy URL set
- [ ] Support URL set
- [ ] Copyright info added
- [ ] Category selected
- [ ] Age rating completed
- [ ] Content rights declared
- [ ] Build selected
- [ ] Pricing set

### 9.2 Submit for Review
1. Click "Add for Review" button
2. Confirm submission
3. Wait 24-48 hours for review
4. Check email for approval/rejection

---

## PHASE 10: POST-APPROVAL

### 10.1 TestFlight (Internal Testing)
1. Go to TestFlight tab
2. Add internal testers (up to 100)
3. Add external testers (up to 10,000 with review)
4. Share public link: `https://testflight.apple.com/join/[CODE]`

### 10.2 App Store Release
1. After approval, click "Release this Version"
2. Or set automatic release
3. App goes live on App Store!

---

## COMMANDS REFERENCE

### Icon Generation
```bash
rsvg-convert -w [SIZE] -h [SIZE] --background-color=[COLOR] input.svg -o output.png
```

### Screenshot Resize
```bash
sips -z [HEIGHT] [WIDTH] input.png --out output.png
```

### Clean Xcode Build
```bash
rm -rf ~/Library/Developer/Xcode/DerivedData/[PROJECT]*
```

### Regenerate Project
```bash
rm -rf [PROJECT].xcodeproj
xcodegen generate
```

---

## TEMPLATES

### project.yml Template
```yaml
name: [AppName]
targets:
  [AppName]:
    type: application
    platform: iOS
    deploymentTarget: "17.0"
    sources:
      - path: [AppName]
    settings:
      PRODUCT_NAME: "[App Name With Spaces]"
      PRODUCT_BUNDLE_IDENTIFIER: com.yourname.appname
      INFOPLIST_FILE: [AppName]/Info.plist
      CODE_SIGN_STYLE: Automatic
      CURRENT_PROJECT_VERSION: 1
      MARKETING_VERSION: 1.0
      SWIFT_VERSION: "5.0"
      ASSETCATALOG_COMPILER_APPICON_NAME: AppIcon
      ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME: AccentColor
      GENERATE_INFOPLIST_FILE: YES
```

### Info.plist Template
See Phase 1.2 above

---

## LESSONS LEARNED

1. **Always use solid backgrounds for icons** - alpha channel causes rejection
2. **Check app name availability early** - use App Store Connect to search
3. **Use simple text** - no special characters in descriptions
4. **Create privacy policy first** - host on GitHub Pages (free)
5. **Screenshot sizes matter** - use exact dimensions, not approximate
6. **Add encryption exemption** - saves time on export compliance
7. **Test on device** - simulator is good, but device reveals real issues
8. **Git version control** - commit after every major change
9. **Document everything** - this file is proof that it helps!

---

**Last Updated:** January 31, 2026  
**App:** Focus Tilt v1.0  
**Status:** ✅ LIVE on TestFlight
