import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/helpers/script_locale.dart';
import 'package:dis_mobile/app/base/base_widget.dart';
import 'package:dis_mobile/app/theme/theme.dart';

class AppTextField<T extends BaseVM> extends StatelessWidget {
  final T viewModel;
  final double? height;
  final double? width;
  final Widget? child;
  final Widget? suffixIcon;
  final Function(T model)? onPressed;
  final TextEditingController? controller;
  final TextInputAction? inputAction;
  final TextInputType? inputType;
  final String? labelText;
  final String? hintText;
  final String? initialValue;
  final bool? autofocus;
  final String? Function(String?)? validator;
  final Function(String?)? onSaved;
  final Function(String?)? onChanged;
  final bool? readOnly;
  final bool? dateTimeField;
  final int? maxLength;
  final Key? key;
  final FocusNode? focusNode;
  final bool? hasInputFormatter;
  final bool? isBanglaKeyboard;
  final TextCapitalization? textCapitalization;
  final double? textFontSize;
  final double? hintTextFontSize;

  /// Name announced by TalkBack/VoiceOver for this field.
  ///
  /// Falls back to [labelText], then [hintText]. The fallback matters: these
  /// forms render their visible label as a sibling `Text` widget and leave
  /// [labelText] empty, so without this the only accessible name came from the
  /// hint — which Flutter drops as soon as the field has content. A user
  /// reviewing a filled form then heard the value with no idea which field it
  /// belonged to.
  final String? semanticLabel;

  /// Announces the field as required.
  ///
  /// The red `*` beside the visible label is colour-only, so it conveys nothing
  /// to a screen reader or to a user who cannot distinguish red.
  final bool isRequired;

  /// Validation message, shown under the field and announced with its value.
  /// Prefer this over a SnackBar: it survives, and it names the failing field.
  final String? errorText;

  AppTextField({
    this.key,
    required this.viewModel,
    this.height,
    this.width,
    this.maxLength,
    this.onPressed,
    this.child,
    this.suffixIcon,
    this.controller,
    this.inputAction,
    this.inputType,
    this.labelText,
    this.hintText,
    this.autofocus = false,
    this.validator,
    this.onSaved,
    this.readOnly= false,
    this.dateTimeField= false,
    this.initialValue,
    this.onChanged,
    this.focusNode,
    this.hasInputFormatter = false,
    this.isBanglaKeyboard = false,
    this.textCapitalization = TextCapitalization.none,
    this.textFontSize = AppSizes.form_text_field_font_size,
    this.hintTextFontSize=AppFonts.bodySize,
    this.semanticLabel,
    this.isRequired = false,
    this.errorText,
  }) : super();

  /// Builds the announced name: what the field is, whether it must be filled,
  /// and any length cap that [InputDecoration.counterText] hides visually.
  String? get accessibleName {
    String? base;
    for (final candidate in [semanticLabel, labelText, hintText]) {
      if (candidate != null && candidate.trim().isNotEmpty) {
        base = candidate.trim();
        break;
      }
    }
    if (base == null) return null;

    // Appended words follow the label's own script, so a Bengali field does not
    // end in an English word for the Bengali voice to stumble over.
    final buffer = StringBuffer(base);
    if (isRequired) buffer.write(', ${A11yPhrases.required(base)}');
    if (maxLength != null) {
      buffer.write(', ${A11yPhrases.maxLength(base, maxLength!)}');
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    return BaseWidget<T>(
        viewModel: viewModel,
        builder: (context, T model, child) {
          final bool isReadOnly = readOnly ?? true;
          final field = TextFormField(
                key: this.key,
                focusNode: focusNode,
                textAlignVertical: TextAlignVertical.center,
                maxLength: maxLength,
                initialValue: initialValue,
                autofocus: autofocus??false,
                textInputAction: inputAction,
                keyboardType: inputType,
                textAlign: TextAlign.left,
                textCapitalization: textCapitalization!,
                inputFormatters: !hasInputFormatter!?[]:isBanglaKeyboard!?[FilteringTextInputFormatter.deny(RegExp(r'[a-zA-Z\-0-9]'))]:[FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\-0-9\ ]'))],
                readOnly: isReadOnly,
                // Was hard-coded WorkSans at w300. WorkSans has no Bengali
                // glyphs, and Light strokes cost legibility that colour
                // contrast alone cannot buy back.
                style: AppFonts.style(
                  fontSize: textFontSize ?? AppFonts.bodySize,
                ),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 10.0,horizontal: 10.0),
                  suffixIcon:suffixIcon!=null?suffixIcon:Container(height:0,width:0,),
                  isDense: true,
                  labelStyle: AppFonts.style(
                    fontSize: textFontSize ?? AppFonts.bodySize,
                  ),
                  hintStyle: AppFonts.style(
                    color: AppColors.gray,
                    fontSize: hintTextFontSize ?? AppFonts.bodySize,
                  ),
                  //labelText: labelText,
                  hintText: hintText??"",
                  counterText: "",
                  errorText: errorText,
                ),
                controller: controller,
                validator: this.validator,
                onSaved: this.onSaved,
                onChanged: this.onChanged,
              );

          return SizedBox(
            width: this.width ?? double.infinity,
            // A floor rather than a fixed height: at the 150-200% font scale
            // low-vision users run, a hard `height` clipped the text.
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: this.height ?? AppSizes.AppTextFieldHeight,
              ),
              child: _withSemantics(field, isReadOnly),
            ),
          );
        });
  }

  /// Gives the field a name that outlives the visual hint.
  ///
  /// Flutter drops the hint from the semantics tree once the field has content,
  /// so an unwrapped field announces only its value. [MergeSemantics] folds our
  /// label onto the field's own node to fix that — but merging also drops the
  /// field's value, so the value is mirrored back explicitly. Both halves are
  /// pinned by tests in `test/widgets/app_textfield_a11y_test.dart`.
  Widget _withSemantics(Widget field, bool isReadOnly) {
    final name = accessibleName;
    if (name == null) return field;

    // Attributed rather than plain: these labels mix Bengali and English, and
    // the value the user types may be in either script.
    Widget wrap(String value) => MergeSemantics(
          child: Semantics(
            attributedLabel: ScriptLocale.attribute(name),
            attributedValue: ScriptLocale.attribute(value),
            textField: true,
            readOnly: isReadOnly,
            child: field,
          ),
        );

    // Uncontrolled fields cannot be observed, so fall back to the seed value.
    if (controller == null) return wrap(initialValue ?? '');

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller!,
      builder: (_, value, __) => wrap(value.text),
    );
  }
}

class FirstDisabledFocusNode extends FocusNode {
  @override
  bool consumeKeyboardToken() {
    return false;
  }
}

class AlwaysDisabledFocusNode extends FocusNode {
  @override
  bool get hasFocus => false;
}
