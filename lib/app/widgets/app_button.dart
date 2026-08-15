import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/helpers/script_locale.dart';
import 'package:dis_mobile/app/base/base_widget.dart';
import 'package:dis_mobile/app/theme/theme.dart';

class AppButton extends StatelessWidget {
  final BaseVM? model;
  final double? height;
  final double? width;
  final Widget? child;
  final Function(BaseVM model)? onPressed;
  final Color? color;

  /// Name announced for the button.
  ///
  /// Needed whenever [child] is an icon, or styled/decorated text a screen
  /// reader cannot reduce to a sensible phrase.
  final String? semanticLabel;

  /// Announced while [BaseVM.busy] is set. The spinner shown in that state is
  /// purely visual, so without this the button falls silent mid-submit.
  final String busySemanticLabel;

  AppButton({
    Key? key,
    this.height,
    this.child,
    this.model,
    this.onPressed,
    this.width,
    this.color =  AppColors.blue,
    this.semanticLabel,
    this.busySemanticLabel = A11yPhrases.busy,
  }) : super(key: key);

  /// The name to announce, which swaps to the busy phrase mid-submit.
  String? _label(bool busy) => busy ? busySemanticLabel : semanticLabel;

  @override
  Widget build(BuildContext context) {
    return BaseWidget<BaseVM>(
        viewModel: model == null ? BaseVM() : model!,
        builder: (context, model, child) => Semantics(
              attributedLabel: _label(model.busy) == null
                  ? null
                  : ScriptLocale.attribute(_label(model.busy)!),
              button: true,
              enabled: !model.busy,
              child: ConstrainedBox(
              // A floor, not a fixed size, so the 48dp touch target below can
              // grow the button rather than overflow it.
              constraints: BoxConstraints(
                minWidth: this.width ?? 0.0,
                maxWidth: this.width ?? double.infinity,
                minHeight: this.height ?? AppSizes.minTapTarget,
              ),
              child: IgnorePointer(
                  ignoring: model.busy,
                  child: TextButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      // Expands the hit region to 48dp without repainting the
                      // button larger, for users with limited motor control.
                      tapTargetSize: MaterialTapTargetSize.padded,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5), // <-- Radius
                      ),
                    ),
                    child: Ink(
                        child: Container(
                      alignment: Alignment.center,
                      child: model.busy
                          // Parenthesised: `height ?? 24 / 2` parsed as
                          // `height ?? 12`, so the spinner took the button's
                          // full height and overflowed its padding.
                          ? SizedBox(
                              height: (height ?? 24) / 2,
                              width: (height ?? 24) / 2,
                              child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.blue),
                                  strokeWidth: 3.0))
                          : this.child,
                    )),
                    onPressed: !model.busy
                        ? () {
                            try {
                              if(onPressed!=null) {
                                onPressed!(model);
                              }
                            } catch (e) {
                              print("Exception" + e.toString());
                            }
                          }
                        : null,
                  )),
            )));
  }
}
