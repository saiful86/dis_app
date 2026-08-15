
import 'package:dis_mobile/app/feature/recordrecommend/pwdform/section2/section2_mobile_view.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section2data_vm.dart';


import 'package:dis_mobile/app/widgets/form_step_indicator.dart';
class RecomFormSection2View extends BasePage<RecomFormSection2VM> {

  final PwdData _pwdData;
  RecomFormSection2View(this._pwdData);

  @override
  _RecomSection2DataViewState createState() => _RecomSection2DataViewState();
}

class _RecomSection2DataViewState
    extends BaseStatefulPage<RecomFormSection2VM, RecomFormSection2View> {
  @override
  FormStep get formStep => const FormStep(3, 6);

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
            getViewModel()!.submit(S.of(context));
          },
        ),
      ],
      centerTitle: true,
      title: Text(
        'সেকশন-২ ',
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
  void onModelReady(RecomFormSection2VM model) {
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

  showSnackBar(String message, bool isError) {
    showAccessibleSnackBar(message: message, isSuccess: !isError);
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return RecomFormSection2MobileView();
  }

  @override
  RecomFormSection2VM initViewModel() {
    return RecomFormSection2VM(Provider.of(context),widget._pwdData);
  }

  void toSection3(PwdData pwdData) {
    Navigator.pushNamed(context, RoutePaths.RecommendationFormSection3,
        arguments: pwdData);

  }
}
