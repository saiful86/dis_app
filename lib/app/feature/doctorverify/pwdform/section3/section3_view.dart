import 'package:dis_mobile/app/feature/doctorverify/pwdform/section3/section3_mobile_view.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section3data_vm.dart';

class DoctorVerifyFormSection3View extends BasePage<DoctorVerifyFormSection3VM> {

  final PwdData _pwdData;

  DoctorVerifyFormSection3View(this._pwdData);

  @override
  _DoctorVerifyFormSection3ViewState createState() => _DoctorVerifyFormSection3ViewState();
}

class _DoctorVerifyFormSection3ViewState
    extends BaseStatefulPage<DoctorVerifyFormSection3VM, DoctorVerifyFormSection3View> {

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
      actions: <Widget>[
        IconButton(
          iconSize: 22,
          icon: Icon(Icons.arrow_forward),
          onPressed: () {
            getViewModel().submit(S.of(context));
          },
        ),
      ],
      centerTitle: true,
      title: Text(
        'সেকশন-৩',
        //'সেকশন-২ ',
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
  void onModelReady(DoctorVerifyFormSection3VM model) {
    super.onModelReady(model);

    model.section3DataState.listen((value) async {
      if (value.isSuccess) {
        toSection4(value.data!);
        return;
      }
      showSnackBar(value.message!,value.isSuccess);
      //print("onModelReady on section 3");
    });

  }


  showSnackBar(String message, bool isError) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: isError?AppColors.red:AppColors.greenDark,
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
    return DoctorVerifyFormSection3MobileView();
  }

  @override
  DoctorVerifyFormSection3VM initViewModel() {
    
    return DoctorVerifyFormSection3VM(widget._pwdData);
  }

  void toSection4(PwdData pwdData) {

    /*Navigator.popUntil(context, ModalRoute.withName(RoutePaths.DoctorVerifyRecords));*/

    Navigator.pushNamed(context, RoutePaths.DoctorVerifyFormSection4,
        arguments: pwdData);

  }


}
