import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/languages_screen/languages_screen_controller.dart';
import 'package:doctor_flutter/screen/my_app/my_app_controller.dart';
import 'package:doctor_flutter/screen/splash_screen/splash_screen.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(MyAppController());
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: Locale(LanguagesScreenController.selectedLanguage),
      supportedLocales: S.delegate.supportedLocales,
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      builder: (context, child) {
        // Bornes de mise à l'échelle du texte : l'accessibilité est respectée
        // sans que les écrans ne deviennent illisibles ou ne débordent.
        final mq = MediaQuery.of(context);
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: AppTheme.darkIcons,
          child: MediaQuery(
            data: mq.copyWith(
                textScaler: mq.textScaler
                    .clamp(minScaleFactor: 0.9, maxScaleFactor: 1.25)),
            child: child!,
          ),
        );
      },
      home: const SplashScreen(),
    );
  }
}
