import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/starting_doctor_top.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/login_screen/login_screen_controller.dart';
import 'package:doctor_flutter/screen/registration_screen/registration_screen.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LoginScreenController();
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              children: [
                const StartingDoctorTop(heightFactor: 0.40),
                GetBuilder(
                    init: controller,
                    builder: (controller) {
                      return Container(
                        margin: const EdgeInsets.fromLTRB(24, 26, 24, 0),
                        child: FadeSlideIn(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                S.of(context).logIn,
                                style: const TextStyle(
                                    fontFamily: FontRes.extraBold,
                                    fontSize: 26,
                                    color: ColorRes.ink,
                                    letterSpacing: -0.4),
                              ),
                              const SizedBox(height: 18),
                              TextWithTextField(
                                title: S.of(context).email,
                                controller: controller.emailController,
                                keyboardType: TextInputType.emailAddress,
                              ),
                              TextWithTextField(
                                title: S.of(context).password,
                                controller: controller.passwordController,
                                isError: controller.passwordError,
                                keyboardType: TextInputType.visiblePassword,
                                onChangedPasswordVisibility:
                                    controller.onChangedReTypePassword,
                                isSuffixVisible: true,
                                obSecure: controller.isPasswordVisible,
                                passwordVisible: controller.isPasswordVisible,
                              ),
                              Align(
                                alignment: AlignmentDirectional.centerEnd,
                                child: TextButton(
                                  onPressed: controller.onForgotPasswordClick,
                                  child: Text(
                                    S.of(context).forgetPassword,
                                    style: const TextStyle(
                                        fontFamily: FontRes.semiBold,
                                        fontSize: 14,
                                        color: ColorRes.primary),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              AppPrimaryButton(
                                title: S.of(context).login,
                                onTap: controller.onLoginClick,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: PolicyText(),
                ),
                // Marge basse : zone de sécurité (Home Indicator) + respiration.
                SizedBox(height: MediaQuery.paddingOf(context).bottom + 24),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: Align(
                alignment: AlignmentDirectional.topEnd,
                child: AppCircleButton(
                  icon: Icons.close_rounded,
                  background: Colors.white.withValues(alpha: 0.2),
                  iconColor: ColorRes.white,
                  onTap: () {
                    Get.back();
                  },
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
