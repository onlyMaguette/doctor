import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/doctor_registration_screen/select_category_screen/select_category_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuggestUsSheet extends StatelessWidget {
  final SelectCategoryScreenController controller;

  const SuggestUsSheet({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppSheetHeader(
              title: S.current.suggestCategory,
              subtitle: S.current.enterTheCategoryEtc,
              onClose: () => Get.back()),
          Flexible(
            child: SingleChildScrollView(
              child: GetBuilder<SelectCategoryScreenController>(
                init: controller,
                builder: (context) => Column(
                  children: [
                    _textField(
                        controller: controller.titleController,
                        focusNode: controller.titleFocusNode),
                    const SizedBox(
                      height: 20,
                    ),
                    _textField(
                        expand: true,
                        controller: controller.aboutController,
                        focusNode: controller.aboutFocusNode),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          AppPrimaryButton(
              onTap: controller.suggestDoctorCategoryApiCall,
              title: S.current.submit),
        ],
      ),
    );
  }

  Widget _textField(
      {bool expand = false,
      required TextEditingController controller,
      required FocusNode focusNode}) {
    return Container(
      height: expand ? 160 : 52,
      decoration: BoxDecoration(
        color: ColorRes.aquaHaze,
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        expands: expand ? true : false,
        minLines: expand ? null : 1,
        maxLines: expand ? null : 1,
        textCapitalization: TextCapitalization.sentences,
        textAlignVertical:
            expand ? TextAlignVertical.top : TextAlignVertical.center,
        decoration: InputDecoration(
          isDense: true,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 20, vertical: expand ? 15 : 0),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          filled: false,
          hintText:
              expand ? S.current.explainUsAboutIt : S.current.enterCategoryName,
          hintStyle: const TextStyle(
              fontFamily: FontRes.regular, color: ColorRes.textMuted),
        ),
        style: TextStyle(
          fontFamily: expand ? FontRes.medium : FontRes.semiBold,
          color: ColorRes.charcoalGrey,
          fontSize: 15,
        ),
        cursorHeight: 15,
        cursorColor: ColorRes.charcoalGrey,
      ),
    );
  }
}
