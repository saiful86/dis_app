import 'package:dis_mobile/app/feature/doctorverify/pwdform/section1/section1_mobile_view.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:provider/provider.dart';
import 'section1data_vm.dart';


import 'package:dis_mobile/app/widgets/form_step_indicator.dart';
class DoctorVerifyFormSection1View extends BasePage<DoctorVerifyFormSection1VM> {

  final PwdData _pwdData;

  DoctorVerifyFormSection1View(this._pwdData);

  @override
  _DoctorVerifyFormSection1ViewState createState() => _DoctorVerifyFormSection1ViewState();

}

class _DoctorVerifyFormSection1ViewState extends BaseStatefulPage<DoctorVerifyFormSection1VM, DoctorVerifyFormSection1View> {

  @override

  FormStep get formStep => const FormStep(2, 6);


  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      leading: new IconButton(
        tooltip: 'পিছনে যান',
        iconSize: 22,
        icon: new Icon(Icons.arrow_back),
        onPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: AppColors.appBarColor,
      actions: <Widget>[
        IconButton(
          tooltip: 'পরবর্তী',
          iconSize: 22,
          icon: Icon(Icons.arrow_forward),
          onPressed: () {
            getViewModel().submit(S.of(context));
          },
        ),
      ],
      centerTitle: true,
      title: Text(
        S.of(context).section1Bl,
        style: TextStyle(
          fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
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
  void onModelReady(DoctorVerifyFormSection1VM model) {
    super.onModelReady(model);

    model.section1DataState.listen((value) {
      if (value.isSuccess) {
        if (value.data != null) {
          toSection2(value.data!);
        }
        return;
      }else {
        showSnackBar(value.message!,true);
      }
    });
  }


  showSnackBar(String message, bool isError) {
    showAccessibleSnackBar(message: message, isSuccess: !isError);
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return DoctorVerifyFormSection1MobileView();
  }

  @override
  DoctorVerifyFormSection1VM initViewModel() {
    return DoctorVerifyFormSection1VM(Provider.of(context),widget._pwdData);
  }

  void toSection2(PwdData pwdData) {

    print(' section 1 view toSection2');

    //Navigator.pushNamed(context, RoutePaths.DoctorVerifyFormSection2,arguments: pwdData);
    Navigator.pushNamed(context, RoutePaths.DoctorVerifyFormSection3,arguments: pwdData);

    //Navigator.pushNamed(context, RoutePaths.DoctorVerifyFormSection3, arguments: pwdData);

  }
}
