#!/bin/bash
set -e 

echo "Mengunduh template..."
git clone https://github.com/GoogleChromeLabs/svgomg-twa.git twa-template
cd twa-template

echo "Mengganti nama paket dan URL..."
sed -i 's/com.svgomg.twa/com.mikrobelajar.app/g' app/build.gradle
sed -i 's|https://svgomg.com|https://mikrobelajar.vercel.app|g' app/src/main/AndroidManifest.xml
sed -i 's/SVGOMG/Mikro Belajar/g' app/src/main/res/values/strings.xml

echo "Membuat ikon placeholder..."
mkdir -p app/src/main/res/mipmap-hdpi
echo "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==" | base64 -d > app/src/main/res/mipmap-hdpi/ic_launcher.png

echo "Mulai build APK..."
chmod +x gradlew
./gradlew assembleDebug
