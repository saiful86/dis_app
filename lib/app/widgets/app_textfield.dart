import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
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
    this.hintTextFontSize=14
  }) : super();

  @override
  Widget build(BuildContext context) {
    return BaseWidget<T>(
        viewModel: viewModel,
        builder: (context, T model, child) {
          return Container(
              width: this.width??double.infinity,
              height: this.height??AppSizes.AppTextFieldHeight,
              child: TextFormField(
                key: this.key,
                textAlignVertical: TextAlignVertical.center,
                maxLength: maxLength,
                initialValue: initialValue,
                autofocus: autofocus??false,
                textInputAction: inputAction,
                keyboardType: inputType,
                textAlign: TextAlign.left,
                textCapitalization: textCapitalization!,
                inputFormatters: !hasInputFormatter!?[]:isBanglaKeyboard!?[FilteringTextInputFormatter.deny(RegExp(r'[a-zA-Z\-0-9]'))]:[FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\-0-9\ ]'))],
                readOnly: readOnly??true,
                style: TextStyle(
                  fontFamily: 'WorkSans',
                  color: AppColors.black,
                  fontSize: textFontSize,
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.normal,
                ),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 10.0,horizontal: 10.0),
                  suffixIcon:suffixIcon!=null?suffixIcon:Container(height:0,width:0,),
                  isDense: true,
                  labelStyle: TextStyle(
                    fontFamily: 'WorkSans',
                    color: AppColors.black,
                    fontSize: textFontSize,
                    fontWeight: FontWeight.w300,
                    fontStyle: FontStyle.normal,
                  ),
                  hintStyle: TextStyle(
                    fontFamily: 'WorkSans',
                    color: AppColors.gray,
                    fontSize: hintTextFontSize,
                    fontWeight: FontWeight.w300,
                    fontStyle: FontStyle.normal,
                  ),
                  //labelText: labelText,
                  hintText: hintText??"",
                  counterText: "",
                ),
                controller: controller,
                validator: this.validator,
                onSaved: this.onSaved,
                onChanged: this.onChanged,
              ));
        });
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
