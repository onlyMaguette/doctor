#!/usr/bin/env bash
# Équivalent macOS/Linux de nettoyer_ancien_projet.ps1 — à lancer depuis la racine du projet.
set -u
[ -f pubspec.yaml ] || { echo "Lancez ce script depuis la racine du projet."; exit 1; }
rm -rf android/settings.gradle android/build.gradle android/app/build.gradle \
  android/app/src/main/kotlin/com/retrytech \
  android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java \
  build .dart_tool .flutter-plugins .flutter-plugins-dependencies \
  android/app/build android/app/release android/build android/.gradle android/.idea android/.kotlin \
  ios/Pods ios/.symlinks ios/Podfile.lock ios/build \
  ios/Flutter/Generated.xcconfig ios/Flutter/flutter_export_environment.sh
if [ -d .git ]; then
  git rm -r --cached --quiet --ignore-unmatch build android/app/build android/build android/.gradle android/.idea \
    android/app/release ios/Pods ios/.symlinks .dart_tool android/settings.gradle android/build.gradle \
    android/app/build.gradle android/app/src/main/kotlin/com/retrytech
fi
echo "Terminé. Lancez : flutter clean && flutter pub get && flutter build appbundle --release"
