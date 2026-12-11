import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Thème global de l'application, construit à partir de l'identité du logo.
/// Tous les composants Material héritent de ces réglages (boutons, champs,
/// dialogues, feuilles, menus, indicateurs…), ce qui garantit une cohérence
/// visuelle sur tous les écrans.
class AppTheme {
  static const SystemUiOverlayStyle darkIcons = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarContrastEnforced: false,
  );

  static const SystemUiOverlayStyle lightIcons = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarContrastEnforced: false,
  );

  /// Affichage bord à bord (obligatoire à partir d'Android 15) : les zones
  /// système sont ensuite gérées par les SafeArea de l'application.
  static Future<void> applySystemUi() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(darkIcons);
  }

  static TextStyle _t(String family, double size,
          {Color color = ColorRes.textPrimary,
          double? height,
          double? spacing}) =>
      TextStyle(
          fontFamily: family,
          fontSize: size,
          color: color,
          height: height,
          letterSpacing: spacing);

  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: ColorRes.primary,
      onPrimary: Colors.white,
      primaryContainer: ColorRes.primarySoft,
      onPrimaryContainer: ColorRes.primaryDark,
      secondary: ColorRes.tuftsBlue,
      onSecondary: Colors.white,
      secondaryContainer: ColorRes.iceberg,
      onSecondaryContainer: ColorRes.primaryDark,
      tertiary: ColorRes.success,
      onTertiary: Colors.white,
      error: ColorRes.danger,
      onError: Colors.white,
      errorContainer: ColorRes.dangerSoft,
      onErrorContainer: ColorRes.ferrariRed,
      surface: ColorRes.surface,
      onSurface: ColorRes.textPrimary,
      onSurfaceVariant: ColorRes.textSecondary,
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: ColorRes.snowDrift,
      surfaceContainer: ColorRes.whiteSmoke,
      surfaceContainerHigh: ColorRes.softPeach,
      surfaceContainerHighest: ColorRes.dawnPink,
      outline: ColorRes.lightGrey,
      outlineVariant: ColorRes.border,
      shadow: Color(0xff1E3A66),
      surfaceTint: Colors.transparent,
      inverseSurface: ColorRes.ink,
      onInverseSurface: Colors.white,
    );

    final radius = BorderRadius.circular(14);
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
        borderRadius: radius, borderSide: BorderSide(color: c, width: w));

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: FontRes.regular,
      scaffoldBackgroundColor: ColorRes.white,
      canvasColor: ColorRes.white,
      splashFactory: InkSparkle.splashFactory,
      splashColor: ColorRes.primary.withValues(alpha: 0.06),
      highlightColor: Colors.transparent,
      hoverColor: ColorRes.primary.withValues(alpha: 0.04),
      dividerColor: ColorRes.border,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      pageTransitionsTheme: const PageTransitionsTheme(builders: {
        TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      }),
      textTheme: TextTheme(
        displaySmall: _t(FontRes.extraBold, 32,
            color: ColorRes.ink, height: 1.15, spacing: -0.5),
        headlineMedium: _t(FontRes.extraBold, 26,
            color: ColorRes.ink, height: 1.2, spacing: -0.3),
        headlineSmall: _t(FontRes.bold, 22, color: ColorRes.ink, height: 1.25),
        titleLarge: _t(FontRes.bold, 19, color: ColorRes.ink),
        titleMedium: _t(FontRes.semiBold, 16),
        titleSmall: _t(FontRes.semiBold, 14),
        bodyLarge: _t(FontRes.regular, 16, height: 1.45),
        bodyMedium: _t(FontRes.regular, 14, height: 1.45),
        bodySmall:
            _t(FontRes.regular, 12, color: ColorRes.textSecondary, height: 1.4),
        labelLarge: _t(FontRes.semiBold, 15, spacing: 0.1),
        labelMedium: _t(FontRes.medium, 13),
        labelSmall:
            _t(FontRes.medium, 11, color: ColorRes.textSecondary, spacing: 0.2),
      ),
      iconTheme: const IconThemeData(color: ColorRes.textPrimary, size: 24),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        foregroundColor: ColorRes.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        systemOverlayStyle: darkIcons,
        titleTextStyle: TextStyle(
            fontFamily: FontRes.bold, fontSize: 18, color: ColorRes.ink),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: ColorRes.border)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorRes.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(64, 54),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle:
              const TextStyle(fontFamily: FontRes.semiBold, fontSize: 16),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ColorRes.primary,
          minimumSize: const Size(64, 54),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle:
              const TextStyle(fontFamily: FontRes.semiBold, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ColorRes.primary,
          minimumSize: const Size(64, 54),
          side: const BorderSide(color: ColorRes.border, width: 1.2),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle:
              const TextStyle(fontFamily: FontRes.semiBold, fontSize: 16),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ColorRes.primary,
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle:
              const TextStyle(fontFamily: FontRes.semiBold, fontSize: 15),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: ColorRes.textPrimary),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ColorRes.primary,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: StadiumBorder(),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ColorRes.aquaHaze,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: const TextStyle(
            fontFamily: FontRes.regular,
            fontSize: 15,
            color: ColorRes.textMuted),
        labelStyle: const TextStyle(
            fontFamily: FontRes.medium,
            fontSize: 15,
            color: ColorRes.textSecondary),
        prefixIconColor: ColorRes.textMuted,
        suffixIconColor: ColorRes.textMuted,
        border: border(Colors.transparent),
        enabledBorder: border(Colors.transparent),
        focusedBorder: border(ColorRes.primary, 1.4),
        errorBorder: border(ColorRes.danger),
        focusedErrorBorder: border(ColorRes.danger, 1.4),
        disabledBorder: border(Colors.transparent),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: ColorRes.primary,
        selectionColor: ColorRes.primary.withValues(alpha: 0.25),
        selectionHandleColor: ColorRes.primary,
      ),
      cupertinoOverrideTheme:
          const CupertinoThemeData(primaryColor: ColorRes.primary),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: const TextStyle(
            fontFamily: FontRes.bold, fontSize: 19, color: ColorRes.ink),
        contentTextStyle: const TextStyle(
            fontFamily: FontRes.regular,
            fontSize: 15,
            color: ColorRes.textSecondary,
            height: 1.45),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        modalBackgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        modalElevation: 0,
        showDragHandle: false,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
        clipBehavior: Clip.antiAlias,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ColorRes.ink,
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        contentTextStyle: const TextStyle(
            fontFamily: FontRes.medium, fontSize: 14, color: Colors.white),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: const Color(0x331E3A66),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(
            fontFamily: FontRes.medium,
            fontSize: 14,
            color: ColorRes.textPrimary),
      ),
      menuTheme: const MenuThemeData(
        style: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(Colors.white),
          surfaceTintColor: WidgetStatePropertyAll(Colors.transparent),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: ColorRes.whiteSmoke,
        selectedColor: ColorRes.primarySoft,
        side: BorderSide.none,
        labelStyle: const TextStyle(
            fontFamily: FontRes.medium,
            fontSize: 13,
            color: ColorRes.textPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: ColorRes.primary,
        unselectedLabelColor: ColorRes.textMuted,
        indicatorColor: ColorRes.primary,
        dividerColor: Colors.transparent,
        labelStyle: TextStyle(fontFamily: FontRes.semiBold, fontSize: 14),
        unselectedLabelStyle:
            TextStyle(fontFamily: FontRes.medium, fontSize: 14),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: ColorRes.primary,
        linearTrackColor: ColorRes.iceberg,
        circularTrackColor: Colors.transparent,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) => Colors.white),
        trackColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected)
                ? ColorRes.primary
                : ColorRes.lightGrey),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected)
                ? ColorRes.primary
                : Colors.transparent),
        side: const BorderSide(color: ColorRes.silver, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected)
                ? ColorRes.primary
                : ColorRes.silver),
      ),
      dividerTheme: const DividerThemeData(
          color: ColorRes.border, thickness: 1, space: 1),
      listTileTheme: const ListTileThemeData(
        iconColor: ColorRes.primary,
        titleTextStyle: TextStyle(
            fontFamily: FontRes.semiBold,
            fontSize: 15,
            color: ColorRes.textPrimary),
        subtitleTextStyle: TextStyle(
            fontFamily: FontRes.regular,
            fontSize: 13,
            color: ColorRes.textSecondary),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: ColorRes.primary,
        headerForegroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        dialHandColor: ColorRes.primary,
        hourMinuteColor: ColorRes.whiteSmoke,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor:
            WidgetStatePropertyAll(ColorRes.textMuted.withValues(alpha: 0.4)),
        radius: const Radius.circular(8),
      ),
    );
  }
}
