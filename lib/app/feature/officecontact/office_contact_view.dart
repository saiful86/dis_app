import 'package:dis_mobile/app/provider/user_provider.dart';
import 'package:dis_mobile/domain/usecase/office_user_usecase.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:provider/provider.dart';
import 'office_contact_mobile_view.dart';
import 'office_contact_vm.dart';

class OfficeContactView extends BasePage<OfficeContactVM> {
  @override
  _OfficeUserViewState createState() => _OfficeUserViewState();
}

class _OfficeUserViewState extends BaseStatefulPage<OfficeContactVM, OfficeContactView> {
  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      backgroundColor: AppColors.appBarColor,
      centerTitle: true,
      title: Text(
        'যোগাযোগ',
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
  void onModelReady(OfficeContactVM model) {
    super.onModelReady(model);

    print(" Office Contact View");

    model.officeUserDataState.listen((value) {
      if (value.isSuccess) {
        return;
      }else {
        showSnackBar(value.message??'',false);
      }
    });

   // model.getOfficeContactData();
    model.getDivisionData();

  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return OfficeContactMobileView();
  }

  @override
  OfficeContactVM initViewModel() {
    return OfficeContactVM( Provider.of<UserProvider>(context).user,Provider.of<OfficeUserListUseCase>(context),Provider.of(context),Provider.of(context));
  }

  showSnackBar(String message, bool isSuccess ) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: Duration(milliseconds: 1000),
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
