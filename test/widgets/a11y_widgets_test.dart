import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/helpers/script_locale.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/a11y.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

  group('FieldLabel', () {
    testWidgets('reads as one phrase instead of three stops', (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
          host(const FieldLabel('Name in English', isRequired: true)));
      await tester.pumpAndSettle();

      final node = tester.getSemantics(find.byType(FieldLabel));
      expect(node.label, 'Name in English, required');

      // The bare asterisk must not surface as its own focus stop.
      expect(node.label, isNot(contains('*')));
      handle.dispose();
    });

    testWidgets('omits the required suffix when not required', (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(host(const FieldLabel('Nationality')));
      await tester.pumpAndSettle();

      expect(tester.getSemantics(find.byType(FieldLabel)).label, 'Nationality');
      handle.dispose();
    });

    testWidgets('still shows the asterisk to sighted users', (tester) async {
      await tester.pumpWidget(
          host(const FieldLabel('Name in English', isRequired: true)));
      await tester.pumpAndSettle();

      expect(find.text(' *'), findsOneWidget);
    });
  });

  group('AppButton', () {
    testWidgets('meets the 48dp minimum touch target', (tester) async {
      await tester.pumpWidget(host(AppButton(
        child: const Text('Next'),
        onPressed: (_) {},
      )));
      await tester.pumpAndSettle();

      final size = tester.getSize(find.byType(AppButton));
      expect(size.height, greaterThanOrEqualTo(AppSizes.minTapTarget));
    });

    testWidgets('announces its name and role', (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(host(AppButton(
        child: const Icon(Icons.camera_alt),
        semanticLabel: 'Take photo',
        onPressed: (_) {},
      )));
      await tester.pumpAndSettle();

      final node = tester.getSemantics(find.byType(AppButton));
      expect(node.label, 'Take photo');
      handle.dispose();
    });

    testWidgets('announces the busy state the spinner only shows visually',
        (tester) async {
      final handle = tester.ensureSemantics();
      final model = BaseVM(busy: true);

      await tester.pumpWidget(host(AppButton(
        model: model,
        child: const Text('Submit'),
        semanticLabel: 'Submit',
        onPressed: (_) {},
      )));
      await tester.pump();

      expect(tester.getSemantics(find.byType(AppButton)).label, A11yPhrases.busy);
      handle.dispose();
    });
  });

  group('AppFonts', () {
    test('attaches the Bengali fallback to every style', () {
      // WorkSans has no Bengali glyphs, so without a fallback the app's Bengali
      // text renders in an arbitrary device font, or not at all.
      expect(AppFonts.style().fontFamilyFallback, contains('SolaimanLipi'));
      expect(AppFonts.style().fontFamily, 'WorkSans');
    });

    test('refuses weights lighter than w400', () {
      expect(AppFonts.style(fontWeight: FontWeight.w100).fontWeight,
          AppFonts.minWeight);
      expect(AppFonts.style(fontWeight: FontWeight.w300).fontWeight,
          AppFonts.minWeight);
    });

    test('keeps weights at or above w400 untouched', () {
      expect(AppFonts.style(fontWeight: FontWeight.w700).fontWeight,
          FontWeight.w700);
    });

    test('refuses sizes below the caption floor', () {
      expect(AppFonts.style(fontSize: 9).fontSize, AppFonts.captionSize);
      expect(AppFonts.style(fontSize: 20).fontSize, 20);
    });

    test('defaults body text to 16', () {
      expect(AppFonts.style().fontSize, 16.0);
      expect(AppSizes.form_text_field_font_size, 16.0);
    });
  });

  group('A11yIconButton', () {
    testWidgets('carries a tooltip, a name, and a 48dp target',
        (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(host(A11yIconButton(
        icon: Icons.delete,
        label: 'Delete record',
        onPressed: () {},
      )));
      await tester.pumpAndSettle();

      expect(find.byTooltip('Delete record'), findsOneWidget);

      final size = tester.getSize(find.byType(IconButton));
      expect(size.width, greaterThanOrEqualTo(AppSizes.minTapTarget));
      expect(size.height, greaterThanOrEqualTo(AppSizes.minTapTarget));

      handle.dispose();
    });

    testWidgets('will not draw an icon below the legibility floor',
        (tester) async {
      await tester.pumpWidget(host(A11yIconButton(
        icon: Icons.delete,
        label: 'Delete record',
        iconSize: 12,
        onPressed: () {},
      )));
      await tester.pumpAndSettle();

      expect(tester.widget<IconButton>(find.byType(IconButton)).iconSize,
          AppSizes.minIconSize);
    });
  });

  group('A11yImage', () {
    testWidgets('hides decorative images from the screen reader',
        (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(host(const A11yImage(
        isDecorative: true,
        child: SizedBox(width: 10, height: 10),
      )));
      await tester.pumpAndSettle();

      expect(tester.getSemantics(find.byType(A11yImage)).label, '');
      handle.dispose();
    });
  });
}
