import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/app/model/section1.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:provider/provider.dart';
import 'section1_mobile_view.dart';
import 'section1data_vm.dart';


class Section1DataView extends BasePage<Section1DataVM> {

  @override
  _Section1DataViewState createState() => _Section1DataViewState();

}

class _Section1DataViewState
    extends BaseStatefulPage<Section1DataVM, Section1DataView> {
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
          icon: Semantics(label:'Next Button',child: Icon(Icons.arrow_forward,color: Colors.white)),
          onPressed: () {
            getViewModel().unFocus(context);
            getViewModel().submit(S.of(context));
          },
        ),
      ],
      centerTitle: true,
      title: Text(
        S.of(context).section1Bl,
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
  void onModelReady(Section1DataVM model) {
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
    return Section1DataMobileView();
  }

  @override
  Section1DataVM initViewModel() {
    return Section1DataVM(Provider.of(context));
  }

  void toSection2(Section1 section1) {
    Navigator.of(context).pushNamed(RoutePaths.Section2Data);

  }
}
