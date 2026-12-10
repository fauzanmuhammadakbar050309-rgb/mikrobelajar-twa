#!/bin/bash
# Mengunduh template TWA terbaru yang mendukung JDK 17
git clone https://github.com/GoogleChrome/android-browser-helper.git twa-template
cd twa-template

# Pindah ke folder proyek TWA
cd demos/twa-demo

# Ganti nama paket dan URL
sed -i 's/com.google.androidbrowserhelper.demos.twa/com.mikrobelajar.app/g' app/build.gradle
sed -i 's|https://google.com|https://mikrobelajar.vercel.app|g' app/src/main/AndroidManifest.xml
sed -i 's/TWA Demo/Mikro Belajar/g' app/src/main/res/values/strings.xml

# Siapkan ikon placeholder
mkdir -p app/src/main/res/mipmap-hdpi
echo "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==" | base64 -d > app/src/main/res/mipmap-hdpi/ic_launcher.png

# Build
chmod +x gradlew
./gradlew assembleDebug
