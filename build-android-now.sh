#!/bin/bash
# Android APK Build Script - Run this in your terminal

export PATH="$HOME/.bun/bin:$PATH"

echo "🚀 Building Android APK..."
echo ""
echo "This will:"
echo "1. Generate an Android keystore (if needed)"
echo "2. Build your APK file in the cloud (10-20 minutes)"
echo "3. Provide a download link when complete"
echo ""

# Check if logged in to EAS
if ! bunx eas-cli whoami &>/dev/null; then
    echo "📱 Please log in to your Expo account:"
    bunx eas-cli login
    echo ""
fi

echo "🔨 Starting Android build..."
echo "You'll be prompted to generate a keystore - answer 'yes'"
echo ""

bunx eas-cli build --platform android --profile preview

echo ""
echo "✅ Build started! Check the output above for:"
echo "   - Build URL to track progress"
echo "   - Download link (available when build completes)"
echo ""
echo "You can also check builds at: https://expo.dev/accounts/[your-account]/builds"

