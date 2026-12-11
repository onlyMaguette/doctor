import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'dart:io';

import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ImageSendSheet extends StatelessWidget {
  final String image;
  final Function(String image) onSendMediaTap;
  final TextEditingController sendMediaController;

  const ImageSendSheet(
      {Key? key,
      required this.image,
      required this.onSendMediaTap,
      required this.sendMediaController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSheetHeader(
                title: S.current.sendMedia, onClose: () => Get.back()),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.file(
                    File(image),
                    height: Get.width / 2,
                    width: Get.width / 2.6,
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.medium,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: ColorRes.whiteSmoke,
                      height: Get.width / 2,
                      width: Get.width / 2.6,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: Get.width / 2,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                        color: ColorRes.aquaHaze,
                        borderRadius: BorderRadius.circular(18)),
                    child: TextField(
                      controller: sendMediaController,
                      expands: true,
                      maxLines: null,
                      minLines: null,
                      textAlignVertical: TextAlignVertical.top,
                      style: const TextStyle(
                          color: ColorRes.textPrimary,
                          fontFamily: FontRes.medium,
                          fontSize: 14.5),
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.done,
                      decoration: const InputDecoration(
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.all(14),
                      ),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 20),
            AppPrimaryButton(
              title: S.current.send,
              icon: Icons.send_rounded,
              onTap: () => onSendMediaTap(''),
            ),
          ],
        ),
      ),
    );
  }
}
