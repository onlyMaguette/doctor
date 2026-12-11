import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomSheetOneTextField extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final TextEditingController controller;

  const BottomSheetOneTextField(
      {Key? key,
      required this.onTap,
      required this.title,
      required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSheetHeader(title: title, onClose: () => Get.back()),
            TextField(
              controller: controller,
              autofocus: false,
              decoration: InputDecoration(hintText: S.current.enterHere),
              style: const TextStyle(
                  fontFamily: FontRes.medium,
                  fontSize: 15,
                  color: ColorRes.textPrimary),
            ),
            const SizedBox(height: 24),
            AppPrimaryButton(onTap: onTap, title: S.current.continueText),
          ],
        ),
      ),
    );
  }
}
