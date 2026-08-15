import 'package:dis_mobile/app/feature/pwdformedit/section4/section4_mobile_view.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:provider/provider.dart';
import 'section4data_vm.dart';

import 'package:dis_mobile/app/widgets/form_step_indicator.dart';
class EditSection4View extends BasePage<EditSection4VM> {

  @override
  _EditSection4ViewState createState() => _EditSection4ViewState();

}

class _EditSection4ViewState extends BaseStatefulPage<EditSection4VM, EditSection4View> {

  @override

  FormStep get formStep => const FormStep(5, 6);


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
            getViewModel().unFocus(context);
            getViewModel().submit(S.of(context));
          },
        ),
      ],
      centerTitle: true,
      title: Text(
        'সেকশন-৪',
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
  void onModelReady(EditSection4VM model) {
    super.onModelReady(model);

    model.ktpAddressState.listen((value) async {

      if (value.isSuccess) {

        toSection5(value.data!);

        return;
      }

      showSnackBar(value.message!,value.isSuccess);

    });

  }

 /* void unFocus(){
    FocusScope.of(context).unfocus();
    FocusScope.of(context).requestFocus(new FocusNode());
  }*/

  void showSnackBar(String message, bool isSuccess) {
    showAccessibleSnackBar(message: message, isSuccess: isSuccess);
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return EditSection4MobileView();
  }

  @override
  EditSection4VM initViewModel() {
    
    return EditSection4VM(Provider.of(context),Provider.of(context),Provider.of(context));

  }

  void toSection5(PwdData pwdData) {

    Navigator.pushNamed(context, RoutePaths.EditSection5Data);

  }

}
