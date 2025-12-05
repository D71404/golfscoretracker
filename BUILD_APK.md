# Building Android APK

## Option 1: Using Android Studio (Recommended)

1. **Open Android Studio**
   ```bash
   cd /Users/dan/Downloads/rork-golf-score-tracker-main
   bunx cap open android
   ```

2. **In Android Studio:**
   - Wait for Gradle sync to complete
   - Go to `Build` → `Build Bundle(s) / APK(s)` → `Build APK(s)`
   - Wait for build to complete
   - APK will be at: `android/app/build/outputs/apk/debug/app-debug.apk`

## Option 2: Using Command Line (if Java version is compatible)

```bash
cd /Users/dan/Downloads/rork-golf-score-tracker-main/android
./gradlew assembleDebug
```

The APK will be at: `android/app/build/outputs/apk/debug/app-debug.apk`

## Option 3: Build Release APK (for distribution)

```bash
cd /Users/dan/Downloads/rork-golf-score-tracker-main/android
./gradlew assembleRelease
```

**Note:** Release builds require signing. You'll need to:
1. Generate a keystore
2. Configure signing in `android/app/build.gradle`

## Current Setup

- ✅ React app built and synced to Android
- ✅ Capacitor Android platform configured
- ✅ All plugins installed
- ⚠️ Need compatible Java version or Android Studio to build

## Troubleshooting

If you get Java version errors:
- Install Java 17 (recommended for Gradle 8.2.1)
- Or use Android Studio which includes its own JDK

