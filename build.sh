#!/bin/bash
# Mengunduh template Android dari Google
git clone https://github.com/GoogleChromeLabs/svgomg-twa.git twa-template
cd twa-template

# Mengganti nama paket dan URL sesuai milik Anda
sed -i 's/com.svgomg.twa/com.mikrobelajar.app/g' app/build.gradle
sed -i 's|https://svgomg.com|https://mikrobelajar.vercel.app|g' app/src/main/AndroidManifest.xml
sed -i 's/SVGOMG/Mikro Belajar/g' app/src/main/res/values/strings.xml

# Menghapus ikon bawaan agar tidak error
rm -rf app/src/main/res/mipmap-*

# Membuat ikon kosong sementara
mkdir -p app/src/main/res/mipmap-hdpi
echo "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==" | base64 -d > app/src/main/res/mipmap-hdpi/ic_launcher.png

# Build APK
chmod +x gradlew
./gradlew assembleDebug
