import 'package:dis_mobile/app/helpers/script_locale.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Reduces an [AttributedString] to the runs a screen reader would act on.
List<({String text, String locale})> runs(AttributedString attributed) {
  return attributed.attributes.whereType<LocaleStringAttribute>().map((a) {
    return (
      text: attributed.string.substring(a.range.start, a.range.end),
      locale: a.locale.toLanguageTag(),
    );
  }).toList();
}

void main() {
  group('ScriptLocale.attribute', () {
    test('tags a pure Bengali label as Bengali', () {
      final result = runs(ScriptLocale.attribute('প্রতিবন্ধী ব্যক্তির নাম'));

      expect(result, hasLength(1));
      expect(result.single.locale, 'bn-BD');
      expect(result.single.text, 'প্রতিবন্ধী ব্যক্তির নাম');
    });

    test('tags a pure English label as English', () {
      final result = runs(ScriptLocale.attribute('Name of the PWD'));

      expect(result, hasLength(1));
      expect(result.single.locale, 'en-US');
    });

    test('splits a mixed label into one run per script', () {
      // The real shape of these forms: an English label beside its Bengali
      // translation. One ambient locale cannot read both correctly.
      final result = runs(ScriptLocale.attribute('Nationality / জাতীয়তা'));

      expect(result, hasLength(2));
      expect(result.first.locale, 'en-US');
      expect(result.first.text, contains('Nationality'));
      expect(result.last.locale, 'bn-BD');
      expect(result.last.text, contains('জাতীয়তা'));
    });

    test('keeps numbering and punctuation inside the run it follows', () {
      // 'অ.১.' is Bengali numbering; it must not become its own run.
      final result = runs(ScriptLocale.attribute('অ.১. জাতীয়তা'));

      expect(result, hasLength(1));
      expect(result.single.locale, 'bn-BD');
      expect(result.single.text, 'অ.১. জাতীয়তা');
    });

    test('covers the whole string when scripts alternate', () {
      const text = 'A.2. Nationality অ.২. জাতীয়তা';
      final result = runs(ScriptLocale.attribute(text));

      expect(result.map((r) => r.text).join(), text,
          reason: 'no character may be left untagged');
    });

    test('falls back to Bengali for digits and punctuation alone', () {
      final result = runs(ScriptLocale.attribute('১২৩ / 456'));

      // The Bengali digits are in the Bengali block, so this is one Bengali run.
      expect(result, hasLength(1));
      expect(result.single.locale, 'bn-BD');
    });

    test('honours an explicit fallback for script-less text', () {
      final result =
          runs(ScriptLocale.attribute('123-456', fallback: ScriptLocale.english));

      expect(result.single.locale, 'en-US');
    });

    test('handles an empty string without attributes', () {
      final attributed = ScriptLocale.attribute('');

      expect(attributed.string, '');
      expect(attributed.attributes, isEmpty);
    });

    test('produces ranges that are valid for the string', () {
      const text = 'Date of birth জন্ম তারিখ 1990';
      final attributed = ScriptLocale.attribute(text);

      for (final attribute in attributed.attributes) {
        expect(attribute.range.start, greaterThanOrEqualTo(0));
        expect(attribute.range.end, lessThanOrEqualTo(text.length));
        expect(attribute.range.start, lessThan(attribute.range.end));
      }
    });
  });

  group('ScriptLocale.hasBengali', () {
    test('detects Bengali anywhere in the string', () {
      expect(ScriptLocale.hasBengali('Name নাম'), isTrue);
      expect(ScriptLocale.hasBengali('Name'), isFalse);
      expect(ScriptLocale.hasBengali(''), isFalse);
    });
  });
}
