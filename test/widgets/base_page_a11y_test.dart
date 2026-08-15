import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/main/app_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

/// A minimal page standing in for the ~33 real ones, all of which build their
/// app bar as `AppBar(title: Text(...))`.
class _TestPage extends BasePage<BaseVM> {
  final String? titleText;
  final String? customAnnouncement;

  _TestPage({this.titleText, this.customAnnouncement});

  @override
  _TestPageState createState() => _TestPageState();
}

class _TestPageState extends BaseStatefulPage<BaseVM, _TestPage> {
  @override
  BaseVM initViewModel() => BaseVM();

  @override
  String? get pageAnnouncement =>
      widget.customAnnouncement ?? super.pageAnnouncement;

  @override
  PreferredSizeWidget? buildAppbar() => widget.titleText == null
      ? null
      : AppBar(title: Text(widget.titleText!));

  @override
  Widget buildMobilePortrait(BuildContext context) => const Text('body');
}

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

  Future<void> open(WidgetTester tester, _TestPage page) async {
    await tester.pumpWidget(MultiProvider(
      providers: [ChangeNotifierProvider<AppVM>(create: (_) => AppVM())],
      child: MaterialApp(home: page),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('speaks the page title on arrival', (tester) async {
    // Each form step pushes its own route; nothing used to tell a screen-reader
    // user which step they had landed on.
    await open(tester, _TestPage(titleText: 'সেকশন-৩'));

    expect(announcements, contains('সেকশন-৩'));
  });

  testWidgets('speaks an overridden announcement instead', (tester) async {
    await open(tester,
        _TestPage(titleText: 'সেকশন-৩', customAnnouncement: 'সেকশন ৩ / ৫'));

    expect(announcements, contains('সেকশন ৩ / ৫'));
    expect(announcements, isNot(contains('সেকশন-৩')));
  });

  testWidgets('stays silent when there is no app bar', (tester) async {
    await open(tester, _TestPage());

    expect(announcements, isEmpty);
  });

  testWidgets('announces only once, not on every rebuild', (tester) async {
    await open(tester, _TestPage(titleText: 'সেকশন-৩'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(announcements.where((a) => a == 'সেকশন-৩'), hasLength(1));
  });
}
