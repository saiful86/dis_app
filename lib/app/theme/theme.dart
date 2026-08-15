import 'package:flutter/material.dart';

class AppSizes {
  static const int splashScreenTitleFontSize = 48;
  static const int titleFontSize = 34;
  static const double sidePadding = 15;
  static const double widgetSidePadding = 20;
  static const double buttonRadius = 25;
  static const double imageRadius = 8;
  static const double linePadding = 4;
  static const double widgetBorderRadius = 34;
  static const double textFieldRadius = 4.0;
  static const EdgeInsets bottomSheetPadding =
  EdgeInsets.symmetric(horizontal: 16, vertical: 10);
  static const app_bar_size = 56.0;
  static const app_bar_expanded_size = 180.0;
  static const tile_width = 148.0;
  static const tile_height = 276.0;

  static const double AppTextFieldHeight = 50.0;
  static const double DropdownButtonHeight = 50.0;
  static const double DropdownButtonVerPadding = 13.0;
  static const double DropdownButtonHorPadding = 10.0;

  /// Raised from 14 to 16. This constant also styles ~180 dropdown and label
  /// call sites across the form views, so it lifts the whole form layer to a
  /// comfortable reading size in one place. See [AppFonts.bodySize].
  static const double form_text_field_font_size = 16;

  /// Minimum touch target, per WCAG 2.2 AA (2.5.8) and the Material guidelines.
  /// Anything a user taps should be at least this big on both axes.
  static const double minTapTarget = 48.0;

  /// Smallest icon that stays recognisable for low-vision users. Icons drawn
  /// below this should still sit inside a [minTapTarget] hit area.
  static const double minIconSize = 24.0;

}

/// Typography rules for an audience that includes low-vision and
/// intellectually disabled users.
///
/// Two things drive every value here. Bengali needs a family that actually has
/// Bengali glyphs, and text needs enough weight and size to stay readable for
/// someone who cannot resolve fine detail.
class AppFonts {
  AppFonts._();

  /// Latin-script family used across the app.
  static const String primary = 'WorkSans';

  /// Families consulted when [primary] has no glyph for a character.
  ///
  /// WorkSans and Roboto cover no Bengali at all, so without this every Bengali
  /// string in the app renders in an arbitrary device font - or as tofu boxes
  /// on a device with no Bengali font installed.
  static const List<String> fallback = <String>[
    'SolaimanLipi',
    'NotoSansBengali',
    'HindSiliguri',
  ];

  /// Lightest weight we allow.
  ///
  /// The forms were built on [FontWeight.w300]. Light strokes cut the effective
  /// contrast of text well below what the colour values suggest, and no w300
  /// file is even bundled - so the weight was never honoured for Latin text and
  /// only ever thinned the Bengali fallback.
  static const FontWeight minWeight = FontWeight.w400;

  /// Smallest body size. The forms used 14, which is below comfortable reading
  /// size for this audience; 16 is the usual floor for primary content.
  static const double bodySize = 16.0;

  /// Secondary text - hints, helper copy. Never smaller than this.
  static const double captionSize = 14.0;

  /// Builds a text style that cannot fall below the accessible floors.
  ///
  /// Clamps [fontSize] and [fontWeight] rather than trusting call sites, and
  /// always attaches the Bengali [fallback].
  static TextStyle style({
    double fontSize = bodySize,
    FontWeight fontWeight = minWeight,
    Color color = AppColors.black,
    String family = primary,
    double? height,
    FontStyle fontStyle = FontStyle.normal,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: family,
      fontFamilyFallback: fallback,
      color: color,
      fontSize: fontSize < captionSize ? captionSize : fontSize,
      fontWeight: fontWeight.value < minWeight.value ? minWeight : fontWeight,
      fontStyle: fontStyle,
      height: height,
      decoration: decoration,
    );
  }
}

class AppColors {
  static const red = Color(0xFFDB3022);
  //static const black = Color(0xFF222222);

  // The grays below carry body text and input hints, so they must clear the
  // WCAG 2.2 AA 4.5:1 minimum against [white]. The original template values
  // (lightGray 0xFF9B9B9B = 2.8:1, darkGray 0xFF979797 = 2.6:1,
  // gray 177,177,177 = 2.1:1) all failed, which mattered most for `gray`
  // because it colours every form hint — the text standing in for the label.
  static const lightGray = Color(0xFF757575); // 4.6:1 on white
  static const darkGray = Color(0xFF616161); // 6.1:1 on white
  static const textFieldBackground = Color(0xFFD2D2D2);
  //static const white = Color(0xFFFFFFFF);
  static const orange = Color(0xFFFFBA49);
  static const background = Color(0xFFE5E5E5);
  static const backgroundLight = Color(0xFFF9F9F9);
  //static const transparent = Color(0x00000000);
  static const success = Color(0xFF2AA952);
  static const green = Color(0xFF2AA952);
  static const gray = Color.fromRGBO(112, 112, 112, 1); // 4.9:1 on white
  //static const Color blue = Colors.blueAccent;
  static const Color warm_grey = Color.fromRGBO(147, 147, 147, 1);
  static const Color vividYellow = Color.fromRGBO(195, 230, 23, 1);
  static const Color greenDark = Color.fromRGBO(46, 139, 53, 1);
  static const Color primaryColor = Colors.blue;

  static const Color black = Colors.black;
  static const Color blue = Colors.blueAccent;
  static const Color appBarColor = Color(0xFF4444FF);
  static const Color transparent = Colors.transparent;
  static const Color white = Color.fromRGBO(252, 252, 250, 1);


}