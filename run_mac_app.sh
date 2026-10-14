#!/bin/bash
set -e

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
cd "$DIR"

APP_PATH="$DIR/.build/xcode/Build/Products/Debug/AttendanceMac.app"

if [ -d "/Applications/Xcode.app" ]; then
    echo "🔨 Building Attendance for macOS using Xcode..."
    DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcrun xcodebuild \
      -project AttendanceMac.xcodeproj \
      -scheme AttendanceMac \
      -configuration Debug \
      -derivedDataPath .build/xcode \
      build -quiet
else
    echo "ℹ️ Using existing prebuilt AttendanceMac.app bundle..."
fi

if [ -d "$APP_PATH" ]; then
    # Ensure app icon is present
    mkdir -p "$APP_PATH/Contents/Resources"
    if [ -f "$DIR/build/AppIcon.icns" ]; then
        cp -f "$DIR/build/AppIcon.icns" "$APP_PATH/Contents/Resources/AppIcon.icns"
    fi
    
    # Sync to Applications if writable
    if [ -w "/Applications" ]; then
        echo "📦 Updating /Applications/Attendance.app..."
        rm -rf /Applications/Attendance.app
        cp -R "$APP_PATH" /Applications/Attendance.app
    fi

    echo "🚀 Launching Attendance Menu Bar App..."
    killall AttendanceMac 2>/dev/null || true
    sleep 0.5
    if [ -d "/Applications/Attendance.app" ]; then
        open /Applications/Attendance.app
    else
        open "$APP_PATH"
    fi
    echo "✅ Attendance Mac is running in your macOS Menu Bar (top-right of screen)!"
else
    echo "❌ App bundle not found at $APP_PATH"
    exit 1
fi
