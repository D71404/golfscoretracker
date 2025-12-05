#!/bin/bash
# EAS Build Pre-install Hook
# This ensures package.json is accessible

set -e

echo "EAS Build Pre-install Hook"
echo "Current directory: $(pwd)"
echo "Looking for package.json..."

# Ensure we're in the project root
if [ ! -f "package.json" ]; then
    echo "package.json not found in current directory"
    echo "Contents of current directory:"
    ls -la
    echo "Trying to find package.json..."
    find . -name "package.json" -type f 2>/dev/null || echo "package.json not found anywhere"
    exit 1
fi

echo "✓ package.json found"
cat package.json | head -5

