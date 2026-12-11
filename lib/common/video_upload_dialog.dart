import 'package:doctor_flutter/common/app_widgets.dart';
import 'dart:ui';

import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VideoUploadDialog extends StatelessWidget {
  final VoidCallback selectAnother;

  const VideoUploadDialog({Key? key, required this.selectAnother})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaY: 2, sigmaX: 2),
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 36),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 26, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIconBadge(
                  icon: Icons.video_file_rounded,
                  color: ColorRes.warning,
                  size: 60),
              const SizedBox(height: 16),
              Text(
                '${S.current.tooLarge} ${S.current.video}?',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 18,
                    color: ColorRes.ink),
              ),
              const SizedBox(height: 8),
              Text(
                S.current.thisVideoIsGreaterThan15MbEtc,
                style: const TextStyle(
                    fontSize: 14, height: 1.45, color: ColorRes.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              AppPrimaryButton(
                  title: S.current.selectAnother, onTap: selectAnother),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  S.current.cancel,
                  style: const TextStyle(
                      color: ColorRes.textSecondary,
                      fontFamily: FontRes.semiBold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
