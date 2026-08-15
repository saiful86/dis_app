import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section3_mobile_view.dart';
import 'section3data_vm.dart';

import 'package:dis_mobile/app/widgets/form_step_indicator.dart';
class RecomFormSection3View extends BasePage<RecomFormSection3VM> {

  final PwdData _pwdData;

  RecomFormSection3View(this._pwdData);

  @override
  _RecomFormSection3ViewState createState() => _RecomFormSection3ViewState();
}

class _RecomFormSection3ViewState
    extends BaseStatefulPage<RecomFormSection3VM, RecomFormSection3View> {

  @override

  FormStep get formStep => const FormStep(4, 6);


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
        'সেকশন-৩',
        //'সেকশন-২ ',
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
  void onModelReady(RecomFormSection3VM model) {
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
    showAccessibleSnackBar(message: message, isSuccess: !isError);
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return RecomFormSection3MobileView();
  }

  @override
  RecomFormSection3VM initViewModel() {
    
    return RecomFormSection3VM(widget._pwdData);
  }

  void toSection4(PwdData pwdData) {

    /*Navigator.popUntil(context, ModalRoute.withName(RoutePaths.DoctorVerifyRecords));*/

    Navigator.pushNamed(context, RoutePaths.RecommendationFormSection4,
        arguments: pwdData);

  }


}
