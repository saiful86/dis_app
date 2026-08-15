import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/app/model/intro.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:provider/provider.dart';
import 'introdata_mobile_view.dart';
import 'introdata_vm.dart';

class EditIntroDataView extends BasePage<EditIntroDataVM> {
  @override
  _EditIntroDataViewState createState() => _EditIntroDataViewState();
}

class _EditIntroDataViewState extends BaseStatefulPage<EditIntroDataVM, EditIntroDataView> {
  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      backgroundColor: AppColors.appBarColor,
      actions: <Widget>[
        IconButton(
          iconSize: 24,
          icon: Icon(
            Icons.arrow_forward,
            color: Colors.white,
          ),
          onPressed: () async {
            getViewModel().submit();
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
  void onModelReady(EditIntroDataVM model) {
    super.onModelReady(model);

    model.context = context;
    model.getEthnicityData();
    model.getBirthplace();
    model.getDivisionData();
    model.getDistrictData(model.apiSaveOfficePwdData.permAddrDivisionCode??"", true);
    model.getDistrictData(model.apiSaveOfficePwdData.presAddrDivisionCode??"", false);

    model.getMCUData(model.apiSaveOfficePwdData.permAddrDistrictCode??"", model.apiSaveOfficePwdData.permAddrMCUTypeEng??"",true);
    model.getMCUData(model.apiSaveOfficePwdData.presAddrDistrictCode??"", model.apiSaveOfficePwdData.presAddrMCUTypeEng??"",false);

    model.getUMData(model.apiSaveOfficePwdData.permAddrDistrictCode??"", model.apiSaveOfficePwdData.permAddrCityMCUCode??"",true);
    model.getUMData(model.apiSaveOfficePwdData.presAddrDistrictCode??"", model.apiSaveOfficePwdData.presAddrCityMCUCode??"",false);

    model.getWardData(model.apiSaveOfficePwdData.permAddrDistrictCode??"", model.apiSaveOfficePwdData.permAddrCityMCUCode??"", model.apiSaveOfficePwdData.permAddrUMCode??"",true);
    model.getWardData(model.apiSaveOfficePwdData.presAddrDistrictCode??"", model.apiSaveOfficePwdData.presAddrCityMCUCode??"", model.apiSaveOfficePwdData.presAddrUMCode??"",false);

    model.personalDataState.listen((value) {
      print("onModelReady");

      if(value.actionType == ActionType.ShowDialog){
        showAlertDialog(value.message??"");
      }else {
        if (value.isSuccess) {
          if (value.data != null) {
            toSection1(value.data!);
          }
          return;
        } else {
          showSnackBar(value.message??"", true);
        }
      }
    });
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return EditIntroMobileView();
  }

  @override
  EditIntroDataVM initViewModel() {
    return EditIntroDataVM(Provider.of(context),Provider.of(context));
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

  showAlertDialog(String message) {
    // set up the button
    Widget okButton = TextButton(
      child: Text("ঠিক আছে"),
      onPressed: () { Navigator.pop(context);},
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text("সতর্কীকরণ"),
      content: Text(message),
      actions: [
        okButton,
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  void toSection1(Intro personalData) {

    Navigator.pushNamed(context, RoutePaths.EditSection1Data);

  }
}
