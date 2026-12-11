import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/common/starting_doctor_top.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/login_screen/login_screen.dart';
import 'package:doctor_flutter/screen/registration_screen/registration_screen.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        children: [
          const StartingDoctorTop(heightFactor: 0.54),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
              child: FadeSlideIn(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S
                          .of(context)
                          .appointmentOnlineDiagnosticBookingManagementMultivendorApp,
                      style: const TextStyle(
                          color: ColorRes.ink,
                          fontSize: 21,
                          height: 1.3,
                          fontFamily: FontRes.extraBold,
                          letterSpacing: -0.3),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      S
                          .of(context)
                          .craftYourProfileGetAppointmentsAcceptThemProvideConsultationMake,
                      style: const TextStyle(
                          color: ColorRes.textSecondary,
                          fontSize: 14.5,
                          height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SafeBottomArea(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppPrimaryButton(
                  title: S.of(context).register,
                  icon: Icons.person_add_alt_1_rounded,
                  onTap: () {
                    Get.to(() => const RegistrationScreen());
                  },
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 56,
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Get.to(() => const LoginScreen());
                    },
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text.rich(
                        TextSpan(
                          text: '${S.of(context).alreadyHaveAnAccount.trim()} ',
                          style: const TextStyle(
                              color: ColorRes.textSecondary,
                              fontFamily: FontRes.medium,
                              fontSize: 14),
                          children: [
                            TextSpan(
                              text: S.of(context).logIn,
                              style: const TextStyle(
                                  color: ColorRes.primary,
                                  fontFamily: FontRes.bold,
                                  fontSize: 14.5),
                            ),
                          ],
                        ),
                        maxLines: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
