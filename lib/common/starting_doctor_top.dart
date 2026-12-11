import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// En-tête illustré des écrans d'accueil (splash, connexion, inscription).
/// Le dégradé passe sous la barre d'état ; le logo est décalé de la zone de
/// sécurité haute pour ne jamais être masqué par une encoche ou une caméra.
class StartingDoctorTop extends StatelessWidget {
  final double heightFactor;

  const StartingDoctorTop({Key? key, this.heightFactor = 0.56})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final top = MediaQuery.paddingOf(context).top;
    final height = size.height * heightFactor;
    final double artHeight = (height - top - 88).clamp(120.0, 300.0);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: BrandBackdrop(
          borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(36)),
          child: Stack(
            children: [
              Positioned(
                top: top + 14,
                left: 20,
                right: 20,
                child: Row(
                  children: [
                    const AppLogoMark(size: 38, onGradient: true),
                    const SizedBox(width: 10),
                    Text(
                      appName,
                      style: const TextStyle(
                          fontFamily: FontRes.extraBold,
                          fontSize: 17,
                          color: Colors.white,
                          letterSpacing: 1.2),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 18,
                child: Center(
                    child: FadeSlideIn(child: BrandHeroArt(size: artHeight))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
