# Publier Doctor et Patient sur Google Play et l'App Store

## Ce qui est déjà en place dans les projets

| | Doctor | Patient |
|---|---|---|
| Identifiant Android / iOS | `com.docpatcare.doctor` | `com.docpatcare.patient` |
| Nom affiché | Doctor | Patient |
| Version Android | `appVersionCode` / `appVersionName` en haut de `android/app/build.gradle.kts` | idem |
| Version iOS | ligne `version:` de `pubspec.yaml` | idem |
| Signature Android | `android/key.properties` + `android/app/upload-keystore.jks` | idem (même clé) |
| Équipe Apple | WGTZ762S3W | WGTZ762S3W |

**Clé d'importation Android** : alias `upload`, PKCS12, valide jusqu'en 2124.
- SHA-1 : `49:A9:16:57:85:12:7C:6B:96:11:77:6D:36:F6:02:1D:BF:B8:29:A4`
- SHA-256 : `67:0A:81:C7:61:06:35:A1:BB:7C:F4:0B:CA:47:41:61:BD:6D:0C:DD:92:E2:44:8E:9C:B5:72:50:DD:C0:0E:F3`

`key.properties` et le `.jks` sont exclus de Git (`android/.gitignore`). Garde-en une copie de sauvegarde hors du projet : sans eux, plus aucune mise à jour ne peut être signée.

## À régler AVANT la première publication

1. **Adresse du serveur** : `lib/utils/const_res.dart` pointe vers une IP locale en `http://`. Une appli publiée ne peut pas joindre ton réseau local, et Apple comme Google attendent du HTTPS. Mets l'adresse publique en `https://` du backend dans les deux applis.
2. **Clé Google Maps (Doctor)** : `---- Map Key ----` est encore un texte d'exemple dans `android/app/src/main/AndroidManifest.xml` et `ios/Runner/AppDelegate.swift`. Sans vraie clé, la carte des lieux de consultation reste vide.
3. **Firebase (connexion par SMS de Doctor)** : dans la console Firebase, appli Android, ajoute les empreintes SHA-1 et SHA-256 ci-dessus, **et** celles de la « clé de signature d'application » que Google Play affiche après le premier envoi (Play Console › Intégrité de l'appli). Retélécharge ensuite `google-services.json`.

## Google Play

```bash
flutter clean
flutter pub get
flutter build appbundle --release
```
Le fichier à envoyer est `build/app/outputs/bundle/release/app-release.aab`.

- Le build s'arrête avec un message clair si `key.properties` ou la clé manque. Un paquet signé avec la clé de debug ne peut donc jamais partir.
- La tâche `verifier16Ko` contrôle ensuite les bibliothèques natives (exigence Android 15+).
- Dans la Play Console : crée l'appli, active la signature d'application par Google Play, envoie l'AAB en test interne. Remplis ensuite la fiche, la classification du contenu et la section « Sécurité des données ». Les données concernées sont le nom, l'e-mail, le téléphone, les photos, l'audio et la vidéo des consultations, les données de santé, et les paiements pour Patient.

## App Store (sur un Mac avec Xcode)

```bash
flutter clean
flutter pub get
cd ios && pod install --repo-update && cd ..
flutter build ipa --release
```
Envoie ensuite `build/ios/ipa/*.ipa` avec l'app **Transporter**. Tu peux aussi ouvrir `build/ios/archive/Runner.xcarchive` dans Xcode, puis Distribute App › App Store Connect.

- Dans Xcode (Runner › Signing & Capabilities) : équipe WGTZ762S3W, « Automatically manage signing » coché, capacité **Push Notifications** présente. Xcode passe tout seul `aps-environment` en production à l'export App Store.
- Dans App Store Connect : crée l'appli avec le même identifiant, puis remplis la fiche et les « Données collectées » (mêmes catégories que pour Google). Fournis aussi des comptes de démonstration pour l'examen : un médecin et un patient de test.
- Déjà prêt dans le projet :
  - le manifeste de confidentialité `PrivacyInfo.xcprivacy` ;
  - les textes d'autorisation en français (caméra, micro, photos, position) ;
  - la déclaration de chiffrement (`ITSAppUsesNonExemptEncryption = NO`), qui évite la question à chaque envoi.

## Chaque mise à jour

- **Google Play** : en haut de `android/app/build.gradle.kts`, augmente `appVersionCode` (il doit toujours augmenter) et ajuste `appVersionName`.
- **App Store** : dans `pubspec.yaml`, augmente la version, par exemple de `1.0.0+1` à `1.0.1+2`. Le nombre après `+` doit toujours augmenter.
- Garde les deux alignés (même `appVersionName` que la partie avant le `+`).
