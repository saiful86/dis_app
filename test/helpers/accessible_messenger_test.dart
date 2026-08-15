import 'package:dis_mobile/app/helpers/accessible_messenger.dart';
import 'package:dis_mobile/app/helpers/script_locale.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Phase 3 guarantees: feedback is spoken, and failures do not time out.
///
/// The regression these guard is silent failure — a blind user submitting an
/// invalid form saw nothing happen and heard nothing at all.
void main() {
  late List<String> announcements;

  setUp(() {
    announcements = <String>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockDecodedMessageHandler<dynamic>(SystemChannels.accessibility,
            (dynamic message) async {
      if (message is Map && message['type'] == 'announce') {
        announcements.add(message['data']['message'] as String);
      }
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockDecodedMessageHandler<dynamic>(
            SystemChannels.accessibility, null);
  });

  /// Pumps a page and fires one message from a button press.
  Future<void> send(
    WidgetTester tester, {
    required String message,
    required bool isSuccess,
  }) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => AccessibleMessenger.show(
              context,
              message: message,
              isSuccess: isSuccess,
            ),
            child: const Text('go'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('go'));
    await tester.pump();
  }

  testWidgets('speaks a failure, prefixed so the outcome is not colour-only',
      (tester) async {
    await send(tester, message: 'ছবি আপলোড করুন', isSuccess: false);

    expect(announcements, hasLength(1));
    expect(announcements.single, startsWith(A11yPhrases.error));
    expect(announcements.single, contains('ছবি আপলোড করুন'));
  });

  testWidgets('speaks a success without the failure prefix', (tester) async {
    await send(tester, message: 'সফল হয়েছে', isSuccess: true);

    expect(announcements, ['সফল হয়েছে']);
  });

  testWidgets('gives failures a dismiss action and no deadline',
      (tester) async {
    await send(tester, message: 'ব্যর্থ', isSuccess: false);

    final bar = tester.widget<SnackBar>(find.byType(SnackBar));
    expect(bar.action, isNotNull,
        reason: 'a failure must be dismissible rather than timed');
    expect(bar.duration, AccessibleMessenger.failureDuration);
    expect(find.text(A11yPhrases.dismiss), findsOneWidget);
  });

  testWidgets('keeps successes on screen longer than Material default',
      (tester) async {
    await send(tester, message: 'সফল', isSuccess: true);

    final bar = tester.widget<SnackBar>(find.byType(SnackBar));
    expect(bar.duration, AccessibleMessenger.successDuration);
    expect(bar.duration.inSeconds, greaterThan(4));
  });

  testWidgets('stays silent for an empty message', (tester) async {
    await send(tester, message: '   ', isSuccess: false);

    expect(announcements, isEmpty);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('announce speaks without showing anything', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () =>
                AccessibleMessenger.announce(context, 'সেকশন ২ / ৫'),
            child: const Text('go'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('go'));
    await tester.pump();

    expect(announcements, ['সেকশন ২ / ৫']);
    expect(find.byType(SnackBar), findsNothing);
  });
}
