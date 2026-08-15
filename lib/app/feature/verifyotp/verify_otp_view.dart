import 'package:dis_mobile/app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:provider/provider.dart';
import '../../../data/model/user.dart';
import '../../helpers/enums.dart';
import '../../routes/route_paths.dart';
import 'verify_otp_mobile_view.dart';
import 'verify_otp_vm.dart';

class VerifyOtpView extends BasePage<VerifyOtpVM> {

  final User user;
  VerifyOtpView(this.user);

  @override
  _GenerateOtpViewState createState() => _GenerateOtpViewState();
}

class _GenerateOtpViewState extends BaseStatefulPage<VerifyOtpVM,VerifyOtpView> with TickerProviderStateMixin {

  AnimationController? animationController;

  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      backgroundColor: AppColors.appBarColor,
      centerTitle: true,
      title: Text(
        'ওটিপি যাচায়',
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
  void onModelReady(VerifyOtpVM model) {
    super.onModelReady(model);
    model.signInDataState.listen((value) {
      //print("onModelReady");
      if(value.actionType == ActionType.ShowDialog){
        //showAlertDialog(value.message??'');
      }else {
        if (value.isSuccess) {
          //print("hasListForVarification ${value.data?.hasListForVarification}");
          Navigator.pushNamedAndRemoveUntil(context, RoutePaths.NaveHome, (r) => false);
        } else {
          showSnackBar(value.message??"", false);
        }
      }
    });
  }
  @override
  void initState() {
    animationController = AnimationController( duration: const Duration(milliseconds: 600), vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    animationController?.dispose();
    super.dispose();
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return VerifyOtpMobileView();
  }

  @override
  VerifyOtpVM initViewModel() {
    return VerifyOtpVM(widget.user, Provider.of(context));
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
}