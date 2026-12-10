# Nettoyage des anciens fichiers après avoir copié la livraison dans votre projet.
# À lancer depuis la racine du projet (là où se trouve pubspec.yaml) :
#   powershell -ExecutionPolicy Bypass -File .\nettoyer_ancien_projet.ps1
$ErrorActionPreference = "SilentlyContinue"
if (-not (Test-Path ".\pubspec.yaml")) { Write-Host "Lancez ce script depuis la racine du projet (pubspec.yaml introuvable)."; exit 1 }

# 1. Anciens scripts Gradle (Groovy) remplacés par les versions .kts
$anciens = @(
  "android\settings.gradle",
  "android\build.gradle",
  "android\app\build.gradle",
  # 2. Ancien package Kotlin (ancien identifiant com.retrytech.*)
  "android\app\src\main\kotlin\com\retrytech",
  "android\app\src\main\java\io\flutter\plugins\GeneratedPluginRegistrant.java",
  # 3. Dossiers générés / caches (seront recréés par Flutter)
  "build", ".dart_tool", ".flutter-plugins", ".flutter-plugins-dependencies",
  "android\app\build", "android\app\release", "android\build", "android\.gradle", "android\.idea", "android\.kotlin",
  "ios\Pods", "ios\.symlinks", "ios\Podfile.lock", "ios\build",
  "ios\Flutter\Generated.xcconfig", "ios\Flutter\flutter_export_environment.sh"
)
foreach ($f in $anciens) {
  if (Test-Path $f) { Remove-Item -Recurse -Force $f; Write-Host "Supprimé : $f" }
}

# 4. Si le projet est sous git : retirer du suivi les dossiers de build déjà commités
if (Test-Path ".git") {
  git rm -r --cached --quiet --ignore-unmatch build android/app/build android/build android/.gradle android/.idea android/app/release ios/Pods ios/.symlinks .dart_tool android/settings.gradle android/build.gradle android/app/build.gradle android/app/src/main/kotlin/com/retrytech
  Write-Host "Dossiers de build retirés du suivi git (les fichiers .gitignore empêchent leur retour)."
}

Write-Host "`nTerminé. Lancez maintenant :"
Write-Host "  flutter clean"
Write-Host "  flutter pub get"
Write-Host "  flutter build appbundle --release"
