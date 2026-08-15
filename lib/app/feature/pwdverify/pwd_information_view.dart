
import 'package:dis_mobile/app/feature/pwdverify/pwd_information_mobile_view.dart';
import 'package:dis_mobile/app/feature/pwdverify/pwd_information_vm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../base/base_page.dart';
import '../../helpers/enums.dart';
import '../../theme/theme.dart';

class PwdInformationView extends BasePage<PwdInformationVM> {
  @override
  _IDCardPrintViewState createState() => _IDCardPrintViewState();
}

class _IDCardPrintViewState extends BaseStatefulPage<PwdInformationVM, PwdInformationView> {

  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      backgroundColor: AppColors.appBarColor,
      centerTitle: true,
      title: Text(
        'প্রতিবন্ধী ব্যক্তির তথ্য যাচাই',
        style: TextStyle(
          fontFamily: 'Barlow',
          color: AppColors.white,
          fontSize: 20,
          fontWeight: FontWeight.w500,
          fontStyle: FontStyle.normal,
        ),
      ),
      elevation: 0,
    );
  }

  @override
  void onModelReady(PwdInformationVM model) {
    super.onModelReady(model);

    model.personalDataState.listen((value) {
      print("onModelReady");

      if(value.actionType == ActionType.ShowDialog){
        //showAlertDialog(value.message??'');
        showSnackBar(value.message??"", true);
      }else {
        if (value.isSuccess) {
          return;
          //showSnackBar(value.message??"", true);
        } else {
          showSnackBar(value.message??"", false);
        }
      }
    });
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return PwdInformationMobileView();
  }

  @override
  PwdInformationVM initViewModel() {
    return PwdInformationVM(Provider.of(context),Provider.of(context));
  }

  showSnackBar(String message, bool isSuccess ) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: isSuccess?AppColors.greenDark:AppColors.red,
      content: Row(
        children: [
          Flexible(
            child:  Text(
              message,
              style: TextStyle(color: AppColors.white),
            ),
          ),
        ],
      ),
    ));
  }

}
