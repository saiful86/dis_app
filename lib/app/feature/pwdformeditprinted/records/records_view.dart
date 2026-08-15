import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/app/provider/user_provider.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:provider/provider.dart';
import 'records_mobile_view.dart';
import 'records_vm.dart';

class PrintedEditRecordsView extends BasePage<PrintedEditRecordsVM> {
  @override
  _EditRecordsViewState createState() => _EditRecordsViewState();
}

class _EditRecordsViewState extends BaseStatefulPage<PrintedEditRecordsVM, PrintedEditRecordsView> {

  @override
  PreferredSizeWidget buildAppbar() {

    return AppBar (
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      backgroundColor: AppColors.appBarColor,
      centerTitle: true,
      leading: IconButton(
        icon: Icon(Icons.arrow_back,color: Colors.white,),
        onPressed: (){
          User user = Provider.of<UserProvider>(context,listen: false).user;
          if(user!=null && user.redirect!){
            user.redirect = false;
            Navigator.pushReplacementNamed(context, RoutePaths.NaveHome);
          }else {
            Navigator.pop(context);
          }
        },
      ),
      title: Text(
       'প্রিন্টকৃত রেকর্ড এডিট এর তালিকা',
        style: TextStyle(
          fontFamily: 'Barlow',
          color: AppColors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          fontStyle: FontStyle.normal,
        ),
      ),
      elevation: 0,
    );
  }

  @override
  void onModelReady(PrintedEditRecordsVM model) {
    super.onModelReady(model);

    //if(model.user.redirect!){
      model.search();
   // }

    if(model.user.mcuType=='CityCorp'){
      model.getWardData(model.user.districtCode??'',model.user.mcuCode??'','0');
    }else{
      model.getUMData(model.user.districtCode??'',model.user.mcuCode??'');
    }

    model.forwardedRecordDataState.listen((value) {
      print("onModelReady");

      if (value.isSuccess) {

        if(value.actionType == ActionType.ShowSuccessMessage){

          showSnackBar(value.message??'', true);

        }else {
          //if (value.data != null) {

            toPwdFormIntro(value.data!);

          //}
        }

        return;

      }else {
        showSnackBar(value.message??'',false);
      }
    });
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return PrintedEditRecordsMobileView();
  }

  @override
  PrintedEditRecordsVM initViewModel() {
    return PrintedEditRecordsVM(Provider.of(context),Provider.of(context),Provider.of(context),Provider.of(context),
        Provider.of(context), Provider.of<UserProvider>(context).user);
  }

  showSnackBar(String message, bool isSuccess ) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: isSuccess?AppColors.greenDark:AppColors.red,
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

  void toPwdFormIntro(PwdData pwdData) {
    // true means , its printed records
    Navigator.pushNamed(context, RoutePaths.EditIntroData);

  }
}
