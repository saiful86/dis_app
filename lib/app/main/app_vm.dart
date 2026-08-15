import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/constants/app_theme.dart';

class AppVM extends BaseVM {
  AppTheme _theme = AppTheme.primary;
  ThemeData _themeData = ThemeData.light();

  ThemeData get theme {
    switch (_theme) {
      case AppTheme.primary:
      default:
        return _themeData.copyWith(
          colorScheme: ColorScheme.highContrastLight(),
          //accentColor: AppColors.primaryColor,
          primaryColor: AppColors.primaryColor,
          /*cursorColor: AppColors.primaryColor,
          textSelectionHandleColor: AppColors.primaryColor,
          textSelectionColor: AppColors.gray,*/
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Colors.red, //<-- SEE HERE
          ),
          inputDecorationTheme: InputDecorationTheme(
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.gray, width: 1)),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.gray, width: 1.55)),
            errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.gray, width: 1.55)),
            focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.gray, width: 1.55)),
            errorStyle: TextStyle(
              color: AppColors.gray,
            ),
            labelStyle: TextStyle(
              color: AppColors.gray,
              fontFamily: 'Barlow',
            ),
          ),
          textTheme: _themeData.textTheme.apply(fontFamily: 'Barlow'),
          /*accentTextTheme:
              _themeData.accentTextTheme.apply(fontFamily: 'Barlow'),*/
          primaryTextTheme:
              _themeData.primaryTextTheme.apply(fontFamily: 'Barlow'),
          iconTheme: IconThemeData(
            color: AppColors.primaryColor,
          ),
        );
    }
  }
}
