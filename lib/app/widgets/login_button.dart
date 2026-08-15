import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/base/base_widget.dart';
import 'package:dis_mobile/app/theme/theme.dart';

class LoginButton extends StatelessWidget {
  final BaseVM? model;
  final double height;
  final double? width;
  final Widget child;
  final Function(BaseVM model)? onPressed;
  final Color color;
  final String? hints;

  LoginButton({
    Key? key,
    this.height = 24,
    required this.child,
    this.model,
    this.onPressed,
    this.width,
    this.hints,
    this.color = AppColors.red,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BaseWidget<BaseVM>(
        viewModel: model == null ? BaseVM() : model!,
        builder: (context, model, child) => SizedBox(
              width: this.width,
              height: this.height,
              child: IgnorePointer(
                  ignoring: model.busy,
                  child: Semantics(
                    label:hints??'',
                    child: TextButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12), // <-- Radius
                        ),
                      ),
                      child: Ink(
                          child: Container(
                        alignment: Alignment.center,
                        child: model.busy
                            ? SizedBox(
                                height: height / 2,
                                width: height / 2,
                                child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        AppColors.white),
                                    strokeWidth: 3.0))
                            : this.child,
                      )),
                      onPressed: !model.busy
                          ? () {
                              try {
                                onPressed!(model);
                              } catch (e) {
                                print("Exception" + e.toString());
                              }
                            }
                          : null,
                    ),
                  )),
            ));
  }
}
