import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Gestion centralisée des zones de sécurité (barre d'état, encoche, caméra,
/// barre de navigation Android, Home Indicator iOS).
///
/// Règles appliquées dans toute l'application :
///  * le haut de l'écran est géré par l'en-tête de chaque page
///    (TopBarArea, en-têtes de tableau de bord, écrans d'accueil) ;
///  * le bas est géré par [SafeBottomArea] pour tout élément fixé en bas
///    (boutons d'action, barres de saisie), et par la barre de navigation
///    du tableau de bord ;
///  * les feuilles modales utilisent [SheetSafeArea], qui ajoute la marge
///    basse et suit le clavier ;
///  * le Scaffold retire déjà la marge basse quand une bottomNavigationBar est
///    présente : les SafeArea internes n'ajoutent donc jamais de double marge.
extension SafeInsets on BuildContext {
  /// Marges système réelles de la fenêtre, même dans une route qui les a retirées.
  EdgeInsets get windowPadding =>
      MediaQueryData.fromView(View.of(this)).viewPadding;

  double get safeTop => MediaQuery.paddingOf(this).top;

  double get safeBottom => MediaQuery.paddingOf(this).bottom;

  double get keyboardHeight => MediaQuery.viewInsetsOf(this).bottom;
}

/// Zone fixée en bas d'écran (bouton principal, barre de saisie…).
/// Ajoute la marge du Home Indicator / de la barre de navigation, avec un
/// minimum confortable quand l'appareil n'en a pas.
class SafeBottomArea extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final bool showShadow;
  final double minimum;

  const SafeBottomArea({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 0),
    this.color,
    this.showShadow = false,
    this.minimum = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        boxShadow: showShadow
            ? [
                BoxShadow(
                    color: const Color(0xff1E3A66).withValues(alpha: 0.07),
                    blurRadius: 20,
                    offset: const Offset(0, -4))
              ]
            : null,
      ),
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.only(bottom: minimum),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Contenu d'une feuille modale : coins arrondis, poignée, hauteur limitée
/// sous la barre d'état, marge basse sûre et décalage au-dessus du clavier.
class SheetSafeArea extends StatelessWidget {
  final Widget child;
  final bool showHandle;
  final EdgeInsets padding;
  final Color color;

  const SheetSafeArea({
    super.key,
    required this.child,
    this.showHandle = true,
    this.padding = const EdgeInsets.fromLTRB(20, 8, 20, 0),
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final window = context.windowPadding;
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final bottom = keyboard > 0 ? keyboard + 12 : math.max(window.bottom, 16.0);
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: screenHeight - window.top - 12),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: EdgeInsets.only(bottom: bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showHandle)
              Container(
                margin: const EdgeInsets.only(top: 10, bottom: 6),
                width: 40,
                height: 4.5,
                decoration: BoxDecoration(
                    color: const Color(0xffD8E0EB),
                    borderRadius: BorderRadius.circular(4)),
              ),
            Flexible(child: Padding(padding: padding, child: child)),
          ],
        ),
      ),
    );
  }
}
