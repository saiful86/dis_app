import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import '../../base/base_vm.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_textfield.dart';
import 'verify_otp_vm.dart';

class VerifyOtpMobileView extends BasePageViewWidget<VerifyOtpVM>{

  @override
  Widget build(BuildContext context, VerifyOtpVM model) {

    return  Padding(
      padding: const EdgeInsets.only(left: 10,right: 10,top: 16,bottom: 16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.orangeAccent,
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                "৬ ডিজিটের ওটিপি বসিয়ে সাবমিট বাটন চাপুন",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: "Roboto",
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 06,
          ),
          Padding(
            padding: EdgeInsets.only(
              top: 12,
            ),
            child: AppTextField(
              viewModel: model,
              controller: model.otpField,
              labelText: 'ওটিপি',
              hintText: 'ওটিপি',
              width: double.infinity,
              autofocus: false,
              hasInputFormatter: false,
              inputAction: TextInputAction.done,
              inputType: TextInputType.number,
              textCapitalization: TextCapitalization.none,
            ),
          ),
          SizedBox(
            height: 06,
          ),
          Align(
            alignment: Alignment.topRight,
            child: AppButton(
              model: model,
              onPressed:(BaseVM buttonVM) {
                buttonVM.setBusy(true);
                model.verifyOtp();
                buttonVM.setBusy(false);
              },
              height: 44,
              width: 150,
              child: Center(
                child: Text(
                  'সাবমিট',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }


}