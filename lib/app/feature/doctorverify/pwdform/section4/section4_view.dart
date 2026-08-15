import 'package:dis_mobile/app/feature/doctorverify/pwdform/section4/section4_mobile_view.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:provider/provider.dart';
import '../../../../../data/model/user.dart';
import '../../../../provider/user_provider.dart';
import 'section4data_vm.dart';

class DoctorVerifyFormSection4View extends BasePage<DoctorVerifyFormSection4VM> {

  final PwdData _pwdData;

  DoctorVerifyFormSection4View(this._pwdData);

  @override
  _DoctorVerifyFormSection4ViewState createState() => _DoctorVerifyFormSection4ViewState();
}

class _DoctorVerifyFormSection4ViewState
    extends BaseStatefulPage<DoctorVerifyFormSection4VM, DoctorVerifyFormSection4View> {

  @override
  PreferredSizeWidget buildAppbar() {

    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      leading: new IconButton(
        iconSize: 22,
        icon: new Icon(Icons.arrow_back),
        onPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: AppColors.appBarColor,
     /* actions: <Widget>[
        IconButton(
          iconSize: 22,
          icon: Icon(Icons.arrow_forward),
          onPressed: () {
            getViewModel()!.unFocus(context);
            getViewModel()!.submit(S.of(context));
          },
        ),
      ],*/
      centerTitle: true,
      title: Text(
        'সেকশন-৪',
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
  void onModelReady(DoctorVerifyFormSection4VM model) {
    super.onModelReady(model);

    model.section4DataState.listen((value) async {
      if (value.isSuccess) {
        /*if(value.data != null) {
          //toSection5(value.data!);
        }*/

        gotoDoctorVerifyListPage();

        showSnackBar(value.message??"", value.isSuccess);

        return;
      }
      showSnackBar(value.message!,value.isSuccess);
    });

    model.setDoctorData();

  }

  void gotoDoctorVerifyListPage() {

    User _user = Provider.of<UserProvider>(context,listen: false).user;
    _user.redirect = true;

    Navigator.pushNamedAndRemoveUntil(context, RoutePaths.DoctorVerifyRecords, (r) => false);

    /* // Navigator.pushReplacementNamed(context, RoutePaths.DoctorVerifyRecords);
    //Navigator.pushNamedAndRemoveUntil(context, RoutePaths.DoctorVerifyRecords, (r) => false);
    //Navigator.popUntil(context, ModalRoute.withName(RoutePaths.DoctorVerifyRecords));
    //Navigator.pushNamedAndRemoveUntil(context, RoutePaths.NaveHome, (r) => false);*/

  }

 /* void unFocus(){
    FocusScope.of(context).unfocus();
    FocusScope.of(context).requestFocus(new FocusNode());
  }*/

  void showSnackBar(String message, bool isSuccess) {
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

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return DoctorVerifyFormSection4MobileView();
  }

  @override
  DoctorVerifyFormSection4VM initViewModel() {
    
    return DoctorVerifyFormSection4VM(Provider.of<UserProvider>(context).user,widget._pwdData,Provider.of(context),Provider.of(context),Provider.of(context),Provider.of(context));
  }

  void toSection5(PwdData pwdData) {
    Navigator.pushNamed(context, RoutePaths.DoctorVerifyFormSection5,
        arguments: pwdData);
  }

}
