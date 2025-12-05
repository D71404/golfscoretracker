#!/bin/bash
# iOS Build Script - Run this in your terminal

export PATH="$HOME/.bun/bin:$PATH"

echo "🚀 Building iOS app..."
echo ""
echo "IMPORTANT: Before building for TestFlight, make sure you:"
echo "1. Resolved App Store Connect agreements at: https://appstoreconnect.apple.com"
echo "2. Have your Apple Developer account ready"
echo ""

# Check if logged in to EAS
if ! bunx eas-cli whoami &>/dev/null; then
    echo "📱 Logging in to Expo..."
    bunx eas-cli login
    echo ""
fi

echo "Choose build type:"
echo "1) Preview (IPA for direct installation - no App Store Connect needed)"
echo "2) Production (IPA for TestFlight - requires App Store Connect agreements resolved)"
echo ""
read -p "Enter choice (1 or 2): " choice

if [ "$choice" == "2" ]; then
    echo ""
    echo "🔨 Building iOS app for TestFlight (production)..."
    echo "You'll be prompted for Apple account credentials."
    bunx eas-cli build --platform ios --profile production
else
    echo ""
    echo "🔨 Building iOS app for direct installation (preview)..."
    echo "You'll be prompted for Apple account credentials."
    bunx eas-cli build --platform ios --profile preview
fi

echo ""
echo "✅ Build started! Check the output above for build URL."
echo "The IPA file will be available for download when the build completes (10-20 minutes)."

