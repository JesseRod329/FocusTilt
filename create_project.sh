#!/bin/bash
# Create a minimal iOS Xcode project structure

PROJECT_NAME="FocusTilt"
BUNDLE_ID="com.yourname.focustilt"

# Create directory structure
mkdir -p "$PROJECT_NAME.xcodeproj"
mkdir -p "$PROJECT_NAME"
mkdir -p "$PROJECT_NAME/Assets.xcassets/AppIcon.appiconset"
mkdir -p "$PROJECT_NAME/Assets.xcassets/AccentColor.colorset"

# Generate UUIDs (simplified for template)
ROOT_UUID="AAAA00000000000000000000"
MAIN_GROUP_UUID="AAAA00000000000000000001"
SOURCES_BUILD_PHASE_UUID="AAAA00000000000000000002"
RESOURCES_BUILD_PHASE_UUID="AAAA00000000000000000003"
FRAMEWORKS_BUILD_PHASE_UUID="AAAA00000000000000000004"
NATIVE_TARGET_UUID="AAAA00000000000000000005"
PROJECT_UUID="AAAA00000000000000000006"
TARGET_GROUP_UUID="AAAA00000000000000000007"

# Source file references
APP_FILE_UUID="AAAA00000000000000000100"
VIEW_FILE_UUID="AAAA00000000000000000101"
TILT_FILE_UUID="AAAA00000000000000000102"
TIMER_FILE_UUID="AAAA00000000000000000103"
PLIST_FILE_UUID="AAAA00000000000000000104"
ASSETS_UUID="AAAA00000000000000000105"

# Build file references
APP_BUILD_UUID="AAAA00000000000000000200"
VIEW_BUILD_UUID="AAAA00000000000000000201"
TILT_BUILD_UUID="AAAA00000000000000000202"
TIMER_BUILD_UUID="AAAA00000000000000000203"
ASSETS_BUILD_UUID="AAAA00000000000000000204"

