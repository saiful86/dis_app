import 'dart:async';
import 'package:animated_widgets/widgets/opacity_animated.dart';
import 'package:animated_widgets/widgets/rotation_animated.dart';
import 'package:animated_widgets/widgets/scale_animated.dart';
import 'package:animated_widgets/widgets/shake_animated_widget.dart';
import 'package:animated_widgets/widgets/translation_animated.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import '../../helpers/shared_preference.dart';
import 'splasvm.dart';

class SplashView extends BasePage<SplashVM> {
  @override
  _SplashViewState createState() => _SplashViewState();
}

class _SplashViewState extends BaseStatefulPage<SplashVM, SplashView> {
  @override
  void onModelReady(SplashVM model) {
    getViewModel().onBoardUser.listen((value) {
      if (value) {
        Navigator.pushReplacementNamed(context, RoutePaths.NaveHome);
      }else{
        Navigator.pushReplacementNamed(context, RoutePaths.Home);
      }
    });
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return Stack(fit: StackFit.loose, children: [
      Container(
        color: AppColors.primaryColor,
      ),
      Container(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleAnimatedWidget.tween(
                    enabled:true,
                    duration: Duration(milliseconds: 600),
                    scaleDisabled: 0.5,
                    scaleEnabled: 1,
                    //your widget
                    child: Container(
                      height: 60,
                      width: 60,
                      child: Semantics(image: true, label: 'লোগো - বাংলাদেশ সরকার', child: Image.asset('assets/images/ic_gov_cricle.png',height: 60,width: 60,))
                    ),
                  ),
                  SizedBox(width: 10),
                 /* RotationAnimatedWidget.tween(
                      enabled: true,
                      rotationDisabled: Rotation.degrees(z: 0),
                      rotationEnabled: Rotation.degrees(z: 90),
                      child:  Semantics(image: true, label: 'লোগো - প্রতিবন্ধী শনাক্তকরণ কর্মসূচি', child: Image.asset('assets/images/logo_diss.png',height: 60,width: 60,))
                  ),*/
                  Semantics(image: true, label: 'লোগো - প্রতিবন্ধী শনাক্তকরণ কর্মসূচি', child: Image.asset('assets/images/logo_diss.png',height: 60,width: 60,)),
                  SizedBox(width: 10),
                  ScaleAnimatedWidget.tween(
                    enabled:true,
                    duration: Duration(milliseconds: 600),
                    scaleDisabled: 0.5,
                    scaleEnabled: 1,
                    //your widget
                    child: Container(
                        height: 60,
                        width: 60,
                        child: Semantics(image: true, label: 'লোগো - সমাজসেবা অধিদফতর', child: Image.asset('assets/images/logo_social.png',height: 60,width: 60,))
                    ),
                  ),
              ],),
              SizedBox(height: 30,),
              TranslationAnimatedWidget.tween(
                enabled: true,
                translationDisabled: Offset(-200, 50),
                translationEnabled: Offset(0, 0),
                child:OpacityAnimatedWidget.tween(
                    enabled: true,
                    opacityDisabled: 0,
                    opacityEnabled: 1,
                    child: Text(
                      'প্রতিবন্ধিতা তথ্য সিস্টেমে\nআপনাকে স্বাগতম।',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 28,
                          color: Colors.white
                      ),
                    )
                ),
              ),
              SizedBox(height: 25,),
              ShakeAnimatedWidget(
                enabled: true,
                duration: Duration(milliseconds: 1500),
                shakeAngle: Rotation.deg(z: 40),
                curve: Curves.linear,
                child: Semantics(image: true, label: 'প্রতিবন্ধিতা তথ্য সিস্টেম', child: Image.asset('assets/images/dis_image.png',height: 117,width: 100,)),
              ),
            ],
          ),
        ),
      ),
      Positioned(
        bottom: 10,
        right: 0,
        child:Padding(
            padding: const EdgeInsets.only(right: 16.0,bottom: 16.0),
            child: Container(
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('©সমাজসেবা অধিদফতর | সমাজকল্যাণ মন্ত্রণালয়',
                    style: TextStyle(fontSize: 15,color: Colors.white,fontWeight: FontWeight.normal,fontStyle: FontStyle.italic),),
                  Text('Developed by 4Beasts Solutions',
                    style: TextStyle(fontSize: 15,color: Colors.white,fontWeight: FontWeight.normal,fontStyle: FontStyle.italic),)
                ],
              ),
            ),
          ),)
    ]);
  }

  @override
  SplashVM initViewModel() {
    //_timer();
    return SplashVM();
  }

  void _timer () async {
    Timer(Duration(seconds: 5), () async {
      final UserPreferences preferences = new UserPreferences();
       String loginUser = await preferences.getLoginUser();
       if(loginUser!=null && loginUser.isNotEmpty){
         // Navigator.pushReplacementNamed(context, RoutePaths.NaveHome);
          Navigator.pushNamedAndRemoveUntil(context, RoutePaths.NaveHome, (r) => false);
        }else {
        // Navigator.pushReplacementNamed(context, RoutePaths.Home);
        // Navigator.pushNamed(context, RoutePaths.Section1Data);
         Navigator.pushNamedAndRemoveUntil(context, RoutePaths.Home, (r) => false);
       }

    });
  }
}
