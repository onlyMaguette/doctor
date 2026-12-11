# Refonte design v2 : Doctor et Patient

## Intention
Une identité « nuit médicale », dérivée du logo : un bleu nuit profond (#0B1F3A → #2A62B0) pour les en-têtes et les moments forts, le bleu du logo (#4A8FE0) pour les actions, et trois couleurs d'accompagnement (menthe #17B394, violet #7B6CF0, ambre #F0A23B) pour les catégories et les états. La typographie reste Montserrat, avec une hiérarchie plus marquée (grands titres en ExtraBold, libellés en Medium).

## Ce qui change vraiment
- **Plus aucune photo de personne décorative.** Les photos des en-têtes et les silhouettes ont disparu. À la place : une illustration vectorielle de marque (logo en orbite, cartes flottantes, tracé ECG) et des avatars-monogrammes colorés et stables pour chaque nom. Les photos envoyées par les utilisateurs restent affichées en petite pastille quand elles existent (`Brand.showUserPhotos` dans `lib/common/brand.dart` permet de les masquer partout).
- **Un seul système d'en-tête** : fond nuit avec motif de croix médicales discret, titre blanc, boutons en verre dépoli. Il est partagé par tous les écrans (TopBarArea, en-têtes d'onglets, profils, agenda).
- **Écrans recomposés** : accueil Patient (salutation, recherche, rendez-vous du jour en billet, spécialités en tuiles), fiche médecin (bandeau de chiffres clés, diplômes et adresse), agenda Doctor (semaine intégrée à l'en-tête), demandes (carte avec date en bandeau pleine largeur), profils, portefeuilles (carte de solde de marque), rapport des gains.
- **États vides illustrés** avec une icône propre à chaque contexte.
- **Libellés français corrigés** : Accueil, Type, S'inscrire, Refuser, Patients, Patients satisfaits, Votre problème.
- Corrections : débordement du bouton « Ajouter … » du profil Doctor, axe du graphique des gains, libellés de transaction qui se tronquaient.

## Inchangé
Règles métier, appels API, navigation, fonctionnalités, configuration Android et iOS. Seul `lib/` a été modifié.

## Safe Area
Gestion centralisée inchangée dans son principe : les en-têtes portent la marge du haut, les barres et boutons du bas utilisent `SafeBottomArea` ou la barre de navigation, les listes ajoutent la marge basse du système (plus la place du bouton flottant quand il existe), les feuilles modales utilisent `SheetSafeArea`.

## Aperçus
`apercus_v2/` : quatre planches de présentation et chaque écran en 1170×2532, rendus depuis le vrai code de l'application avec des données d'exemple.
