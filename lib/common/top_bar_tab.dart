import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// En-tête des onglets principaux : fond de marque, grand titre.
/// Gère la zone de sécurité haute.
class TopBarTab extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const TopBarTab({Key? key, required this.title, this.trailing})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: BrandBackdrop(
        pulse: false,
        patternOpacity: 0.8,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        child: SizedBox(
          width: double.infinity,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: ColorRes.white,
                        fontFamily: FontRes.extraBold,
                        fontSize: 28,
                        letterSpacing: -0.6,
                      ),
                    ),
                  ),
                  trailing ?? const AppLogoMark(size: 36, onGradient: true),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
