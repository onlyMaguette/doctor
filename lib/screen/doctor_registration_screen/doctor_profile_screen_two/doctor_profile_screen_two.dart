import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/doctor_reg_button.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/doctor_registration_screen/doctor_profile_screen_two/doctor_profile_screen_two_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DoctorProfileScreenTwo extends StatelessWidget {
  const DoctorProfileScreenTwo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorProfileScreenTwoController());
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(
              title: Get.arguments == null
                  ? S.current.doctorRegistration
                  : S.current.aboutAndEducation),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                children: [
                  if (Get.arguments == null)
                    const Padding(
                      padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                      child: AppStepIndicator(step: 3),
                    ),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return _textField(
                            title: S.current.aboutYourSelf,
                            exampleTitle: S.current.explainAboutYourSelfBriefly,
                            textController: controller.aboutController,
                            focusNode: controller.aboutFocusNode,
                            onChange: controller.onAboutChange,
                            controller: controller);
                      }),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return _textField(
                            title: S.current.yourEducationalJourney,
                            exampleTitle: S.current.explainBrieflyForBetterIdea,
                            textController: controller.educationController,
                            focusNode: controller.educationFocusNode,
                            onChange: controller.onEducationChange,
                            controller: controller);
                      }),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          DoctorRegButton(
            onTap: controller.updateDoctorDetailsApiCall,
            title: S.current.continueText,
          )
        ],
      ),
    );
  }

  Widget _textField(
      {required String title,
      required String exampleTitle,
      required TextEditingController textController,
      required Function(String value) onChange,
      required DoctorProfileScreenTwoController controller,
      required FocusNode focusNode}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: FontRes.semiBold,
              color: ColorRes.textPrimary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            exampleTitle,
            style: const TextStyle(
              fontFamily: FontRes.regular,
              color: ColorRes.textMuted,
              fontSize: 12.5,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 190,
            child: TextField(
              controller: textController,
              focusNode: focusNode,
              expands: true,
              minLines: null,
              maxLines: null,
              maxLength: 400,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.all(14),
                hintText: S.current.enterHere,
                counterText: "",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: ColorRes.border),
                ),
              ),
              onChanged: onChange,
              style: const TextStyle(
                  fontFamily: FontRes.medium,
                  color: ColorRes.textPrimary,
                  height: 1.45,
                  fontSize: 15),
              cursorColor: ColorRes.primary,
            ),
          ),
          const SizedBox(height: 6),
          GetBuilder<DoctorProfileScreenTwoController>(
              init: controller,
              builder: (_) {
                return Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    "${textController.text.length}/$fourHundred",
                    style: TextStyle(
                        fontSize: 12.5,
                        fontFamily: FontRes.semiBold,
                        color: textController.text.length >= 400
                            ? ColorRes.danger
                            : ColorRes.textMuted),
                  ),
                );
              }),
        ],
      ),
    );
  }
}
