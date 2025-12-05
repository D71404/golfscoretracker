# Building iOS and Android Apps

This guide will help you create installable IPA (iOS) and APK (Android) files for your Golf Score Tracker app.

## Prerequisites

1. **Expo Account** (free): Create one at https://expo.dev/signup
2. **Apple Developer Account** (for iOS): $99/year - Required for installing on physical iOS devices
   - You can use a free Apple ID for simulator builds, but physical devices need a paid account

## Quick Start

### Option 1: Use the Build Scripts (Easiest)

**For iOS:**
```bash
./build-ios.sh
```

**For Android:**
```bash
./build-android.sh
```

### Option 2: Manual Commands

**Step 1: Login to EAS**
```bash
export PATH="$HOME/.bun/bin:$PATH"
bunx eas-cli login
```
This will open a browser or prompt for your Expo credentials.

**Step 2: Build iOS (IPA file)**
```bash
bunx eas-cli build --platform ios --profile preview
```

**Step 3: Build Android (APK file)**
```bash
bunx eas-cli build --platform android --profile preview
```

## What Happens During Build

1. **Login**: You'll be prompted to log in to your Expo account (first time only)
2. **Build Process**: The build runs in the cloud (10-20 minutes)
3. **Download**: You'll get a download link when the build completes

## Installing on Your Phone

### iOS (IPA file)
1. Download the IPA file from the build link
2. Install using one of these methods:
   - **TestFlight** (recommended): Upload to App Store Connect, then install via TestFlight app
   - **AltStore/Sideloadly**: Use third-party tools to install IPA files
   - **Xcode**: Connect iPhone, open Xcode, and install via Devices window

**Note**: iOS requires your device UDID to be registered with your Apple Developer account for direct installation.

### Android (APK file)
1. Download the APK file from the build link
2. Enable "Install from Unknown Sources" on your Android device
3. Transfer APK to your phone and tap to install

## Build Profiles

- **preview**: Creates installable files (IPA/APK) for testing
- **production**: Creates files ready for App Store/Play Store submission
- **development**: Creates development builds with debugging tools

## Troubleshooting

**Build fails?**
- Make sure you're logged in: `bunx eas-cli whoami`
- Check your Expo account has build credits (free tier includes some)
- Verify app.json configuration is correct

**Can't install on iOS device?**
- Ensure your device UDID is registered in Apple Developer account
- Use TestFlight for easier distribution
- Check that your Apple Developer account is active

**Need help?**
- EAS Build docs: https://docs.expo.dev/build/introduction/
- Expo Discord: https://chat.expo.dev/

