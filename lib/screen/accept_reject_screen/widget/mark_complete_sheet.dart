import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/doctor_profile_text_filed.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/accept_reject_screen/accept_reject_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MarkCompleteSheet extends StatelessWidget {
  final VoidCallback onTap;
  final AcceptRejectScreenController controller;

  const MarkCompleteSheet(
      {Key? key, required this.onTap, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AppSheetHeader(
                title: S.current.summary, onClose: () => Get.back()),
          ),
          Flexible(
              child: SingleChildScrollView(
            child: Column(
              children: [
                GetBuilder(
                    init: controller,
                    builder: (context) {
                      return DoctorProfileTextField(
                        isExample: false,
                        isExpand: true,
                        title: S.current.diagnosedWith,
                        exampleTitle: "",
                        hintTitle: S.current.writeHere,
                        controller: controller.diagnosedController,
                        textFieldHeight: 150,
                        errorColor: controller.isDiagnosed
                            ? ColorRes.bittersweet.withValues(alpha: 0.2)
                            : ColorRes.whiteSmoke,
                        hintTextColor: controller.isDiagnosed
                            ? ColorRes.bittersweet
                            : ColorRes.silverChalice,
                      );
                    }),
                GetBuilder(
                    init: controller,
                    builder: (context) {
                      return DoctorProfileTextField(
                        isExample: false,
                        title: S.current.completionOtp,
                        exampleTitle: "",
                        hintTitle: S.current.enterHere,
                        controller: controller.completionOtpController,
                        textInputType: TextInputType.number,
                        maxLength: 4,
                        textAlign: TextAlign.left,
                        errorColor: controller.isCompletionOtp
                            ? ColorRes.bittersweet.withValues(alpha: 0.2)
                            : ColorRes.whiteSmoke,
                        hintTextColor: controller.isCompletionOtp
                            ? ColorRes.bittersweet
                            : ColorRes.silverChalice,
                      );
                    }),
                const SizedBox(
                  height: 12,
                ),
              ],
            ),
          )),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: AppPrimaryButton(onTap: onTap, title: S.current.submit),
          )
        ],
      ),
    );
  }
}
