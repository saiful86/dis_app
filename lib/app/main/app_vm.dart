import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/constants/app_theme.dart';

class AppVM extends BaseVM {
  AppTheme _theme = AppTheme.primary;
  final ThemeData _themeData = ThemeData.light();

  AppTheme get appTheme => _theme;

  /// True while the high-contrast variant is active.
  bool get isHighContrast => _theme == AppTheme.highContrast;

  /// Switches between the normal and high-contrast palettes.
  ///
  /// Exposed so a user with low vision can turn it on themselves rather than
  /// depending on someone configuring the device for them.
  void setHighContrast(bool value) {
    final next = value ? AppTheme.highContrast : AppTheme.primary;
    if (next == _theme) return;
    _theme = next;
    notifyListeners();
  }

  ThemeData get theme {
    final highContrast = _theme == AppTheme.highContrast;

    // Errors were drawn in grey, which reads as disabled rather than wrong.
    // Colour is not the only cue — failures are announced too — but it should
    // at least not contradict the message.
    final errorColor = highContrast ? const Color(0xFFB00020) : AppColors.red;
    final borderColor = highContrast ? AppColors.black : AppColors.gray;
    final borderWidth = highContrast ? 2.0 : 1.0;
    final focusedBorderWidth = highContrast ? 3.0 : 1.55;

    return _themeData.copyWith(
      colorScheme: ColorScheme.highContrastLight(),
      primaryColor: AppColors.primaryColor,
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Colors.red,
      ),
      inputDecorationTheme: InputDecorationTheme(
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: borderColor, width: borderWidth)),
        focusedBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: borderColor, width: focusedBorderWidth)),
        errorBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: errorColor, width: focusedBorderWidth)),
        focusedErrorBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: errorColor, width: focusedBorderWidth)),
        errorStyle: AppFonts.style(
          color: errorColor,
          fontSize: AppFonts.captionSize,
          fontWeight: FontWeight.w500,
        ),
        labelStyle: AppFonts.style(
          color: highContrast ? AppColors.black : AppColors.gray,
        ),
      ),
      textTheme: _themeData.textTheme.apply(
        fontFamily: AppFonts.primary,
        fontFamilyFallback: AppFonts.fallback,
        bodyColor: highContrast ? AppColors.black : null,
        displayColor: highContrast ? AppColors.black : null,
      ),
      primaryTextTheme: _themeData.primaryTextTheme.apply(
        fontFamily: AppFonts.primary,
        fontFamilyFallback: AppFonts.fallback,
      ),
      iconTheme: IconThemeData(
        color: highContrast ? AppColors.black : AppColors.primaryColor,
      ),
    );
  }
}
