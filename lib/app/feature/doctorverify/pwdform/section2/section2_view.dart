
import 'package:dis_mobile/app/feature/doctorverify/pwdform/section2/section2_mobile_view.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section2data_vm.dart';


class DoctorVerifyFormSection2View extends BasePage<DoctorVerifyFormSection2VM> {

  final PwdData _pwdData;
  DoctorVerifyFormSection2View(this._pwdData);

  @override
  _Section1DataViewState createState() => _Section1DataViewState();
}

class _Section1DataViewState
    extends BaseStatefulPage<DoctorVerifyFormSection2VM, DoctorVerifyFormSection2View> {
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
            getViewModel()!.submit(S.of(context));
          },
        ),
      ],
      centerTitle: true,
      title: Text(
        'সেকশন-২ ',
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
  void onModelReady(DoctorVerifyFormSection2VM model) {
    super.onModelReady(model);
    model.section2DataState.listen((value) {
      if (value.isSuccess) {
        if (value.data != null) {
          toSection3(value.data!);
        }
        return;
      }
      showSnackBar(value.message!,true);
    });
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

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return DoctorVerifyFormSection2MobileView();
  }

  @override
  DoctorVerifyFormSection2VM initViewModel() {
    return DoctorVerifyFormSection2VM(Provider.of(context),widget._pwdData);
  }

  void toSection3(PwdData pwdData) {
    Navigator.pushNamed(context, RoutePaths.DoctorVerifyFormSection3,
        arguments: pwdData);

  }
}
