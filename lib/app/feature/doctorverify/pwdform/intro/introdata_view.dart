import 'package:dis_mobile/app/feature/doctorverify/pwdform/intro/introdata_mobile_view.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'introdata_vm.dart';

class DoctorVerifyFormIntroView extends BasePage<DoctorVerifyFormIntroVM> {

  final PwdData _pwdData;

  DoctorVerifyFormIntroView(this._pwdData);

  @override
  _DoctorVerifyFormIntroViewState createState() => _DoctorVerifyFormIntroViewState();
}

class _DoctorVerifyFormIntroViewState extends BaseStatefulPage<DoctorVerifyFormIntroVM, DoctorVerifyFormIntroView> {
  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      backgroundColor: AppColors.appBarColor,
      actions: <Widget>[
        IconButton(
          iconSize: 22,
          icon: Icon(
            Icons.arrow_forward,
            color: Colors.white,
          ),
          onPressed: () async {
            getViewModel()!.submit();
          },
        ),
      ],
      centerTitle: true,
      title: Text(
        S.of(context).introPartLabel,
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
  void onModelReady(DoctorVerifyFormIntroVM model) {
    super.onModelReady(model);

    //model.getPWDDataByFormId(widget.formId);

    model.introDataState.listen((value) {
      print("onModelReady");

      if (value.isSuccess) {

        if (value.data != null) {
          toSection1(value.data!);
        }

        return;

      }else {
        showSnackBar(value.message!,true);
      }
    });
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return DoctorVerifyFormIntroMobileView();
  }

  @override
  DoctorVerifyFormIntroVM initViewModel() {

    return DoctorVerifyFormIntroVM(widget._pwdData);
  }

  showSnackBar(String message, bool isError ) {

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

  void toSection1(PwdData pwdData) {
    Navigator.pushNamed(context, RoutePaths.DoctorVerifyFormSection3,arguments: pwdData);
  }
}
