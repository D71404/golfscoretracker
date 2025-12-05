# Building iOS IPA File

## ✅ Setup Complete

- ✅ iOS platform added
- ✅ Web assets synced to iOS
- ✅ Xcode project opened

## 📱 Building the IPA in Xcode

### Step 1: Install CocoaPods (if needed)

If you see CocoaPods warnings, install it first:
```bash
sudo gem install cocoapods
cd ios/App
pod install
```

### Step 2: Configure Signing in Xcode

1. **Select the project** in the left sidebar (top "App" item)
2. **Select the "App" target** in the main panel
3. **Go to "Signing & Capabilities" tab**
4. **Check "Automatically manage signing"**
5. **Select your Team** (your Apple Developer account)
   - If you don't have a team, you'll need to:
     - Sign in with your Apple ID in Xcode → Preferences → Accounts
     - Or enroll in Apple Developer Program ($99/year)

### Step 3: Select Build Target

1. **Select your device** from the device dropdown (top toolbar):
   - Choose "Any iOS Device" for a generic build
   - Or select a connected iPhone/iPad
   - Or choose a simulator for testing

### Step 4: Build the IPA

#### Option A: Archive and Export (Recommended for Distribution)

1. **Product → Archive** (or press `Cmd + B` then `Product → Archive`)
2. Wait for the archive to complete
3. **Window → Organizer** will open automatically
4. **Select your archive** and click **"Distribute App"**
5. Choose distribution method:
   - **App Store Connect** - For TestFlight/App Store
   - **Ad Hoc** - For specific devices (requires device UDIDs)
   - **Enterprise** - For enterprise distribution
   - **Development** - For development/testing
6. Follow the prompts to export the IPA file

#### Option B: Build for Device (Quick Testing)

1. **Connect your iPhone/iPad** via USB
2. **Select your device** from the device dropdown
3. **Product → Run** (or press `Cmd + R`)
4. The app will install directly on your device

### Step 5: Find Your IPA File

After exporting via Archive:
- The IPA file will be saved to the location you choose during export
- Usually saved to `~/Desktop` or a folder you specify

## 📋 Requirements

- **Xcode** installed (from Mac App Store)
- **Apple Developer Account** (free Apple ID works for simulator, $99/year for device builds)
- **macOS** (required for Xcode)

## 🔧 Troubleshooting

### "No signing certificate found"
- Go to Xcode → Preferences → Accounts
- Add your Apple ID
- Select your team in Signing & Capabilities

### "CocoaPods not installed"
```bash
sudo gem install cocoapods
cd ios/App
pod install
```

### "xcodebuild requires Xcode"
- Make sure Xcode (not just Command Line Tools) is installed
- Run: `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`

## 📝 Notes

- **Development builds** can be installed directly on connected devices
- **Ad Hoc builds** require device UDIDs to be registered
- **App Store builds** require App Store Connect setup
- IPA files are typically 20-50MB in size

