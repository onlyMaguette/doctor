import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomUi {
  static void snackBar({
    String? message,
    bool positive = false,
    IconData? iconData,
  }) {
    if (Get.isSnackbarOpen) return;
    Get.rawSnackbar(
      icon: Container(
        margin: const EdgeInsets.only(left: 6),
        height: 32,
        width: 32,
        decoration: BoxDecoration(
          color: (positive ? ColorRes.mediumGreen : ColorRes.primaryLight)
              .withValues(alpha: 0.22),
          shape: BoxShape.circle,
        ),
        child: Icon(
          iconData ??
              (positive ? Icons.check_rounded : Icons.info_outline_rounded),
          color: positive ? ColorRes.mediumGreen : ColorRes.primaryLight,
          size: 18,
        ),
      ),
      shouldIconPulse: false,
      messageText: Text(
        (message?.capitalize ?? '').capitalizeFirst ?? '',
        style: const TextStyle(
            color: ColorRes.white,
            fontFamily: FontRes.medium,
            fontSize: 14,
            height: 1.35),
      ),
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 16,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      backgroundColor: ColorRes.ink,
      boxShadows: [
        BoxShadow(
            color: ColorRes.ink.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 8))
      ],
      forwardAnimationCurve: Curves.easeOutCubic,
      reverseAnimationCurve: Curves.easeInCubic,
      animationDuration: const Duration(milliseconds: 350),
    );
  }

  static void snackBarMaterial(String? titleName) {
    ScaffoldMessenger.of(Get.context!)
        .showSnackBar(
          SnackBar(
            content: Text(
              (titleName ?? '').capitalizeFirst ?? '',
              style: const TextStyle(
                  color: ColorRes.white,
                  fontFamily: FontRes.medium,
                  fontSize: 14),
              maxLines: 2,
            ),
            backgroundColor: ColorRes.ink,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            duration: const Duration(milliseconds: 2500),
          ),
        )
        .closed
        .then((value) => ScaffoldMessenger.of(Get.context!).clearSnackBars());
  }

  static void infoSnackBar(
    String msg,
  ) {
    snackBar(message: msg, iconData: Icons.info_rounded, positive: false);
  }

  static Future loader() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return const _LoaderCard();
      },
    );
  }

  static Future getLoader() {
    return Get.dialog(
      const _LoaderCard(),
    );
  }

  static Widget loaderWidget() {
    return const Center(
      child: SizedBox(
        height: 34,
        width: 34,
        child: CircularProgressIndicator(
            color: ColorRes.primary,
            strokeWidth: 3,
            strokeCap: StrokeCap.round),
      ),
    );
  }

  /// Avatar neutre (aucune silhouette générique) : monogramme si le nom est
  /// connu, sinon pictogramme sur fond teinté.
  static Widget userPlaceHolder(
      {num? male, double height = 100, String? name}) {
    if (name != null && name.trim().isNotEmpty) {
      return AppAvatar(name: name, size: height, radius: height * 0.3);
    }
    return Container(
      height: height,
      width: height,
      decoration: BoxDecoration(gradient: Brand.tint(ColorRes.primary)),
      child: Icon(Icons.person_rounded,
          size: height * 0.5, color: ColorRes.white.withValues(alpha: 0.9)),
    );
  }

  static Widget doctorPlaceHolder(
      {int? male = 1, double height = 100, String? name}) {
    if (name != null && name.trim().isNotEmpty) {
      return AppAvatar(name: name, size: height, radius: 0);
    }
    return Container(
      height: height,
      width: height,
      decoration: BoxDecoration(gradient: Brand.tint(ColorRes.primary)),
      child: Icon(Icons.medical_services_rounded,
          size: height * 0.42, color: ColorRes.white.withValues(alpha: 0.9)),
    );
  }

  static Widget noData(
      {String? message,
      IconData icon = Icons.inbox_rounded,
      double size = 150}) {
    return AppEmptyState(
        message: message ?? S.current.noData,
        icon: icon,
        illustrationSize: size);
  }

  static Widget noDataImage(
      {double? size,
      String? message,
      IconData icon = Icons.event_note_rounded}) {
    return AppEmptyState(
        message: message ?? S.current.noData,
        icon: icon,
        illustrationSize: size ?? 150);
  }
}

class _LoaderCard extends StatelessWidget {
  const _LoaderCard();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 84,
        width: 84,
        decoration: BoxDecoration(
          color: ColorRes.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
                color: ColorRes.ink.withValues(alpha: 0.12),
                blurRadius: 30,
                offset: const Offset(0, 10))
          ],
        ),
        padding: const EdgeInsets.all(26),
        child: const CircularProgressIndicator(
            color: ColorRes.primary,
            strokeWidth: 3,
            strokeCap: StrokeCap.round),
      ),
    );
  }
}
