import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/personal_information_screen/otp_sheet/otp_sheet_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpSheet extends StatelessWidget {
  const OtpSheet({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpSheetController());
    return PopScope(
      canPop: false,
      child: SheetSafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              const AppIconBadge(icon: Icons.sms_rounded, size: 60),
              const SizedBox(height: 16),
              Text(
                S.current.weHaveSentOtpEtc,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 15, height: 1.45, color: ColorRes.textSecondary),
              ),
              const SizedBox(
                height: 8,
              ),
              GetBuilder(
                  init: controller,
                  builder: (context) {
                    return const Text(
                      '',
                      // '${controller.phoneNumber?.dialCode} ${controller.phoneNumber?.phoneNumber?.replaceAll('${controller.phoneNumber?.dialCode}', '')}',
                      style: TextStyle(
                          fontFamily: FontRes.bold,
                          fontSize: 22,
                          color: ColorRes.charcoalGrey),
                    );
                  }),
              const SizedBox(
                height: 16,
              ),
              Container(
                height: 60,
                decoration: BoxDecoration(
                    color: ColorRes.aquaHaze,
                    borderRadius: BorderRadius.circular(16)),
                alignment: Alignment.center,
                child: TextField(
                  controller: controller.otpController,
                  textAlign: TextAlign.center,
                  maxLength: 6,
                  decoration: InputDecoration(
                    isDense: true,
                    counterText: '',
                    contentPadding: EdgeInsets.zero,
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: S.current.enterYourOtp,
                    hintStyle: const TextStyle(
                        fontFamily: FontRes.semiBold,
                        color: ColorRes.silverChalice),
                  ),
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    color: ColorRes.ink,
                    fontFamily: FontRes.extraBold,
                    fontSize: 22,
                    letterSpacing: 8,
                  ),
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              AppPrimaryButton(
                  onTap: controller.verifyOtp, title: S.current.submit),
              const SizedBox(
                height: 14,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Container(
                  child: Row(
                    children: [
                      GetBuilder(
                        id: kTimerUpdate,
                        init: controller,
                        builder: (context) {
                          String strDigits(int n) =>
                              n.toString().padLeft(2, '0');
                          return Text(
                            "00:${strDigits(controller.timerCount)}",
                            style: const TextStyle(
                                color: ColorRes.textSecondary,
                                fontFamily: FontRes.semiBold,
                                fontSize: 14),
                          );
                        },
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          if (controller.timerCount == 0) {
                            controller.resendOtp();
                          }
                        },
                        child: GetBuilder(
                          id: kTimerUpdate,
                          init: controller,
                          builder: (context) {
                            return Text(
                              S.current.reSend,
                              style: TextStyle(
                                color: controller.timerCount == 0
                                    ? ColorRes.primary
                                    : ColorRes.textMuted,
                                fontFamily: FontRes.bold,
                                fontSize: 14,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
