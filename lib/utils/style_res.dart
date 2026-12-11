import 'package:doctor_flutter/utils/color_res.dart';
import 'package:flutter/material.dart';

/// Jetons visuels partagés : dégradés issus du logo, ombres, rayons, espacements.
class StyleRes {
  /// Dégradé principal du logo (haut-gauche clair → bas-droite profond).
  static const linearGradient = LinearGradient(
    colors: [ColorRes.crystalBlue, ColorRes.tuftsBlue100],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Dégradé plus profond, pour les en-têtes immersifs.
  static const headerGradient = LinearGradient(
    colors: [Color(0xff0B1F3A), Color(0xff123764), Color(0xff2A62B0)],
    stops: [0, 0.55, 1],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const linearGreyGradient = LinearGradient(
    colors: [ColorRes.whiteSmoke, ColorRes.whiteSmoke],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Rayons
  static const double radiusS = 10;
  static const double radiusM = 14;
  static const double radiusL = 20;
  static const double radiusXL = 28;

  // Espacements
  static const double gutter = 20;

  /// Ombre douce des cartes.
  static List<BoxShadow> cardShadow = [
    BoxShadow(
        color: const Color(0xff1E3A66).withValues(alpha: 0.06),
        blurRadius: 20,
        spreadRadius: -6,
        offset: const Offset(0, 8)),
    BoxShadow(
        color: const Color(0xff1E3A66).withValues(alpha: 0.03),
        blurRadius: 3,
        offset: const Offset(0, 1)),
  ];

  /// Ombre des éléments flottants (barre de navigation, boutons principaux).
  static List<BoxShadow> floatingShadow = [
    BoxShadow(
        color: const Color(0xff1E3A66).withValues(alpha: 0.10),
        blurRadius: 24,
        offset: const Offset(0, 8)),
  ];

  static List<BoxShadow> primaryShadow = [
    BoxShadow(
        color: ColorRes.primary.withValues(alpha: 0.28),
        blurRadius: 20,
        spreadRadius: -6,
        offset: const Offset(0, 10)),
  ];

  /// Décoration standard d'une carte blanche.
  static BoxDecoration card(
          {double radius = radiusL,
          Color color = ColorRes.white,
          bool border = true}) =>
      BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: border
            ? Border.all(color: ColorRes.border.withValues(alpha: 0.7))
            : null,
        boxShadow: cardShadow,
      );
}

/// Décoration des sections de contenu (profil, détails…).
class SectionStyle {
  static BoxDecoration get decoration => BoxDecoration(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(StyleRes.radiusL),
        border: Border.all(color: ColorRes.border),
      );

  /// Même apparence que [decoration], à utiliser avec un widget [Material]
  /// lorsque la carte contient des ListTile ou des effets d'encre (InkWell) :
  /// un fond peint par un DecoratedBox masquerait leurs couleurs et leurs ondulations.
  static ShapeBorder get shape => RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(StyleRes.radiusL),
        side: const BorderSide(color: ColorRes.border),
      );

  static const EdgeInsets margin = EdgeInsets.fromLTRB(20, 0, 20, 12);

  static const TextStyle title = TextStyle(
      fontSize: 15.5,
      fontFamily: 'bold',
      color: ColorRes.ink,
      letterSpacing: -0.1);
}
