import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// En-tête standard des écrans secondaires.
/// Gère la zone de sécurité haute (barre d'état, encoche, caméra).
class TopBarArea extends StatelessWidget {
  final String title;
  final bool isMoreBtnVisible;
  final Function()? onVideoCallTap;

  const TopBarArea({
    Key? key,
    required this.title,
    this.isMoreBtnVisible = false,
    this.onVideoCallTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: BrandBackdrop(
        pulse: false,
        patternOpacity: 0.8,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(26)),
        child: SafeArea(
          bottom: false,
          child: SizedBox(
            height: 66,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  _HeaderButton(
                    icon: rtl
                        ? Icons.arrow_forward_ios_rounded
                        : Icons.arrow_back_ios_new_rounded,
                    onTap: () => Get.back(),
                    tooltip:
                        MaterialLocalizations.of(context).backButtonTooltip,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: ColorRes.white,
                            fontFamily: FontRes.bold,
                            fontSize: 17.5,
                            letterSpacing: -0.1),
                      ),
                    ),
                  ),
                  isMoreBtnVisible
                      ? _HeaderButton(
                          icon: Icons.videocam_rounded,
                          onTap: onVideoCallTap,
                          highlighted: true)
                      : const SizedBox(width: 44),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final String? tooltip;
  final bool highlighted;

  const _HeaderButton(
      {required this.icon,
      required this.onTap,
      this.tooltip,
      this.highlighted = false});

  @override
  Widget build(BuildContext context) {
    final child = Material(
      color:
          highlighted ? ColorRes.white : ColorRes.white.withValues(alpha: 0.12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: ColorRes.white.withValues(alpha: 0.16)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon,
              size: highlighted ? 22 : 18,
              color: highlighted ? ColorRes.primary : ColorRes.white),
        ),
      ),
    );
    return tooltip == null ? child : Tooltip(message: tooltip!, child: child);
  }
}
