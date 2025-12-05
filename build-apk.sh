#!/bin/bash
# Build Android APK Script

echo "🔨 Building Android APK for Golf Score Tracker"
echo ""

# Check if Android Studio is installed
if [ -d "/Applications/Android Studio.app" ]; then
    echo "✅ Android Studio found"
    echo ""
    echo "Opening Android Studio..."
    echo "Once Android Studio opens:"
    echo "1. Wait for Gradle sync to complete"
    echo "2. Go to: Build → Build Bundle(s) / APK(s) → Build APK(s)"
    echo "3. APK will be at: android/app/build/outputs/apk/debug/app-debug.apk"
    echo ""
    
    cd "$(dirname "$0")"
    bunx cap open android
else
    echo "⚠️  Android Studio not found"
    echo ""
    echo "Please install Android Studio from: https://developer.android.com/studio"
    echo ""
    echo "Or try building manually:"
    echo "1. Install Java 17 or Java 21"
    echo "2. Set JAVA_HOME to that version"
    echo "3. Run: cd android && ./gradlew assembleDebug"
    echo ""
    exit 1
fi