cat > "$PROJECT_NAME.xcodeproj/project.pbxproj" << PBXEOF
// !\$*UTF8*\$!
{
	archiveVersion = 1;
	classes = {
	};
	objectVersion = 55;
	objects = {

/* Begin PBXBuildFile section */
		$APP_BUILD_UUID /* $PROJECT_NAME.swift in Sources */ = {isa = PBXBuildFile; fileRef = $APP_FILE_UUID /* $PROJECT_NAME.swift */; };
		$VIEW_BUILD_UUID /* ContentView.swift in Sources */ = {isa = PBXBuildFile; fileRef = $VIEW_FILE_UUID /* ContentView.swift */; };
		$TILT_BUILD_UUID /* TiltManager.swift in Sources */ = {isa = PBXBuildFile; fileRef = $TILT_FILE_UUID /* TiltManager.swift */; };
		$TIMER_BUILD_UUID /* TimerViewModel.swift in Sources */ = {isa = PBXBuildFile; fileRef = $TIMER_FILE_UUID /* TimerViewModel.swift */; };
		$ASSETS_BUILD_UUID /* Assets.xcassets in Resources */ = {isa = PBXBuildFile; fileRef = $ASSETS_UUID /* Assets.xcassets */; };
/* End PBXBuildFile section */

/* Begin PBXFileReference section */
		$ROOT_UUID /* $PROJECT_NAME.app */ = {isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = "$PROJECT_NAME.app"; sourceTree = BUILT_PRODUCTS_DIR; };
		$APP_FILE_UUID /* $PROJECT_NAME.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = "$PROJECT_NAME.swift"; sourceTree = "<group>"; };
		$VIEW_FILE_UUID /* ContentView.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = "ContentView.swift"; sourceTree = "<group>"; };
		$TILT_FILE_UUID /* TiltManager.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = "TiltManager.swift"; sourceTree = "<group>"; };
		$TIMER_FILE_UUID /* TimerViewModel.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = "TimerViewModel.swift"; sourceTree = "<group>"; };
		$ASSETS_UUID /* Assets.xcassets */ = {isa = PBXFileReference; lastKnownFileType = folder.assetcatalog; path = "Assets.xcassets"; sourceTree = "<group>"; };
		$PLIST_FILE_UUID /* Info.plist */ = {isa = PBXFileReference; lastKnownFileType = text.plist.xml; path = "Info.plist"; sourceTree = "<group>"; };
/* End PBXFileReference section */

/* Begin PBXFrameworksBuildPhase section */
		$FRAMEWORKS_BUILD_PHASE_UUID /* Frameworks */ = {
			isa = PBXFrameworksBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
/* End PBXFrameworksBuildPhase section */

/* Begin PBXGroup section */
		$MAIN_GROUP_UUID = {
			isa = PBXGroup;
			children = (
				$TARGET_GROUP_UUID /* $PROJECT_NAME */,
				$ROOT_UUID /* Products */,
			);
			sourceTree = "<group>";
		};
		$ROOT_UUID /* Products */ = {
			isa = PBXGroup;
			children = (
				$ROOT_UUID /* $PROJECT_NAME.app */,
			);
			name = Products;
			sourceTree = "<group>";
		};
		$TARGET_GROUP_UUID /* $PROJECT_NAME */ = {
			isa = PBXGroup;
			children = (
				$APP_FILE_UUID /* $PROJECT_NAME.swift */,
				$VIEW_FILE_UUID /* ContentView.swift */,
				$TILT_FILE_UUID /* TiltManager.swift */,
				$TIMER_FILE_UUID /* TimerViewModel.swift */,
				$ASSETS_UUID /* Assets.xcassets */,
				$PLIST_FILE_UUID /* Info.plist */,
			);
			path = "$PROJECT_NAME";
			sourceTree = "<group>";
		};
/* End PBXGroup section */

/* Begin PBXNativeTarget section */
		$NATIVE_TARGET_UUID /* $PROJECT_NAME */ = {
			isa = PBXNativeTarget;
			buildConfigurationList = AAAA00000000000000001000 /* Build configuration list for PBXNativeTarget "$PROJECT_NAME" */;
			buildPhases = (
				$SOURCES_BUILD_PHASE_UUID /* Sources */,
				$FRAMEWORKS_BUILD_PHASE_UUID /* Frameworks */,
				$RESOURCES_BUILD_PHASE_UUID /* Resources */,
			);
			buildRules = (
			);
			dependencies = (
			);
			name = "$PROJECT_NAME";
			productName = "$PROJECT_NAME";
			productReference = $ROOT_UUID /* $PROJECT_NAME.app */;
			productType = "com.apple.product-type.application";
		};
/* End PBXNativeTarget section */

/* Begin PBXProject section */
		$PROJECT_UUID /* Project object */ = {
			isa = PBXProject;
			attributes = {
				BuildIndependentTargetsInParallel = 1;
				LastSwiftUpdateCheck = 1430;
				LastUpgradeCheck = 1430;
				TargetAttributes = {
					$NATIVE_TARGET_UUID = {
						CreatedOnToolsVersion = 14.3;
					};
				};
			};
			buildConfigurationList = AAAA00000000000000002000 /* Build configuration list for PBXProject "$PROJECT_NAME" */;
			compatibilityVersion = "Xcode 14.0";
			developmentRegion = en;
			hasScannedForEncodings = 0;
			knownRegions = (
				en,
				Base,
			);
			mainGroup = $MAIN_GROUP_UUID;
			productRefGroup = $ROOT_UUID /* Products */;
			projectDirPath = "";
			projectRoot = "";
			targets = (
				$NATIVE_TARGET_UUID /* $PROJECT_NAME */,
			);
		};
/* End PBXProject section */

/* Begin PBXResourcesBuildPhase section */
		$RESOURCES_BUILD_PHASE_UUID /* Resources */ = {
			isa = PBXResourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
				$ASSETS_BUILD_UUID /* Assets.xcassets in Resources */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
/* End PBXResourcesBuildPhase section */

/* Begin PBXSourcesBuildPhase section */
		$SOURCES_BUILD_PHASE_UUID /* Sources */ = {
			isa = PBXSourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
				$APP_BUILD_UUID /* $PROJECT_NAME.swift in Sources */,
				$VIEW_BUILD_UUID /* ContentView.swift in Sources */,
				$TILT_BUILD_UUID /* TiltManager.swift in Sources */,
				$TIMER_BUILD_UUID /* TimerViewModel.swift in Sources */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
/* End PBXSourcesBuildPhase section */

/* Begin XCBuildConfiguration section */
		AAAA00000000000000010001 /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME = AccentColor;
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				DEVELOPMENT_ASSET_PATHS = "";
				ENABLE_PREVIEWS = YES;
				GENERATE_INFOPLIST_FILE = YES;
				INFOPLIST_FILE = "$PROJECT_NAME/Info.plist";
				INFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES;
				INFOPLIST_KEY_UIApplicationSupportsIndirectInputEvents = YES;
				INFOPLIST_KEY_UILaunchScreen_Generation = YES;
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPad = "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPhone = "UIInterfaceOrientationPortrait UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				IPHONEOS_DEPLOYMENT_TARGET = 17.0;
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/Frameworks",
				);
				MARKETING_VERSION = 1.0;
				PRODUCT_BUNDLE_IDENTIFIER = $BUNDLE_ID;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_EMIT_LOC_STRINGS = YES;
				SWIFT_VERSION = 5.0;
				TARGETED_DEVICE_FAMILY = "1,2";
			};
			name = Debug;
		};
		AAAA00000000000000010002 /* Release */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME = AccentColor;
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				DEVELOPMENT_ASSET_PATHS = "";
				ENABLE_PREVIEWS = YES;
				GENERATE_INFOPLIST_FILE = YES;
				INFOPLIST_FILE = "$PROJECT_NAME/Info.plist";
				INFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES;
				INFOPLIST_KEY_UIApplicationSupportsIndirectInputEvents = YES;
				INFOPLIST_KEY_UILaunchScreen_Generation = YES;
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPad = "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPhone = "UIInterfaceOrientationPortrait UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				IPHONEOS_DEPLOYMENT_TARGET = 17.0;
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/Frameworks",
				);
				MARKETING_VERSION = 1.0;
				PRODUCT_BUNDLE_IDENTIFIER = $BUNDLE_ID;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_EMIT_LOC_STRINGS = YES;
				SWIFT_VERSION = 5.0;
				TARGETED_DEVICE_FAMILY = "1,2";
			};
			name = Release;
		};
		AAAA00000000000000010003 /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ALWAYS_SEARCH_USER_PATHS = NO;
				CLANG_ANALYZER_NONNULL = YES;
				CLANG_CXX_LANGUAGE_STANDARD = "gnu++17";
				CLANG_ENABLE_MODULES = YES;
				CLANG_ENABLE_OBJC_ARC = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = dwarf;
				ENABLE_STRICT_OBJC_MSGSEND = YES;
				ENABLE_TESTABILITY = YES;
				GCC_C_LANGUAGE_STANDARD = gnu11;
				GCC_DYNAMIC_NO_PIC = NO;
				GCC_NO_COMMON_BLOCKS = YES;
				GCC_OPTIMIZATION_LEVEL = 0;
				GCC_PREPROCESSOR_DEFINITIONS = (
					"DEBUG=1",
					"$(inherited)",
				);
				IPHONEOS_DEPLOYMENT_TARGET = 17.0;
				MTL_ENABLE_DEBUG_INFO = INCLUDE_SOURCE;
				MTL_FAST_MATH = YES;
				ONLY_ACTIVE_ARCH = YES;
				SDKROOT = iphoneos;
				SWIFT_ACTIVE_COMPILATION_CONDITIONS = DEBUG;
				SWIFT_OPTIMIZATION_LEVEL = "-Onone";
			};
			name = Debug;
		};
		AAAA00000000000000010004 /* Release */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ALWAYS_SEARCH_USER_PATHS = NO;
				CLANG_ANALYZER_NONNULL = YES;
				CLANG_CXX_LANGUAGE_STANDARD = "gnu++17";
				CLANG_ENABLE_MODULES = YES;
				CLANG_ENABLE_OBJC_ARC = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
				ENABLE_NS_ASSERTIONS = NO;
				ENABLE_STRICT_OBJC_MSGSEND = YES;
				GCC_C_LANGUAGE_STANDARD = gnu11;
				GCC_NO_COMMON_BLOCKS = YES;
				IPHONEOS_DEPLOYMENT_TARGET = 17.0;
				MTL_ENABLE_DEBUG_INFO = NO;
				MTL_FAST_MATH = YES;
				SDKROOT = iphoneos;
				SWIFT_COMPILATION_MODE = wholemodule;
				VALIDATE_PRODUCT = YES;
			};
			name = Release;
		};
