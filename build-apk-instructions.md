# Building Android APK - Instructions

## ✅ What's Already Done

- ✅ React app built and optimized
- ✅ Capacitor Android platform configured
- ✅ All web assets synced to Android
- ✅ All plugins installed

## 🚀 Build APK - Choose One Method

### Method 1: Using Android Studio (Easiest - Recommended)

Android Studio includes its own JDK, so it will work regardless of your system Java version.

1. **Open the project in Android Studio:**
   ```bash
   cd /Users/dan/Downloads/rork-golf-score-tracker-main
   bunx cap open android
   ```

2. **In Android Studio:**
   - Wait for Gradle sync to complete (may take a few minutes first time)
   - Go to menu: **Build** → **Build Bundle(s) / APK(s)** → **Build APK(s)**
   - Wait for build to complete (2-5 minutes)
   - When done, click **locate** in the notification, or find the APK at:
     ```
     android/app/build/outputs/apk/debug/app-debug.apk
     ```

### Method 2: Install Java 17 and Build via Command Line

1. **Install Java 17:**
   ```bash
   brew install openjdk@17
   ```

2. **Set JAVA_HOME:**
   ```bash
   export JAVA_HOME=$(/usr/libexec/java_home -v 17)
   ```

3. **Build APK:**
   ```bash
   cd /Users/dan/Downloads/rork-golf-score-tracker-main/android
   ./gradlew assembleDebug
   ```

4. **Find your APK:**
   ```
   android/app/build/outputs/apk/debug/app-debug.apk
   ```

### Method 3: Use Android Studio's Gradle Wrapper

If Android Studio is installed but you prefer command line:

1. **Open Android Studio once** to let it download its JDK
2. **Find Android Studio's JDK path** (usually in Android Studio settings)
3. **Set JAVA_HOME to Android Studio's JDK:**
   ```bash
   export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
   cd /Users/dan/Downloads/rork-golf-score-tracker-main/android
   ./gradlew assembleDebug
   ```

## 📱 Installing the APK

Once you have the APK file:

1. **Transfer to your Android device** (via USB, email, or cloud storage)
2. **Enable "Install from Unknown Sources"** in Android settings
3. **Tap the APK file** to install
4. **Open the app** - "Golf Score Tracker"

## 🎯 Quick Start (Recommended)

Just run:
```bash
cd /Users/dan/Downloads/rork-golf-score-tracker-main
bunx cap open android
```

Then in Android Studio: **Build → Build Bundle(s) / APK(s) → Build APK(s)**

That's it! 🎉

