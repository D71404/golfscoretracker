#!/bin/bash
# Android Build Script for Golf Score Tracker

export PATH="$HOME/.bun/bin:$PATH"

echo "🚀 Starting Android Build Process..."
echo ""
echo "Step 1: Logging into EAS (if not already logged in)"
bunx eas-cli login

echo ""
echo "Step 2: Building Android app (APK file)"
echo "This will take 10-20 minutes and build in the cloud..."
bunx eas-cli build --platform android --profile preview

echo ""
echo "✅ Build complete! Check the output above for download link."
echo "You can also check: https://expo.dev/accounts/[your-account]/builds"

