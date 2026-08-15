import 'package:dis_mobile/app/feature/home/drawer/drawer_user_controller.dart';
import 'package:dis_mobile/app/feature/home/drawer/home_drawer.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/app/provider/user_provider.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'auth_home_details_screen.dart';

class AuthHomeScreen extends StatefulWidget {
  @override
  _AuthHomeScreenState createState() => _AuthHomeScreenState();
}

class _AuthHomeScreenState extends State<AuthHomeScreen> {

  Widget? screenView;
  DrawerIndex? drawerIndex;

  @override
  void initState() {
    drawerIndex = DrawerIndex.HOME;
    screenView = AuthHomeDetailsScreen();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    UserPreferences preferences = new UserPreferences();
    preferences.getUser().then((user){
        Provider.of<UserProvider>(context,listen: false).setUser(user!);
    });

    return Container(
      color: AppTheme.nearlyWhite,
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: AppTheme.nearlyWhite,
          body: DrawerUserController(
            screenIndex: drawerIndex!,
            drawerWidth: MediaQuery.of(context).size.width * 0.75,
            onDrawerCall: (DrawerIndex drawerIndexdata) {
              changeIndex(drawerIndexdata);
              //callback from drawer for replace screen as user need with passing DrawerIndex(Enum index)
            },
            screenView: screenView!,
            //we replace screen view as we need on navigate starting screens like MyHomePage, HelpScreen, FeedbackScreen, etc...
          ),
        ),
      ),
    );
  }

  void changeIndex(DrawerIndex drawerIndexdata) {

    print('changeIndex  ${drawerIndex} ${drawerIndexdata}');

     //if (drawerIndex != drawerIndexdata) {
     drawerIndex = drawerIndexdata;

      if (drawerIndex == DrawerIndex.HOME) {
        setState(() {
          screenView = const AuthHomeDetailsScreen();
        });
      }else if (drawerIndex == DrawerIndex.NewAdd) {

        Navigator.pushNamed(context, RoutePaths.IntroData);

      } else if (drawerIndex == DrawerIndex.Edit) {

        Navigator.pushNamed(context, RoutePaths.EditRecords);

      } else if (drawerIndex == DrawerIndex.PrintedRecordEdit) {

        Navigator.pushNamed(context, RoutePaths.PrintedEditRecords);

      } else if (drawerIndex == DrawerIndex.DoctorVerify) {
        /*setState(() {
          screenView = RecordsView();
        });*/

        Navigator.pushNamed(context, RoutePaths.DoctorVerifyRecords);

      }else if (drawerIndex == DrawerIndex.RecordRecommend) {
        /*setState(() {
          screenView = RecordsView();
        });*/

        Navigator.pushNamed(context, RoutePaths.RecommendationRecords);

      }else if (drawerIndex == DrawerIndex.RecordForwarded) {

        Navigator.pushNamed(context, RoutePaths.ForwardedRecords);

      }else if (drawerIndex == DrawerIndex.ApprovedRecord) {

        Navigator.pushNamed(context, RoutePaths.ApprovedRecords);

      }else if (drawerIndex == DrawerIndex.Print) {

        Navigator.pushNamed(context, RoutePaths.IdCard);
        /*setState(() {
          screenView = FeedbackScreen();
        });*/
      }else if (drawerIndex == DrawerIndex.OfficeUser) {

        Navigator.pushNamed(context, RoutePaths.OfficeUser);
        /*setState(() {
          screenView = FeedbackScreen();
        });*/
      }else if (drawerIndex == DrawerIndex.OfficeContact) {

        Navigator.pushNamed(context, RoutePaths.OfficeContact);
        /*setState(() {
          screenView = FeedbackScreen();
        });*/
      }else if (drawerIndex == DrawerIndex.Download) {
        setState(() {
          //screenView = FeedbackScreen();
        });
      }else if (drawerIndex == DrawerIndex.Help) {
        /*setState(() {
          screenView = HelpScreen();
        });*/
      }else if (drawerIndex == DrawerIndex.pwdInfo) {

        Navigator.pushNamed(context, RoutePaths.pwdInfo);
        /*setState(() {
          screenView = FeedbackScreen();
        });*/
      } else {
        //do in your way......
      }
   // }
  }

}

