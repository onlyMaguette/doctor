# Corrections pour Flutter 3.44.4 et Google Play

## Mise en place de la livraison (important)

Copier la livraison **par-dessus** l'ancien projet laisse les anciens fichiers Gradle (Groovy) en place.
Gradle les lit en priorité, d'où l'erreur `app_plugin_loader ... apply script method`.

Méthode la plus sûre : décompresser la livraison dans un **dossier neuf** et y recopier seulement
`android/key.properties` et votre keystore (.jks).

Si vous copiez par-dessus l'ancien projet, supprimez ensuite les anciens fichiers en lançant depuis la racine :

```powershell
powershell -ExecutionPolicy Bypass -File .\nettoyer_ancien_projet.ps1
```

Le script supprime notamment :
- `android/settings.gradle`, `android/build.gradle`, `android/app/build.gradle` (remplacés par les `.kts`) ;
- `android/app/src/main/kotlin/com/retrytech/` (ancien package de MainActivity) ;
- les dossiers générés : `build/`, `.dart_tool/`, `android/app/build/`, `android/.gradle/`, `ios/Pods/`…

Il retire aussi ces dossiers du suivi git (`git rm --cached`).

### Push git refusé (HTTP 408, ~200 Mo)

Les dossiers de build sont déjà dans un commit local. Les retirer dans un nouveau commit ne suffit pas :
l'ancien commit les contient toujours. Si ce commit n'a pas encore été poussé :

```bash
git reset --soft origin/main     # remplacez main par votre branche ; vos modifications sont conservées
powershell -ExecutionPolicy Bypass -File .\nettoyer_ancien_projet.ps1
git add -A
git commit -m "Migration Flutter 3.44.4, nouveaux identifiants, 16 Ko"
git push
```

Les fichiers `.gitignore` fournis empêchent ensuite tout dossier `build/` d'être versionné.

### Erreur « Unable to delete directory ...\.gradle\caches\...\transforms »

Un programme garde des fichiers du cache Gradle ouverts (Android Studio, VS Code, un démon Java ou Kotlin).
Il n'est normalement pas nécessaire de vider ce cache. Si vous l'avez vidé à moitié :
1. Fermez Android Studio et VS Code.
2. Dans PowerShell : `Get-Process java, kotlin* -ErrorAction SilentlyContinue | Stop-Process -Force`
3. `Remove-Item $env:USERPROFILE\.gradle\caches -Recurse -Force` (doit maintenant réussir sans erreur)
4. Puis `fvm flutter clean`, `fvm flutter pub get`, `fvm flutter run`.

## Nouveaux identifiants

| Application | Android (applicationId / namespace) | iOS (Bundle ID) |
|---|---|---|
| Doctor | `com.docpatcare.doctor` | `com.docpatcare.doctor` |
| Patient | `com.docpatcare.patient` | `com.docpatcare.patient` |

Modifiés dans : `android/app/build.gradle.kts` (namespace + applicationId), dossier Kotlin de
`MainActivity.kt` (`android/app/src/main/kotlin/com/docpatcare/...`), `ios/Runner.xcodeproj/project.pbxproj`,
`android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist`.

