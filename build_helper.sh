#!/bin/bash
# build_focustilt.sh - Manual build script for FocusTilt

echo "🔨 Building FocusTilt..."

# Option 1: Build for simulator using xcrun
echo "📱 Option 1: Build for iOS Simulator"
echo "   Run this in Terminal:"
echo ""
echo "   cd /Users/jesse/clawd/app-factory/apps/FocusTilt"
echo "   xcrun swift build -Xswiftc -sdk -Xswiftc \$(xcrun --sdk iphonesimulator --show-sdk-path)"
echo ""

# Option 2: Create proper Xcode project
echo "📁 Option 2: Create Xcode Project (Recommended)"
echo ""
echo "   1. Open Xcode"
echo "   2. File → New → Project → iOS → App"
echo "   3. Name: FocusTilt"
echo "   4. Interface: SwiftUI"
echo "   5. Language: Swift"
echo "   6. Save to: /Users/jesse/clawd/app-factory/apps/FocusTilt/"
echo ""
echo "   Then replace these files with the ones provided:"
echo "   - FocusTiltApp.swift"
echo "   - ContentView.swift"
echo "   - TiltManager.swift (new file)"
echo "   - TimerViewModel.swift (new file)"
echo ""

# Option 3: Use xcodegen if installed
echo "⚡ Option 3: Use xcodegen (if installed)"
echo "   brew install xcodegen"
echo "   cd /Users/jesse/clawd/app-factory/apps/FocusTilt"
echo "   xcodegen generate"
echo ""

echo "📋 Source files ready at:"
echo "   /Users/jesse/clawd/app-factory/apps/FocusTilt/FocusTilt/"
echo ""
ls -la /Users/jesse/clawd/app-factory/apps/FocusTilt/FocusTilt/*.swift 2>/dev/null || echo "   (Files are in FocusTilt subdirectory)"
