import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeleteAccountSheet extends StatelessWidget {
  final VoidCallback onDeleteContinueTap;
  final String title;
  final String description;

  const DeleteAccountSheet(
      {Key? key,
      required this.onDeleteContinueTap,
      required this.title,
      required this.description})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool destructive = title == S.current.deleteMyAccount;
    final Color accent = destructive ? ColorRes.danger : ColorRes.primary;
    return SheetSafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSheetHeader(title: title, onClose: () => Get.back()),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                      destructive
                          ? Icons.warning_amber_rounded
                          : Icons.logout_rounded,
                      color: accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      description,
                      style: const TextStyle(
                          fontFamily: FontRes.medium,
                          fontSize: 14,
                          height: 1.5,
                          color: ColorRes.textPrimary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            AppPrimaryButton(
              onTap: onDeleteContinueTap,
              title: S.current.continueText,
              gradient: destructive
                  ? const LinearGradient(
                      colors: [ColorRes.bittersweet, ColorRes.danger])
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
