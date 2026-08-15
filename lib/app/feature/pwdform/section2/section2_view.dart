
import 'package:dis_mobile/app/model/section2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section2_mobile_view.dart';
import 'section2data_vm.dart';


class Section2DataView extends BasePage<Section2DataVM> {

  @override
  _Section1DataViewState createState() => _Section1DataViewState();
}

class _Section1DataViewState
    extends BaseStatefulPage<Section2DataVM, Section2DataView> {
  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      leading: new IconButton(
        iconSize: 22,
        icon: Semantics(label:'Back Button',child: new Icon(Icons.arrow_back)),
        onPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: AppColors.appBarColor,
      actions: <Widget>[
        IconButton(
          iconSize: 22,
          icon: Semantics(label: 'Next Button',child: Icon(Icons.arrow_forward)),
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
          fontFamily: 'Barlow',
          color: AppColors.black,
          fontSize: 20,
          fontWeight: FontWeight.w500,
          fontStyle: FontStyle.normal,
        ),
      ),
      elevation: 0,
    );
  }

  @override
  void onModelReady(Section2DataVM model) {
    super.onModelReady(model);
    model.ktpAddressState.listen((value) {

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
    return Section2DataMobileView();
  }

  @override
  Section2DataVM initViewModel() {
    return Section2DataVM(Provider.of(context));
  }

  void toSection3(Section2 ktpAddress) {
   /* Navigator.pushNamed(context, RoutePaths.Section3Data,
        arguments: ReviewDataViewParams(widget.personal, ktpAddress));*/

    Navigator.pushNamed(context, RoutePaths.Section3Data);
  }
}
