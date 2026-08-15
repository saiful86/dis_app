import 'package:dis_mobile/app/model/section2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section2_mobile_view.dart';
import 'section2data_vm.dart';

import 'package:dis_mobile/app/widgets/form_step_indicator.dart';
class EditSection2DataView extends BasePage<EditSection2DataVM> {

  @override
  _EditSection2DataViewState createState() => _EditSection2DataViewState();
}

class _EditSection2DataViewState
    extends BaseStatefulPage<EditSection2DataVM, EditSection2DataView> {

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
            getViewModel().unFocus(context);
            getViewModel().submit(S.of(context));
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
  void onModelReady(EditSection2DataVM model) {
    super.onModelReady(model);
    model.ktpAddressState.listen((value) {

      if (value.isSuccess) {
        if (value.data != null) {

          toSection3(value.data!);
        }
        return;
      }

      showSnackBar(value.message??"",true);

    });
  }

  showSnackBar(String message, bool isError) {
    showAccessibleSnackBar(message: message, isSuccess: !isError);
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return EditSection2DataMobileView();
  }

  @override
  EditSection2DataVM initViewModel() {
    return EditSection2DataVM(Provider.of(context));
  }

  void toSection3(Section2 ktpAddress) {
   /* Navigator.pushNamed(context, RoutePaths.Section3Data,
        arguments: ReviewDataViewParams(widget.personal, ktpAddress));*/

    Navigator.pushNamed(context, RoutePaths.EditSection3Data);
  }
}
