import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/registration_screen/registration_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RegistrationScreenController();
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(title: S.of(context).registration),
          Expanded(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                child: GetBuilder(
                  init: controller,
                  builder: (controller) {
                    return FadeSlideIn(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 24),
                          const AppLogoMark(size: 56),
                          const SizedBox(height: 18),
                          Text(
                            S
                                .of(context)
                                .pleaseFillYourDetailsAndCompleteRegistrationToStartFind,
                            style: const TextStyle(
                                color: ColorRes.textSecondary,
                                fontSize: 14.5,
                                height: 1.5),
                          ),
                          const SizedBox(height: 24),
                          TextWithTextField(
                            title: S.of(context).fullname,
                            controller: controller.fullNameController,
                            isError: controller.fullnameError,
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.sentences,
                          ),
                          TextWithTextField(
                            title: S.of(context).email,
                            controller: controller.emailController,
                            isError: controller.emailError,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          TextWithTextField(
                              title: S.of(context).password,
                              controller: controller.passwordController,
                              isError: controller.passwordError,
                              keyboardType: TextInputType.visiblePassword,
                              onChangedPasswordVisibility:
                                  controller.onChangePassword,
                              isSuffixVisible: true,
                              obSecure: controller.isPasswordVisible,
                              passwordVisible: controller.isPasswordVisible),
                          TextWithTextField(
                            title: S.of(context).retypePassword,
                            controller: controller.reTypePasswordController,
                            isError: controller.reTypePasswordError,
                            keyboardType: TextInputType.visiblePassword,
                            onChangedPasswordVisibility:
                                controller.onChangedReTypePassword,
                            isSuffixVisible: true,
                            obSecure: controller.isReTypePasswordVisible,
                            passwordVisible: controller.isReTypePasswordVisible,
                          ),
                          const SizedBox(height: 24),
                          AppPrimaryButton(
                            title: S.of(context).register,
                            onTap: controller.onRegisterClick,
                          ),
                          const SizedBox(height: 20),
                          const PolicyText(),
                          SizedBox(
                              height:
                                  MediaQuery.paddingOf(context).bottom + 24),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TextWithTextField extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final bool isError;
  final bool obSecure;
  final TextCapitalization textCapitalization;
  final TextInputType? keyboardType;
  final bool isSuffixVisible;
  final bool passwordVisible;
  final VoidCallback? onChangedPasswordVisibility;

  const TextWithTextField({
    super.key,
    required this.title,
    required this.controller,
    this.isError = false,
    this.obSecure = false,
    this.textCapitalization = TextCapitalization.none,
    this.keyboardType,
    this.isSuffixVisible = false,
    this.passwordVisible = false,
    this.onChangedPasswordVisibility,
  });

  IconData? get _prefix {
    if (keyboardType == TextInputType.emailAddress)
      return Icons.mail_outline_rounded;
    if (keyboardType == TextInputType.visiblePassword || isSuffixVisible)
      return Icons.lock_outline_rounded;
    if (keyboardType == TextInputType.name) return Icons.person_outline_rounded;
    if (keyboardType == TextInputType.phone ||
        keyboardType == TextInputType.number) return Icons.dialpad_rounded;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 2, bottom: 8),
            child: Text(
              title,
              style: TextStyle(
                  color: isError ? ColorRes.danger : ColorRes.textSecondary,
                  fontFamily: FontRes.semiBold,
                  fontSize: 13.5),
            ),
          ),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              prefixIcon: _prefix == null ? null : Icon(_prefix, size: 20),
              enabledBorder: isError
                  ? OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: ColorRes.danger, width: 1.2))
                  : null,
              fillColor:
                  isError ? ColorRes.dangerSoft.withValues(alpha: 0.5) : null,
              suffixIcon: !isSuffixVisible
                  ? null
                  : IconButton(
                      icon: Icon(
                          passwordVisible
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 20),
                      onPressed: onChangedPasswordVisibility,
                    ),
            ),
            style: const TextStyle(
                fontFamily: FontRes.medium,
                fontSize: 15,
                color: ColorRes.textPrimary),
            obscureText: obSecure,
            keyboardType: keyboardType,
            textCapitalization: textCapitalization,
            cursorColor: ColorRes.primary,
          ),
        ],
      ),
    );
  }
}

class PolicyText extends StatelessWidget {
  const PolicyText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: S.of(context).byProceedingForwardYouAgreeToThen,
          style: const TextStyle(
              fontFamily: FontRes.regular,
              fontSize: 12,
              height: 1.5,
              color: ColorRes.textMuted),
          children: [
            TextSpan(
                text: S.of(context).privacyPolicy,
                style: const TextStyle(
                    fontFamily: FontRes.semiBold,
                    fontSize: 12,
                    color: ColorRes.primary),
                recognizer: TapGestureRecognizer()
                  ..onTap = () async {
                    CommonFun.loadUrl(url: ConstRes.privacyPolicy);
                  }),
            TextSpan(
              text: ' ${S.of(context).and} ',
              style: const TextStyle(
                  fontFamily: FontRes.regular,
                  fontSize: 12,
                  color: ColorRes.battleshipGrey),
            ),
            TextSpan(
                text: S.of(context).termsConditions,
                style: const TextStyle(
                    fontFamily: FontRes.semiBold,
                    fontSize: 12,
                    color: ColorRes.primary),
                recognizer: TapGestureRecognizer()
                  ..onTap = () async {
                    CommonFun.loadUrl(url: ConstRes.termsOfUser);
                  }),
          ],
        ),
      ),
    );
  }
}
