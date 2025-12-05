#!/bin/bash
# iOS Build Script for TestFlight - Golf Score Tracker

export PATH="$HOME/.bun/bin:$PATH"

echo "🚀 Building iOS app for TestFlight..."
echo ""
echo "This build will create an IPA file ready for TestFlight submission."
echo "Build time: 10-20 minutes"
echo ""

# Check if logged in
if ! bunx eas-cli whoami &>/dev/null; then
    echo "📱 Please log in to your Expo account:"
    bunx eas-cli login
    echo ""
fi

echo "🔨 Starting iOS build (production profile for TestFlight)..."
bunx eas-cli build --platform ios --profile production

echo ""
echo "✅ Build complete!"
echo ""
echo "Next steps:"
echo "1. Download the IPA file from the link above"
echo "2. Go to App Store Connect (https://appstoreconnect.apple.com)"
echo "3. Upload the IPA to TestFlight"
echo "4. Add testers and distribute!"

