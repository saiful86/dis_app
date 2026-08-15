import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:provider/provider.dart';
import 'signin_mobile_view.dart';
import 'signin_vm.dart';

//import 'bottom_navigation_view/bottom_bar_view.dart';
//import 'package:flutter/src/widgets/framework.dart';

class SignInView extends BasePage<SignInVM> {
  @override
  _SignInViewState createState() => _SignInViewState();
}

class _SignInViewState extends BaseStatefulPage<SignInVM,SignInView> with TickerProviderStateMixin {

  AnimationController? animationController;

  @override
  void initState() {
    animationController = AnimationController(
        duration: const Duration(milliseconds: 600), vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    animationController?.dispose();
    super.dispose();
  }


  @override
  void onModelReady(SignInVM model) {
    super.onModelReady(model);
    model.signInDataState.listen((value) {
      if (value.isSuccess) {
        model.areYouDoctor?Navigator.pushNamed(context, RoutePaths.VerifyOtp,arguments:value.data):  Navigator.pushNamedAndRemoveUntil(context, RoutePaths.NaveHome, (r) => false);
      }else{
        showSnackBar(value.message??"",true);
      }
    });
  }

  showSnackBar(String message, bool isError ) {

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: isError?AppColors.gray:AppColors.greenDark,
      content: Row(
        children: [
          Flexible(
            child:  Text(
              message,
              style: TextStyle(color: isError?AppColors.red:AppColors.white),
            ),
          ),
        ],
      ),
    ));
  }


  @override
  Widget buildMobilePortrait(BuildContext context) {
    return SignInMobileView();
  }


  @override
  SignInVM initViewModel() {
    return SignInVM(Provider.of(context),Provider.of(context));
  }

  Future<bool> getData() async {
    await Future<dynamic>.delayed(const Duration(milliseconds: 200));
    return true;
  }

}