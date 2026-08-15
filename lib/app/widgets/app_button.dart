import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/base/base_widget.dart';
import 'package:dis_mobile/app/theme/theme.dart';

class AppButton extends StatelessWidget {
  final BaseVM? model;
  final double? height;
  final double? width;
  final Widget? child;
  final Function(BaseVM model)? onPressed;
  final Color? color;

  AppButton({
    Key? key,
    this.height =  24,
    this.child,
    this.model,
    this.onPressed,
    this.width,
    this.color =  AppColors.blue,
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
                  child: TextButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5), // <-- Radius
                      ),
                    ),
                    child: Ink(
                        child: Container(
                      alignment: Alignment.center,
                      child: model.busy
                          ? SizedBox(
                              height: height??24 / 2,
                              width: height??24 / 2,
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
            ));
  }
}
