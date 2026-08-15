import 'package:dis_mobile/app/provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:provider/provider.dart';
import 'idcard_print_mobile_view.dart';
import 'idcard_print_vm.dart';

class IDCardPrintView extends BasePage<IDCardPrintVM> {
  @override
  _IDCardPrintViewState createState() => _IDCardPrintViewState();
}

class _IDCardPrintViewState extends BaseStatefulPage<IDCardPrintVM, IDCardPrintView> {

  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      backgroundColor: AppColors.appBarColor,
      centerTitle: true,
      title: Text(
        'প্রিন্টকৃত আইডির পরিমান ',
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
  void onModelReady(IDCardPrintVM model) {
    super.onModelReady(model);

  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return IDCardPrintMobileView();
  }

  @override
  IDCardPrintVM initViewModel() {
    return IDCardPrintVM( Provider.of<UserProvider>(context).user);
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
