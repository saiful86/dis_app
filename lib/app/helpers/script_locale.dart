import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';

/// Tags text with the language it is actually written in, so a screen reader
/// speaks each part in the right voice.
///
/// This app's forms are bilingual: a single screen — and often a single label —
/// mixes Bengali and English. A screen reader picks its voice from one ambient
/// locale, so whichever language loses that coin toss gets read by the wrong
/// synthesiser. Bengali read by an English voice is unintelligible; English read
/// by a Bengali voice is little better.
///
/// [attribute] splits a string into runs by script and marks each run with its
/// own locale, which assistive technologies honour per-run. That makes the
/// result correct no matter what [MaterialApp.locale] is set to — including if
/// the app later offers a language toggle.
class ScriptLocale {
  ScriptLocale._();

  static const Locale bengali = Locale('bn', 'BD');
  static const Locale english = Locale('en', 'US');

  /// The Bengali Unicode block, which also covers the Bengali digits ০-৯.
  static bool _isBengali(int codeUnit) =>
      codeUnit >= 0x0980 && codeUnit <= 0x09FF;

  /// Characters with no script of their own: spaces, ASCII digits, punctuation.
  ///
  /// These join whichever run surrounds them. Giving them their own run would
  /// chop 'অ.১. জাতীয়তা' into fragments and make the speech stutter.
  static bool _isNeutral(int codeUnit) => !_isBengali(codeUnit) &&
      !((codeUnit >= 0x41 && codeUnit <= 0x5A) ||
          (codeUnit >= 0x61 && codeUnit <= 0x7A));

  /// Builds an [AttributedString] tagging each script run with its locale.
  ///
  /// [fallback] applies to text with no script at all (digits, punctuation);
  /// it defaults to [bengali] because that is this app's primary language.
  static AttributedString attribute(String text, {Locale? fallback}) {
    if (text.isEmpty) return AttributedString(text);

    final attributes = <StringAttribute>[];
    final units = text.codeUnits;

    // Start of the run being accumulated, and the locale it belongs to.
    int runStart = 0;
    Locale? runLocale;

    void closeRun(int end) {
      final locale = runLocale;
      if (locale == null || end <= runStart) return;
      attributes.add(LocaleStringAttribute(
        range: TextRange(start: runStart, end: end),
        locale: locale,
      ));
    }

    for (var i = 0; i < units.length; i++) {
      if (_isNeutral(units[i])) continue; // absorbed by the surrounding run
      final locale = _isBengali(units[i]) ? bengali : english;
      if (runLocale == null) {
        runLocale = locale;
      } else if (locale != runLocale) {
        // Close the previous run at this character, so the neutral characters
        // between the two scripts stay attached to the run before them.
        closeRun(i);
        runStart = i;
        runLocale = locale;
      }
    }

    if (runLocale == null) {
      // Nothing but digits and punctuation - tag the whole thing once.
      runLocale = fallback ?? bengali;
    }
    closeRun(units.length);

    return AttributedString(text, attributes: attributes);
  }

  /// True when [text] contains any Bengali character.
  static bool hasBengali(String text) => text.codeUnits.any(_isBengali);
}

/// Words the app appends to accessible names but never shows on screen.
///
/// Each is chosen to match the script of the label it is appended to, so a
/// Bengali field does not end with an English word the Bengali voice would
/// mangle. Kept in one place for the client to review.
class A11yPhrases {
  A11yPhrases._();

  /// 'required' — marks a mandatory field.
  static String required(String label) =>
      ScriptLocale.hasBengali(label) ? 'আবশ্যক' : 'required';

  /// 'maximum N characters' — the limit that `counterText: ""` hides.
  static String maxLength(String label, int limit) =>
      ScriptLocale.hasBengali(label)
          ? 'সর্বোচ্চ $limit অক্ষর'
          : 'maximum $limit characters';

  /// Announced while a button is working.
  static const String busy = 'লোড হচ্ছে, অপেক্ষা করুন';

  /// Dismisses a message that would otherwise wait for the user.
  static const String dismiss = 'বন্ধ করুন';

  /// Prefixed to failure messages so the outcome is clear from the first word,
  /// rather than depending on the red background a blind user cannot see.
  static const String error = 'ত্রুটি';
}
