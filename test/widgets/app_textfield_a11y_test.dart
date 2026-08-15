import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';

/// Phase 1 accessibility guarantees for [AppTextField].
///
/// Every assertion here runs through `pumpAndSettle`. That matters: the hint
/// fades out over an animation, so a bare `pump` reports a label that is about
/// to vanish and these tests pass against broken code.
void main() {
  Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

  /// What a screen reader announces for the field.
  ({String label, String value}) announced(WidgetTester tester) {
    final node = tester.getSemantics(find.byType(EditableText));
    return (label: node.label, value: node.value);
  }

  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(EditableText), text);
    await tester.pumpAndSettle();
  }

  testWidgets('keeps its name after the user types', (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(host(AppTextField<BaseVM>(
      viewModel: BaseVM(),
      controller: TextEditingController(),
      hintText: 'Name of the PWD',
    )));
    await tester.pumpAndSettle();

    expect(announced(tester).label, 'Name of the PWD');

    await type(tester, 'Saiful');

    // The regression this whole phase exists to fix: before, the label was ''
    // here and the user heard only "Saiful" with no idea which field it was.
    expect(announced(tester).label, 'Name of the PWD');
    expect(announced(tester).value, 'Saiful');

    handle.dispose();
  });

  testWidgets('semanticLabel overrides the visual hint', (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(host(AppTextField<BaseVM>(
      viewModel: BaseVM(),
      controller: TextEditingController(),
      hintText: 'dd/mm/yyyy',
      semanticLabel: 'Date of birth',
    )));
    await tester.pumpAndSettle();

    expect(announced(tester).label, 'Date of birth');
    handle.dispose();
  });

  testWidgets('required fields say so, not just show a red asterisk',
      (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(host(AppTextField<BaseVM>(
      viewModel: BaseVM(),
      controller: TextEditingController(),
      hintText: 'National ID',
      isRequired: true,
    )));
    await tester.pumpAndSettle();

    expect(announced(tester).label, 'National ID, required');
    handle.dispose();
  });

  testWidgets('announces the length cap that counterText hides',
      (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(host(AppTextField<BaseVM>(
      viewModel: BaseVM(),
      controller: TextEditingController(),
      hintText: 'National ID',
      maxLength: 17,
    )));
    await tester.pumpAndSettle();

    expect(announced(tester).label, 'National ID, maximum 17 characters');
    handle.dispose();
  });

  testWidgets('names uncontrolled fields from their initial value',
      (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(host(AppTextField<BaseVM>(
      viewModel: BaseVM(),
      initialValue: 'Dhaka',
      hintText: 'District',
    )));
    await tester.pumpAndSettle();

    expect(announced(tester).label, 'District');
    expect(announced(tester).value, 'Dhaka');
    handle.dispose();
  });

  testWidgets('does not announce the name twice', (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(host(AppTextField<BaseVM>(
      viewModel: BaseVM(),
      controller: TextEditingController(),
      hintText: 'Father name',
    )));
    await tester.pumpAndSettle();

    final label = announced(tester).label;
    expect('Father name'.allMatches(label).length, 1,
        reason: 'announced name was "$label"');
    handle.dispose();
  });

  group('Bengali (primary language)', () {
    /// The locale runs a screen reader would switch voice on.
    List<String> localeTags(WidgetTester tester) {
      final node = tester.getSemantics(find.byType(EditableText));
      return node.attributedLabel.attributes
          .whereType<LocaleStringAttribute>()
          .map((a) => a.locale.toLanguageTag())
          .toList();
    }

    testWidgets('tags a Bengali field name as Bengali', (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(host(AppTextField<BaseVM>(
        viewModel: BaseVM(),
        controller: TextEditingController(),
        hintText: 'প্রতিবন্ধী ব্যক্তির নাম',
      )));
      await tester.pumpAndSettle();

      expect(localeTags(tester), ['bn-BD']);
      handle.dispose();
    });

    testWidgets('splits a bilingual name into a Bengali and English run',
        (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(host(AppTextField<BaseVM>(
        viewModel: BaseVM(),
        controller: TextEditingController(),
        semanticLabel: 'Nationality / জাতীয়তা',
      )));
      await tester.pumpAndSettle();

      expect(localeTags(tester), ['en-US', 'bn-BD']);
      handle.dispose();
    });

    testWidgets('says required in Bengali on a Bengali field', (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(host(AppTextField<BaseVM>(
        viewModel: BaseVM(),
        controller: TextEditingController(),
        hintText: 'জাতীয় পরিচয়পত্র নম্বর',
        isRequired: true,
      )));
      await tester.pumpAndSettle();

      final label = announced(tester).label;
      expect(label, endsWith('আবশ্যক'));
      expect(label, isNot(contains('required')),
          reason: 'an English word here would be read by the Bengali voice');
      // The whole phrase, suffix included, stays one Bengali run.
      expect(localeTags(tester), ['bn-BD']);
      handle.dispose();
    });

    testWidgets('tags Bengali text the user types', (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(host(AppTextField<BaseVM>(
        viewModel: BaseVM(),
        controller: TextEditingController(),
        hintText: 'নাম',
      )));
      await tester.pumpAndSettle();
      await type(tester, 'সাইফুল');

      final node = tester.getSemantics(find.byType(EditableText));
      expect(node.value, 'সাইফুল');
      expect(
          node.attributedValue.attributes
              .whereType<LocaleStringAttribute>()
              .map((a) => a.locale.toLanguageTag()),
          ['bn-BD']);
      handle.dispose();
    });
  });

  testWidgets('grows instead of clipping at a large text scale',
      (tester) async {
    Future<double> heightAt(double scale) async {
      await tester.pumpWidget(MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: Scaffold(
            body: AppTextField<BaseVM>(
              viewModel: BaseVM(),
              controller: TextEditingController(),
              hintText: 'Name of the PWD',
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      return tester.getSize(find.byType(TextFormField)).height;
    }

    final normal = await heightAt(1.0);
    final large = await heightAt(2.0);

    expect(normal, 50.0, reason: 'default appearance must be unchanged');
    expect(large, greaterThan(normal),
        reason: 'the field must expand for large fonts rather than clip');
  });
}
