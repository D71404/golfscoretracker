# Building iOS IPA in the Cloud (No Xcode Needed!)

## ✅ Perfect Solution for You!

You can build the iOS IPA file **directly in the cloud** using EAS Build, then upload it to TestFlight. No Xcode needed!

## 🚀 Quick Start - Build for TestFlight

### Step 1: Login to EAS

```bash
bunx eas-cli login
```

This will open a browser to log in with your Expo account (free to create at https://expo.dev/signup).

### Step 2: Build iOS IPA for TestFlight

```bash
bunx eas-cli build --platform ios --profile production
```

Or use the provided script:
```bash
./build-ios-testflight.sh
```

### Step 3: Wait for Build (10-20 minutes)

- The build runs in the cloud
- You'll get a download link when it completes
- The IPA file will be ready for TestFlight upload

### Step 4: Upload to TestFlight

1. **Download the IPA** from the build link
2. **Go to App Store Connect**: https://appstoreconnect.apple.com
3. **Select your app** (or create a new one)
4. **Go to TestFlight tab**
5. **Click "+" to add a new build**
6. **Upload the IPA file** you downloaded
7. **Wait for processing** (10-30 minutes)
8. **Add testers** and distribute!

## 📋 Requirements

- **Expo account** (free) - Sign up at https://expo.dev/signup
- **Apple Developer account** ($99/year) - Required for TestFlight
- **App Store Connect access** - Linked to your Apple Developer account

## 🔧 Alternative: Preview Build (For Testing)

If you want to test first without TestFlight:

```bash
bunx eas-cli build --platform ios --profile preview
```

This creates an IPA you can install directly via:
- **AltStore** (free, requires AltServer on Mac/PC)
- **Sideloadly** (free, Windows/Mac)
- **Xcode** (if you have access to a Mac later)

## 📝 Important Notes

1. **First Build**: May take longer (20-30 minutes) as it sets up the build environment
2. **Subsequent Builds**: Usually faster (10-15 minutes)
3. **Build Limits**: Free Expo accounts have build limits, paid plans have more
4. **Apple Developer**: You'll need to provide your Apple Developer credentials during the build

## 🎯 Complete Workflow

```bash
# 1. Login (first time only)
bunx eas-cli login

# 2. Build for TestFlight
bunx eas-cli build --platform ios --profile production

# 3. Download IPA when build completes

# 4. Upload to App Store Connect → TestFlight

# 5. Add testers and install on iPhone!
```

## ❓ Troubleshooting

### "No Expo account"
- Sign up free at https://expo.dev/signup
- Then run `bunx eas-cli login`

### "Apple Developer credentials required"
- You'll be prompted during the build
- Enter your Apple ID and app-specific password
- Or configure credentials in App Store Connect first

### "Build failed"
- Check the build logs at https://expo.dev
- Make sure all dependencies are in package.json
- Ensure your code is committed (if using git)

## 🎉 That's It!

No Xcode needed - everything happens in the cloud! 🚀

