#!/bin/bash

# Exit on any error
set -e

echo "🚀 Starting Capacitor setup..."

# 1. Create capacitor.config.json
echo '{
  "appId": "com.pixelnotes.app",
  "appName": "PixelNotes",
  "webDir": "www",
  "bundledWebRuntime": false
}' > capacitor.config.json

echo "✅ Created capacitor.config.json"

# 2. Create the 'www' directory and copy web assets
mkdir -p www
echo "✅ Created www directory"

# Copy all relevant web files and folders
rsync -a \
  --exclude '.git' \
  --exclude '.gitignore' \
  --exclude 'node_modules' \
  --exclude 'package.json' \
  --exclude 'package-lock.json' \
  --exclude 'capacitor.config.json' \
  --exclude 'android' \
  --exclude 'ios' \
  --exclude 'www' \
  --exclude 'GEMINI.md' \
  --exclude 'NoteAppPWAref.md' \
  --exclude 'README.md' \
  --exclude '.firebaserc' \
  --exclude 'firebase.json' \
  --exclude 'firebase-debug.log' \
  --exclude '.firebase' \
  --exclude '.genkit' \
  --exclude 'Screenshots' \
  --exclude 'newUIelements' \
  --exclude 'setup_capacitor.sh' \
  --exclude '.gem' \
  . ./www/

echo "✅ Copied web assets to www directory"

# 3. Add the Android platform
npm install @capacitor/android
npx cap add android

echo "✅ Added Android platform"

# 4. Sync the web assets with the native project
npx cap sync

echo "✅ Synced web assets"

echo "🎉 All done! Your Capacitor project is ready."
echo "Next steps:"
echo "1. Open Android Studio."
echo "2. Go to 'File' > 'Open'."
echo "3. Navigate to your project folder (/storage/emulated/0/Documents/Projects/PWAs/CAP_PixelNotes/PixelNotes/) and select the 'android' directory."
echo "4. Let the project sync with Gradle."
echo "5. Run the app on an emulator or a connected device."
