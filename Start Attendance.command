#!/bin/bash
# Start Attendance macOS App
open -a Attendance || open /Applications/Attendance.app 2>/dev/null || open "$(dirname "$0")/.build/xcode/Build/Products/Debug/AttendanceMac.app"
echo "✅ Attendance app started in the Menu Bar!"
