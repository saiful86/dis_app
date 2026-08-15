@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Source-level guards for the Phase 4 rollout.
///
/// The four PWD form flows are near-identical copies, so a fix applied to one
/// silently leaves the other three broken. These tests make that visible
/// instead of relying on someone remembering, and they record exactly how much
/// of the rollout is done.

List<File> _views(String flow) => Directory('lib/app/feature/$flow')
    .listSync(recursive: true)
    .whereType<File>()
    .where((f) => f.path.endsWith('_mobile_view.dart'))
    .toList();

/// Counts text fields and how many of them announce a name.
({int fields, int named}) _coverage(String flow) {
  var fields = 0, named = 0;
  for (final file in _views(flow)) {
    final source = file.readAsStringSync();
    for (final match in RegExp(r'AppTextField\(').allMatches(source)) {
      fields++;
      final block = source.substring(
          match.start, (match.start + 700).clamp(0, source.length));
      if (block.contains('semanticLabel:')) named++;
    }
  }
  return (fields: fields, named: named);
}

void main() {
  group('migrated flows', () {
    // All four PWD form flows are migrated. They are near-identical copies, so
    // a field added to one is usually pasted into the others — this catches the
    // copy that arrives without a name.
    for (final flow in const [
      'pwdform', // citizen-facing: filled in by disabled users themselves
      'pwdformedit',
      'doctorverify',
      'recordrecommend',
    ]) {
      test('every $flow text field announces a name', () {
        final c = _coverage(flow);

        expect(c.fields, greaterThan(0), reason: 'sanity: fields were found');
        expect(c.named, c.fields,
            reason: '${c.fields - c.named} $flow field(s) would announce only '
                'placeholder text such as "Enter English Text"');
      });
    }
  });

  test('the fragmented mandatory-field marker is gone', () {
    // This pattern made TalkBack stop three times per field — on the label, on
    // the bare words "Mandatory Field", then on the input. AppTextField's
    // isRequired flag replaces it with one merged announcement.
    final offenders = <String>[];
    for (final file in Directory('lib/app/feature')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))) {
      if (file.readAsStringSync().contains("label: 'Mandatory Field'")) {
        offenders.add(file.path);
      }
    }

    expect(offenders, isEmpty);
  });

  test('no field is left named by a generic placeholder', () {
    // AppTextField falls back to labelText then hintText, which is fine where
    // the hint is the field's actual name ('ফর্ম আইডি'). It is not fine where
    // the hint is boilerplate — several screens reuse 'Enter English Text' for
    // every field, which would announce them all identically.
    const placeholders = [
      'Enter English Text',
      'Enter Bangla Text',
      'Enter Text',
    ];

    final offenders = <String>[];
    for (final file in Directory('lib/app')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))) {
      final source = file.readAsStringSync();
      for (final match in RegExp(r'AppTextField\(\s*\n').allMatches(source)) {
        final block = source.substring(
            match.start, (match.start + 700).clamp(0, source.length));
        if (block.contains('semanticLabel:')) continue;
        if (placeholders.any(block.contains)) {
          offenders.add('${file.path}: would announce a placeholder');
        }
      }
    }

    expect(offenders, isEmpty);
  });

  test('every icon-only button has a tooltip to announce', () {
    // A bare IconButton announces "button" and nothing else.
    final offenders = <String>[];
    for (final file in Directory('lib/app/feature')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))) {
      final source = file.readAsStringSync();
      for (final match in RegExp(r'IconButton\(').allMatches(source)) {
        final block = source.substring(
            match.start, (match.start + 400).clamp(0, source.length));
        if (!block.contains('tooltip:')) {
          offenders.add('${file.path}:${'\n'.allMatches(source.substring(0, match.start)).length + 1}');
        }
      }
    }

    expect(offenders, isEmpty);
  });

  test('derived field names are left flagged for review', () {
    // 30 fields exist only in the officials' flows, with no label in the source
    // to borrow, so their names were derived from the controller name. They are
    // accurate but unpolished, and none of them are Bengali — this keeps them
    // visible until the wording is confirmed.
    var flagged = 0;
    for (final file in Directory('lib/app/feature')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('_mobile_view.dart'))) {
      flagged += RegExp(r'TODO\(a11y\)')
          .allMatches(file.readAsStringSync())
          .length;
    }

    expect(flagged, 30,
        reason: 'update this count as derived names are replaced with '
            'client-confirmed wording');
  });
}
