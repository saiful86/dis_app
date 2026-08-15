import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:dis_mobile/app/helpers/accessible_messenger.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/form_step_indicator.dart';
import 'package:dis_mobile/app/main/app_vm.dart';

import 'base_vm.dart';
import 'base_widget.dart';

/// Every Page/View should be inherited from this
abstract class BasePage<VM extends BaseVM> extends StatefulWidget {
  BasePage({Key? key}) : super(key: key);
}

abstract class BasePageState<VM extends BaseVM, T extends BasePage<VM>>
    extends State<T> {}

abstract class BaseStatefulPage<VM extends BaseVM, B extends BasePage<VM>>
    extends BasePageState<VM, B> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  VM? _viewModel;
  ThemeData? _theme;

  @override
  Widget build(BuildContext context) {
    if (_viewModel == null || getViewModel() != _viewModel) {
      /// We have not used singleton as we want to have a unique state for each page.
      /// This page may contain multiple other ViewModels to avoid reloading on entire page.
      _viewModel = initViewModel();
    }
    return _getLayout();
  }

  bool _announcedPage = false;

  void _onBaseModelReady(VM model) {
    _theme = Provider.of<AppVM>(context).theme;
    _announcePageOnArrival();
    onModelReady(model);
  }

  /// Speaks the page's identity once, after the first frame.
  ///
  /// These multi-section forms push a new route per step, and nothing told a
  /// screen-reader user which step they had landed on — the fields simply
  /// changed under them. Waits a frame so the new route's semantics are live
  /// before the announcement lands.
  void _announcePageOnArrival() {
    if (_announcedPage) return;
    _announcedPage = true;

    final title = pageAnnouncement;
    if (title == null || title.trim().isEmpty) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) announce(title);
    });
  }

  /// What to speak when this page opens.
  ///
  /// Defaults to the app bar's title, which every page in this app builds as
  /// `AppBar(title: Text(...))`. Override to say something more useful — for a
  /// form step, the step number belongs here.
  String? get pageAnnouncement {
    String? title;
    final appBar = buildAppbar();
    if (appBar is AppBar && appBar.title is Text) {
      title = (appBar.title as Text).data;
    }
    final step = formStep;
    if (step == null) return title;
    final progress = step.announcement;
    return title == null ? progress : '$title, $progress';
  }

  /// Where this page sits in a multi-step form, if it is part of one.
  ///
  /// Override in each step. Returning a value makes [BasePage] draw a progress
  /// bar above the body and fold the position into [pageAnnouncement].
  FormStep? get formStep => null;

  get theme => _theme;

  /// Returns viewModel of the screen
  VM getViewModel() {
    return _viewModel!;
  }

  GlobalKey<ScaffoldState> get scaffoldKey => _scaffoldKey;

  /// Actual Screen which load scaffold and load UI
  Widget _getLayout() {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColors.black,
      ),
      child: BaseWidget<VM>(
          viewModel: getViewModel(),
          onModelReady: _onBaseModelReady,
          builder: (BuildContext context, VM model, Widget? child) {
            return Scaffold(
                key: _scaffoldKey,
                appBar: buildAppbar(),
                body: _buildScafoldBody());
          }),
    );
  }

  /// Building a appbar of screen
  PreferredSizeWidget? buildAppbar() {
    return null;
  }

  /// Speaks [message] through TalkBack/VoiceOver without moving focus.
  ///
  /// Pages drive their feedback from `*State` streams in [onModelReady], and a
  /// SnackBar alone is not reliably announced — nor does it wait for a user who
  /// reads slowly. Call this alongside the SnackBar so the outcome is heard.
  void announce(String? message) =>
      AccessibleMessenger.announce(context, message ?? '');

  /// Shows a message as a SnackBar *and* speaks it.
  ///
  /// The 35 page-local `showSnackBar` methods this replaces were silent to a
  /// screen reader: Flutter does not reliably move accessibility focus to a
  /// SnackBar, so a blind user submitting a form that failed validation got no
  /// feedback at all — the form simply did not advance.
  ///
  /// Failures also stay on screen far longer and carry an explicit dismiss
  /// action, because the default four seconds is not enough time to read a
  /// message for many of this app's users (WCAG 2.2 SC 2.2.1).
  void showAccessibleSnackBar({
    required String message,
    required bool isSuccess,
  }) =>
      AccessibleMessenger.show(context, message: message, isSuccess: isSuccess);

  /// Moves accessibility focus to the widget behind [key].
  ///
  /// Use when a step changes or validation fails: without it, focus is left
  /// where it was and a screen-reader user has no idea the screen moved on.
  void moveAccessibilityFocusTo(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;
    final renderObject = context.findRenderObject();
    if (renderObject == null) return;
    renderObject.sendSemanticsEvent(const FocusSemanticEvent());
  }

  Widget _buildScafoldBody() {
   // return ScreenTypeLayout(mobile: _buildMobileLayout());
    final step = formStep;
    if (step == null) return _buildMobileLayout();

    // These forms run to six screens. Without a persistent marker there is
    // nothing on screen telling the user how far in they are or how much is
    // left — which is disorienting for anyone, and more so for users with an
    // intellectual disability.
    return Column(
      children: [
        FormStepIndicator(step: step),
        Expanded(child: _buildMobileLayout()),
      ],
    );
  }

  /*Mandatory*/

  /// You can setup load something when model is ready, Ex: Load or fetch some data from remote layer
  void onModelReady(VM model) {}

  Widget _buildMobileLayout() {
    return OrientationLayoutBuilder(
      portrait: (context) => buildMobilePortrait(context),
      landscape: (context) => buildMobileLandscape(context),
    );
  }

  Widget buildMobilePortrait(BuildContext context){
   return Text('hi');
  }

  Widget buildMobileLandscape(BuildContext context) {
    return Text('hi');
  }

  /// Declare and initialization of viewModel for the page
  VM initViewModel();

  @override
  void dispose() {
    getViewModel().dispose();
    super.dispose();
  }
}

abstract class BasePageViewWidget<T> extends Widget {
  @protected
  Widget build(BuildContext context, T model);

  @override
  DataProviderElement<T> createElement() => DataProviderElement<T>(this);
}

class DataProviderElement<T> extends ComponentElement {
  BasePageViewWidget _widget;
  DataProviderElement(this._widget) : super(_widget);

  @override
  BasePageViewWidget get widget => _widget;

  @override
  Widget build() {
    return widget.build(this, Provider.of<T>(this));
  }

  @override
  void update(BasePageViewWidget newWidget) {
    super.update(newWidget);
    if (widget != newWidget) {
      _widget = newWidget as BasePageViewWidget; // Update the widget reference
      rebuild();
    }
   /* assert(widget == newWidget);
    rebuild();*/
  }
}
