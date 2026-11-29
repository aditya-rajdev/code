#!/bin/bash
set -e

echo "=== CodeArena Vercel Build Script ==="

# Check if flutter is already in PATH
if command -v flutter &> /dev/null; then
    echo "Found Flutter in PATH: $(flutter --version | head -n 1)"
else
    echo "Installing Flutter stable SDK..."
    git clone https://github.com/flutter/flutter.git --depth 1 -b stable /tmp/flutter
    export PATH="$PATH:/tmp/flutter/bin"
fi

echo "Flutter version:"
flutter --version

echo "Disabling analytics & enabling web..."
flutter config --no-analytics
flutter config --enable-web

echo "Fetching packages..."
flutter pub get

echo "Building Flutter Web release bundle..."
flutter build web --release

echo "=== Build Complete! Output directory: build/web ==="
ls -la build/web
