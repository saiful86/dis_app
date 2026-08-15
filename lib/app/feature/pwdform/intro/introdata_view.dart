import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/provider/user_provider.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/app/model/intro.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:provider/provider.dart';
import '../../../../data/model/area_data.dart';
import 'introdata_mobile_view.dart';
import 'introdata_vm.dart';

class IntroDataView extends BasePage<IntroDataVM> {
  @override
  _IntroDataViewState createState() => _IntroDataViewState();
}

class _IntroDataViewState extends BaseStatefulPage<IntroDataVM, IntroDataView> {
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
          icon: Semantics(
            label: 'Next Button',
            child: Icon(
              Icons.arrow_forward,
              color: Colors.white,
            ),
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
  void onModelReady(IntroDataVM model) {
    super.onModelReady(model);

    model.context = context;

    model.user = Provider.of<UserProvider>(context,listen: false).user;

    if(model.user!=null && model.user.token!=null){
      print('Is Login user true');
      //model.user.isLoggedInUser = true;
      /*
      model.selectedMCUDataTypePreAd = model.mcuDataType.firstWhere(
              (element) => element.itemNameEng == model.user.mcuType,
          orElse: () => ItemData() // Provide a default instance or handle the absence
      );
      model.selectedMCUDataTypePreAd =  model.mcuDataType.singleWhere((element) => element.itemNameEng ==  model.user.mcuType);
      */
    }else{
      model.user = User();
      print('Is Login user false ');
    }

    model.getEthnicityData();
    model.getBirthplace();
    model.getDivisionData();

    if(model.user!=null && model.user.isLoggedInUser!=null && model.user.isLoggedInUser!){
      model.getDistrictData(model.user.divisionCode??'', false);
      model.getMCUData(model.user.districtCode??'',model.user.mcuType??'',false);
      model.getUMData(model.user.districtCode??'', model.user.mcuCode??'',false);

      if(model.user.mcuType == 'CityCorp' || model.user.mcuType == 'Municipality'){
        model.getWardData(model.user.districtCode??'', model.user.mcuCode??'', '0', false);
      }else{
        model.getWardData(model.user.districtCode??'', model.user.mcuCode??'', model.user.umCode??'',false);
      }
    }

    model.personalDataState.listen((value) {
      print("onModelReady");

      if(value.actionType == ActionType.ShowDialog){
        showAlertDialog(value.message??'');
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
    return IntroMobileView();
  }

  @override
  IntroDataVM initViewModel() {
    return IntroDataVM(Provider.of(context),Provider.of(context));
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

    Navigator.pushNamed(context, RoutePaths.Section1Data);

  }
}