**Firebase (à faire avant la mise en production)** : dans la console Firebase (projet `doctor-flutter-b8ff2`),
ajoutez deux applis Android (`com.docpatcare.doctor`, `com.docpatcare.patient`) avec les empreintes
SHA-1/SHA-256 (clé d'upload **et** clé de signature Google Play), et deux applis iOS avec les mêmes Bundle ID,
puis remplacez `google-services.json` et `GoogleService-Info.plist`. Les fichiers fournis ont seulement été
renommés pour que le build passe ; ils doivent être régénérés.

## Version (Android)

À incrémenter uniquement dans `android/app/build.gradle.kts` :

```kotlin
val appVersionCode = 1       // doit être supérieur au dernier versionCode publié
val appVersionName = "1.0.0" // version visible par les utilisateurs
```

Le champ `version` de `pubspec.yaml` ne sert plus que pour iOS.

## Pages mémoire de 16 Ko

- `packaging.jniLibs.useLegacyPackaging = false` : .so non compressées et alignées sur 16 Ko dans l'AAB.
- NDK `flutter.ndkVersion` (r28) ; `jni` est compilé avec `-z max-page-size=16384`.
- Bibliothèques natives contrôlées (segments PT_LOAD ≥ 16 Ko, arm64-v8a et x86_64) : moteur Flutter 3.44.4,
  Agora 4.6.4 + iris (agora_rtc_engine 6.6.4), Fresco 3.6 (Stripe, Patient).
- La tâche `verifier16Ko` revérifie automatiquement après chaque `flutter build appbundle --release`.

## Gradle / Android

- Passage aux scripts Kotlin (`.kts`) du modèle Flutter 3.44 : AGP 9.1.1, Gradle 9.3.1, Kotlin 2.3.20,
  google-services 4.4.4, Java 17.
- compileSdk 37 (exigé par flutter_local_notifications 23 et permission_handler), targetSdk 36, minSdk Flutter (24).
- Signature release via `android/key.properties` (storePassword, keyPassword, keyAlias, storeFile).
  Sans ce fichier, le build release est signé en debug et sera refusé par Google Play.
- Désucrage Java (`desugar_jdk_libs 2.1.4`), symboles natifs dans l'AAB, découpage ABI de l'AAB.
- `android/build.gradle.kts` (racine) : namespace attribué aux anciens plugins qui n'en déclarent pas, et
  compileSdk 37 imposé à tous les plugins (agora_rtc_engine / iris compilaient en API 31, refusé par les
  dépendances AndroidX : erreur `checkDebugAarMetadata`). Sans effet sur le comportement à l'exécution.
- Patient : attribut `package` retiré de l'AndroidManifest (interdit depuis AGP 8).

## Dart / dépendances

- Contrainte SDK passée à `>=3.0.0 <4.0.0` (Doctor bloquait sur `<3.0.0`).
- Toutes les dépendances mises à jour vers des versions compatibles Flutter 3.44.4 (Firebase, Agora,
  flutter_local_notifications 23, permission_handler 13, Stripe 14.2, etc.).
- Code adapté aux nouvelles API : flutter_local_notifications (`initialize(settings:)`, `show(id:, ...)`),
  Flutterwave 1.1 (`charge(context)`), `withOpacity` → `withValues(alpha:)`, import en mauvaise casse
  (`Widget/` → `widget/`) qui cassait le build Doctor sous Linux/Windows.
- Patient : `flutter_paystack` (abandonné, incompatible) remplacé par la page de paiement officielle
  Paystack ouverte dans une WebView (flutter_inappwebview). Le montant est envoyé en sous-unités (×100)
  et le portefeuille n'est crédité que si Paystack confirme `status = success`.
- `video_thumbnail` (abandonné, utilise `jcenter()` supprimé de Gradle 9 → échec du build) remplacé par
  `fc_native_video_thumbnail` 3.0.1 (compatible AGP 9 / Flutter 3.44), via `lib/utils/video_thumbnail_helper.dart`.
  Même comportement : miniature JPEG créée à côté de la vidéo, puis envoyée.
- `flutter_app_badger` (abandonné, AGP 4.1, sans namespace) remplacé par `app_badge_plus` 1.4.0
  (`AppBadgePlus.updateBadge(0)` pour effacer le badge).
- Patient : dépendances non utilisées retirées (geolocator, mailer, twilio_flutter, sendgrid_mailer,
  file_picker) et `dependency_overrides` supprimés.
- `flutter analyze` : 0 erreur, 0 avertissement.

## iOS

- Deployment target iOS 15.0 partout (exigé par Firebase 12) ; `AppFrameworkInfo.plist` au format Flutter 3.44.
- Patient : `@UIApplicationMain` → `@main` ; `Podfile.lock` supprimé (à régénérer par `pod install`).

## Commandes

```bash
flutter clean
flutter pub get
flutter build appbundle --release
```