/* End XCBuildConfiguration section */

/* Begin XCConfigurationList section */
		AAAA00000000000000001000 /* Build configuration list for PBXNativeTarget "$PROJECT_NAME" */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				AAAA00000000000000010001 /* Debug */,
				AAAA00000000000000010002 /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		};
		AAAA00000000000000002000 /* Build configuration list for PBXProject "$PROJECT_NAME" */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				AAAA00000000000000010003 /* Debug */,
				AAAA00000000000000010004 /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		};
/* End XCConfigurationList section */
	};
	rootObject = $PROJECT_UUID /* Project object */;
}
PBXEOF

# Create Assets files
cat > "$PROJECT_NAME/Assets.xcassets/Contents.json" << 'EOF'
{"info":{"author":"xcode","version":1}}
EOF

cat > "$PROJECT_NAME/Assets.xcassets/AppIcon.appiconset/Contents.json" << 'EOF'
{"images":[{"idiom":"universal","platform":"ios","size":"1024x1024"}],"info":{"author":"xcode","version":1}}
EOF

cat > "$PROJECT_NAME/Assets.xcassets/AccentColor.colorset/Contents.json" << 'EOF'
{"colors":[{"idiom":"universal"}],"info":{"author":"xcode","version":1}}
EOF

echo "✅ Project created successfully!"
echo "📁 Location: $(pwd)/$PROJECT_NAME.xcodeproj"
