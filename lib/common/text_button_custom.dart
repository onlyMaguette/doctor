import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Bouton plein largeur.
/// Quand la couleur de fond est la couleur principale, le bouton reprend le
/// dégradé du logo. Il n'ajoute aucune marge de zone de sécurité : quand il
/// est fixé en bas d'écran, il doit être placé dans un SafeBottomArea.
class TextButtonCustom extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final Color titleColor;
  final Color backgroundColor;
  final double bottomMargin;
  final IconData? icon;

  const TextButtonCustom(
      {Key? key,
      required this.onPressed,
      required this.title,
      required this.titleColor,
      required this.backgroundColor,
      this.bottomMargin = 0,
      this.icon})
      : super(key: key);

  bool get _isPrimary =>
      backgroundColor == ColorRes.darkSkyBlue ||
      backgroundColor == ColorRes.havelockBlue ||
      backgroundColor == ColorRes.tuftsBlue ||
      backgroundColor == ColorRes.crystalBlue;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(StyleRes.radiusM + 2);
    return Container(
      margin: EdgeInsets.only(bottom: bottomMargin),
      height: 56,
      width: double.infinity,
      decoration: BoxDecoration(
        color: _isPrimary ? null : backgroundColor,
        gradient: _isPrimary ? StyleRes.linearGradient : null,
        borderRadius: radius,
        boxShadow: _isPrimary ? StyleRes.primaryShadow : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: () {
            HapticFeedback.selectionClick();
            onPressed();
          },
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20, color: titleColor),
                    const SizedBox(width: 8)
                  ],
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: titleColor,
                          fontFamily: FontRes.semiBold,
                          fontSize: 16,
                          letterSpacing: 0.2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
