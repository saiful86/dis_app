import 'package:dis_mobile/app/helpers/script_locale.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

/// Shows transient feedback in a way a screen reader actually reports.
///
/// Flutter does not move accessibility focus to a SnackBar, so a SnackBar on
/// its own is invisible to a blind user — which is how this app used to report
/// every validation failure and every network error. Each message here is also
/// spoken, and failures carry no time limit the user has to race.
///
/// [BaseStatefulPage.showAccessibleSnackBar] is the usual entry point; call
/// this directly only from code that is not a page, such as
/// `NetworkNotifier`.
class AccessibleMessenger {
  AccessibleMessenger._();

  /// How long a success message stays. Longer than Material's default four
  /// seconds, which is not enough reading time for many of this app's users.
  static const Duration successDuration = Duration(seconds: 6);

  /// Failures stay far longer and offer an explicit dismiss, so nothing
  /// important disappears while it is still being read (WCAG 2.2 SC 2.2.1).
  static const Duration failureDuration = Duration(seconds: 15);

  static void show(
    BuildContext context, {
    required String message,
    required bool isSuccess,
  }) {
    final text = message.trim();
    if (text.isEmpty) return;

    announce(context, isSuccess ? text : '${A11yPhrases.error}: $text');

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: isSuccess ? AppColors.greenDark : AppColors.red,
      duration: isSuccess ? successDuration : failureDuration,
      action: isSuccess
          ? null
          : SnackBarAction(
              label: A11yPhrases.dismiss,
              textColor: AppColors.white,
              onPressed: () =>
                  ScaffoldMessenger.of(context).hideCurrentSnackBar(),
            ),
      content: Row(
        children: [
          Flexible(
            child: Text(
              text,
              style: AppFonts.style(color: AppColors.white),
            ),
          ),
        ],
      ),
    ));
  }

  /// Speaks [message] without moving focus or requiring anything on screen.
  static void announce(BuildContext context, String message) {
    final text = message.trim();
    if (text.isEmpty) return;
    SemanticsService.sendAnnouncement(
      View.of(context),
      text,
      Directionality.of(context),
    );
  }
}
