import 'package:dis_mobile/app/constants/app_theme.dart';
import 'package:dis_mobile/app/main/app_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/form_step_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FormStep', () {
    test('reads out in Bengali digits', () {
      // Latin numerals inside a Bengali phrase get spoken by the wrong voice.
      expect(const FormStep(4, 6).announcement, 'ধাপ ৪ / ৬');
      expect(const FormStep(10, 12).announcement, 'ধাপ ১০ / ১২');
    });

    test('reports progress as a fraction', () {
      expect(const FormStep(3, 6).fraction, 0.5);
      expect(const FormStep(1, 4).fraction, 0.25);
    });

    test('does not divide by zero', () {
      expect(const FormStep(1, 0).fraction, 0);
    });
  });

  group('FormStepIndicator', () {
    testWidgets('shows the numbers as well as the bar', (tester) async {
      // A bar alone only conveys progress to someone who can judge proportion
      // at a glance.
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: FormStepIndicator(step: FormStep(2, 5))),
      ));
      await tester.pumpAndSettle();

      expect(find.text('ধাপ ২ / ৫'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
    });

    testWidgets('announces as a single phrase', (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: FormStepIndicator(step: FormStep(2, 5))),
      ));
      await tester.pumpAndSettle();

      expect(tester.getSemantics(find.byType(FormStepIndicator)).label,
          'ধাপ ২ / ৫');
      handle.dispose();
    });
  });

  group('AppVM high contrast', () {
    test('starts off and toggles on', () {
      final vm = AppVM();

      expect(vm.isHighContrast, isFalse);
      expect(vm.appTheme, AppTheme.primary);

      vm.setHighContrast(true);
      expect(vm.isHighContrast, isTrue);
      expect(vm.appTheme, AppTheme.highContrast);
    });

    test('notifies listeners only when the value actually changes', () {
      final vm = AppVM();
      var notifications = 0;
      vm.addListener(() => notifications++);

      vm.setHighContrast(true);
      vm.setHighContrast(true); // no-op
      expect(notifications, 1);

      vm.setHighContrast(false);
      expect(notifications, 2);
    });

    test('never renders error text in grey', () {
      // It used to, which reads as disabled rather than wrong.
      for (final high in [false, true]) {
        final vm = AppVM()..setHighContrast(high);
        final style = vm.theme.inputDecorationTheme.errorStyle;

        expect(style?.color, isNotNull);
        expect(style?.color, isNot(AppColors.gray));
      }
    });

    test('carries the Bengali font fallback into the global text theme', () {
      // 'Barlow' was set here but never registered in pubspec, so this text had
      // no Bengali coverage at all.
      final theme = AppVM().theme;

      expect(theme.textTheme.bodyMedium?.fontFamily, AppFonts.primary);
      expect(theme.textTheme.bodyMedium?.fontFamilyFallback,
          contains('SolaimanLipi'));
    });
  });
}
