#!/bin/bash
set -e # Hentikan script jika ada error

echo "Mengunduh template..."
git clone https://github.com/GoogleChrome/android-browser-helper.git twa-template
cd twa-template/demos/twa-demo

echo "Mengganti nama paket dan URL..."
sed -i 's/com.google.androidbrowserhelper.demos.twa/com.mikrobelajar.app/g' app/build.gradle
sed -i 's|https://google.com|https://mikrobelajar.vercel.app|g' app/src/main/AndroidManifest.xml

echo "Membuat ikon placeholder..."
mkdir -p app/src/main/res/mipmap-hdpi
echo "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==" | base64 -d > app/src/main/res/mipmap-hdpi/ic_launcher.png

echo "Mulai build APK..."
chmod +x gradlew
./gradlew assembleDebug
