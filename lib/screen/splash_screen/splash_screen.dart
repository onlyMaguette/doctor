import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/splash_screen/splash_screen_controller.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashScreenController());

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: Scaffold(
        body: GetBuilder(
            init: controller,
            initState: (state) {
              controller.prefData();
            },
            builder: (_) {
              return Container(
                width: double.infinity,
                decoration:
                    const BoxDecoration(gradient: StyleRes.headerGradient),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        const Spacer(flex: 3),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.7, end: 1),
                          duration: const Duration(milliseconds: 900),
                          curve: Curves.easeOutBack,
                          builder: (context, v, child) =>
                              Transform.scale(scale: v, child: child),
                          child: Container(
                            height: 112,
                            width: 112,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(32),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.15),
                                    blurRadius: 40,
                                    offset: const Offset(0, 16)),
                              ],
                            ),
                            child: Center(
                              child: ShaderMask(
                                shaderCallback: (r) =>
                                    StyleRes.linearGradient.createShader(r),
                                child: const Icon(
                                    Icons.medical_services_rounded,
                                    size: 58,
                                    color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        FadeSlideIn(
                          delayMs: 200,
                          child: Text(
                            appName.toUpperCase(),
                            style: const TextStyle(
                                fontFamily: FontRes.black,
                                fontSize: 30,
                                color: Colors.white,
                                letterSpacing: 2),
                          ),
                        ),
                        const SizedBox(height: 12),
                        FadeSlideIn(
                          delayMs: 350,
                          child: Text(
                            S.current.craftYourProfileEtc,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: FontRes.medium,
                                fontSize: 15,
                                height: 1.5,
                                color: Colors.white.withValues(alpha: 0.85)),
                          ),
                        ),
                        const Spacer(flex: 3),
                        const SizedBox(
                          height: 30,
                          width: 30,
                          child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.6,
                              strokeCap: StrokeCap.round),
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                ),
              );
            }),
      ),
    );
  }
}
