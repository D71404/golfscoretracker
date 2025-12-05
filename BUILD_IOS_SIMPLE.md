# Build iOS IPA for TestFlight - Simple Guide

## 🎯 Easiest Method: Use Codemagic (Recommended)

Codemagic is specifically designed for mobile apps and works perfectly with Capacitor!

### Step 1: Sign Up (Free Tier Available)
1. Go to https://codemagic.io
2. Sign up with GitHub (free tier: 500 build minutes/month)
3. Connect your repository

### Step 2: Configure Build
1. **Click "Add application"**
2. **Select your repository**
3. **Choose "iOS" as platform**
4. **Codemagic auto-detects Capacitor!**

### Step 3: Build Settings
Codemagic will auto-configure, but you can customize:
- **Bundle ID**: `app.rork.golf.score.tracker`
- **Version**: Auto-increment
- **Signing**: Upload your certificates or use Codemagic's managed signing

### Step 4: Start Build
1. **Click "Start new build"**
2. **Select branch** (usually `main` or `master`)
3. **Click "Start build"**
4. **Wait 15-20 minutes**

### Step 5: Get Your IPA
1. **Download IPA** from Codemagic dashboard
2. **Or** Codemagic can upload directly to TestFlight!

## 🚀 Alternative: Commit & Use EAS Build

If you want to try EAS Build:

### Step 1: Commit Your Changes
```bash
git add .
git commit -m "Ready for iOS build"
```

### Step 2: Build with EAS
```bash
bunx eas-cli build --platform ios --profile production
```

### Step 3: Download IPA
- Build takes 10-20 minutes
- Download link provided when complete

## 📱 Upload to TestFlight

After you have the IPA file:

1. **Go to App Store Connect**: https://appstoreconnect.apple.com
2. **Sign in** with your Apple Developer account
3. **Select your app** (create one if needed):
   - App Name: "Golf Score Tracker"
   - Bundle ID: `app.rork.golf.score.tracker`
4. **Go to TestFlight tab**
5. **Click the "+" button** next to "iOS Builds"
6. **Upload your IPA file**
7. **Wait for processing** (10-30 minutes)
8. **Add testers**:
   - Internal testers (up to 100)
   - External testers (up to 10,000)
9. **Install on iPhone** via TestFlight app!

## ✅ Requirements

- **Apple Developer Account** ($99/year) - Required for TestFlight
- **App Store Connect access** - Linked to your Apple Developer account
- **GitHub account** (for Codemagic) - Free

## 🎉 That's It!

**Codemagic is the easiest option** - it's designed for this exact use case and handles all the complexity for you!

No Xcode needed! 🚀

