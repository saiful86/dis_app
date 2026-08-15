import 'package:dis_mobile/app/helpers/script_locale.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:flutter/material.dart';

/// A position within a multi-step form.
class FormStep {
  /// 1-based position of the current screen.
  final int current;

  /// How many screens the form has in total.
  final int total;

  const FormStep(this.current, this.total);

  double get fraction => total <= 0 ? 0 : current / total;

  /// Bengali digits, so the numerals match the surrounding text and are spoken
  /// by the Bengali voice rather than an English one.
  static String _bengaliDigits(int n) {
    const digits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    return n
        .toString()
        .split('')
        .map((d) => digits[int.parse(d)])
        .join();
  }

  /// e.g. 'ধাপ ৪ / ৬'
  String get announcement =>
      'ধাপ ${_bengaliDigits(current)} / ${_bengaliDigits(total)}';
}

/// Persistent "step N of M" marker shown above a form step.
///
/// Deliberately shows both a bar and the numbers: the bar alone conveys
/// progress only to someone who can judge proportions at a glance, and the
/// numbers alone are easy to miss.
class FormStepIndicator extends StatelessWidget {
  final FormStep step;

  const FormStepIndicator({Key? key, required this.step}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      // One node, read as a single phrase, rather than a bar and a label that
      // a screen reader would stop on separately.
      container: true,
      excludeSemantics: true,
      attributedLabel: ScriptLocale.attribute(step.announcement),
      child: Container(
        width: double.infinity,
        color: AppColors.backgroundLight,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              step.announcement,
              style: AppFonts.style(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: step.fraction,
                minHeight: 8,
                backgroundColor: AppColors.background,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppColors.greenDark),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
