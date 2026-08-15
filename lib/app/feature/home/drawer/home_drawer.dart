import 'package:dis_mobile/app/helpers/accessible_messenger.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/app/helpers/static_fields.dart';
import 'package:dis_mobile/app/main/app_vm.dart';
// Only AppFonts/AppColors are wanted here; `AppTheme` deliberately keeps
// resolving to the class in theme/app_theme.dart, not the enum in constants/.
import 'package:dis_mobile/app/theme/theme.dart' show AppFonts;
import 'package:dis_mobile/app/provider/user_provider.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/app/theme/app_theme.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../helpers/connectivity.dart';

class HomeDrawer extends StatefulWidget {
  const HomeDrawer({Key? key, required this.screenIndex, required this.iconAnimationController, required this.callBackIndex}) : super(key: key);

  final AnimationController iconAnimationController;
  final DrawerIndex screenIndex;
  final Function(DrawerIndex) callBackIndex;

  @override
  _HomeDrawerState createState() => _HomeDrawerState();

}

class _HomeDrawerState extends State<HomeDrawer> {

  late List<DrawerList> drawerList=[];

  @override
  void initState() {
    super.initState();
  }

  void setDrawerListArray(String? userRole) {
   // print(userRole);
    if(userRole == null){
      // not log in user
    }else if(userRole == UserRole.USSO){
      getUSSOList();
    }else if(userRole == UserRole.SuperAdmin){
      getUserAdminList();
    }else if(userRole == UserRole.DOCTOR){
      getDoctorList();
    }else{
      getDEOList();
    }
  }


  @override
  Widget build(BuildContext context) {

    var userProvider = Provider.of<UserProvider>(context,listen: false);
    if(userProvider !=null && userProvider.user!=null && userProvider.user.roleName!=null && userProvider.user.roleName!.isNotEmpty){
      setDrawerListArray(userProvider.user.roleName);
    }else{
      setDrawerListArray(null);
    }

    //print(userProvider);
    //print('HomeDrawer ${userProvider.user.photo}');

    return Scaffold(
      backgroundColor: AppTheme.notWhite.withOpacity(0.5),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Container(
            //width: 200,
           padding: const EdgeInsets.only(top: 60.0),
            child: Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        height: 110,
                        width: 110,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: <BoxShadow>[
                            BoxShadow(color: AppTheme.grey.withOpacity(0.6), offset: const Offset(2.0, 4.0), blurRadius: 8),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(60.0)),
                          child: Image.network(
                              userProvider.user?.photo??'',
                            errorBuilder: (BuildContext context,Object exception, StackTrace? stackTrace) {
                              return Semantics(image: true, label: 'ছবি পাওয়া যায়নি', child: Image.asset(
                                "assets/images/inviteImage.png",
                                fit: BoxFit.contain,
                                width: 80,
                              )); //Icon(Icons.error);
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right:30),
                        child: TextButton( child: Text(
                            'View Profile',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.blueAccent,
                              fontSize: 12,
                            ),
                          ),
                          onPressed: ()=> Navigator.pushNamed(context,RoutePaths.UserProfile),
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 4),
                    child: Text(
                      /*userProvider.user.roleName == 'Doctor' ?'${userProvider.user.doctorNameEn}':*/'${userProvider.user.name}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey,
                        fontSize: 18,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: 4,
          ),
          Divider(
            height: 1,
            color: AppTheme.grey.withOpacity(0.6),
          ),
          Container(
            child: Expanded(
              child: ListView.builder(
                //shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(0.0),
                itemCount: drawerList.length,
                itemBuilder: (BuildContext context, int index) {
                  return inkwell(drawerList[index]);
                },
              ),
            ),
          ),
          Column(
            children: <Widget>[
              Divider(
                height: 1,
                color: AppTheme.grey.withOpacity(0.6),
              ),
              // Puts the high-contrast palette in reach of the person who needs
              // it, instead of requiring someone else to configure the device.
              Consumer<AppVM>(
                builder: (context, appVM, _) => SwitchListTile(
                  value: appVM.isHighContrast,
                  onChanged: (value) {
                    appVM.setHighContrast(value);
                    AccessibleMessenger.announce(
                      context,
                      value
                          ? 'উচ্চ কনট্রাস্ট চালু করা হয়েছে'
                          : 'উচ্চ কনট্রাস্ট বন্ধ করা হয়েছে',
                    );
                  },
                  secondary: const Icon(Icons.contrast),
                  title: Text(
                    'উচ্চ কনট্রাস্ট',
                    style: AppFonts.style(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.darkText,
                    ),
                  ),
                  subtitle: Text(
                    'লেখা আরও স্পষ্ট করে দেখুন',
                    style: AppFonts.style(
                      fontSize: AppFonts.captionSize,
                      color: AppTheme.darkText,
                    ),
                  ),
                ),
              ),
              Divider(
                height: 1,
                color: AppTheme.grey.withOpacity(0.6),
              ),
              ListTile(
                title: Text(
                  'Sign Out',
                  style: TextStyle(
                    fontFamily: AppTheme.fontName,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: AppTheme.darkText,
                  ),
                  textAlign: TextAlign.left,
                ),
                trailing: Icon(
                  Icons.power_settings_new,
                  color: Colors.red,
                ),
                onTap: () {

                  UserPreferences preferences = new UserPreferences();

                  preferences.getRememberUserCredential().then((value){
                    if(value!=null && value){
                      preferences.removeUserWithoutRememberUser();
                    }else{
                      preferences.removeUser();
                    }

                    User user =  Provider.of<UserProvider>(context,listen: false).user;
                    user.token = null;

                    Navigator.pushReplacementNamed(context, RoutePaths.Home);

                  });

                },
              ),
              SizedBox(
                height: MediaQuery.of(context).padding.bottom,
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget inkwell(DrawerList listData) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        splashColor: Colors.grey.withOpacity(0.1),
        highlightColor: Colors.transparent,
        onTap: () async {
          //print('inkwell ${listData.index}');
          if(listData.index == DrawerIndex.HOME) {
            navigationtoScreen(listData.index);
          }else{
            bool value = await Connectivity.internetConnectivity();
            if(value) {
              navigationtoScreen(listData.index);
            }else{
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        },
        child: Stack(
          children: <Widget>[
            Container(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 6.0,
                    height: 46.0,
                    // decoration: BoxDecoration(
                    //   color: widget.screenIndex == listData.index
                    //       ? Colors.blue
                    //       : Colors.transparent,
                    //   borderRadius: new BorderRadius.only(
                    //     topLeft: Radius.circular(0),
                    //     topRight: Radius.circular(16),
                    //     bottomLeft: Radius.circular(0),
                    //     bottomRight: Radius.circular(16),
                    //   ),
                    // ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(4.0),
                  ),
                  listData.isAssetsImage
                      ? Container(
                          width: 24,
                          height: 24,
                          child: Image.asset(listData.imageName, color: widget.screenIndex == listData.index ? Colors.blue : AppTheme.nearlyBlack),
                        )
                      : Icon(listData.icon!.icon, color: widget.screenIndex == listData.index ? Colors.blue : AppTheme.nearlyBlack),
                  const Padding(
                    padding: EdgeInsets.all(4.0),
                  ),
                  Text(
                    listData.labelName,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: widget.screenIndex == listData.index ? Colors.blue : AppTheme.nearlyBlack,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),
            widget.screenIndex == listData.index
                ? AnimatedBuilder(
                    animation: widget.iconAnimationController,
                    builder: (BuildContext context, Widget? child) {
                      return Transform(
                        transform: Matrix4.translationValues(
                            (MediaQuery.of(context).size.width * 0.75 - 64) * (1.0 - widget.iconAnimationController.value - 1.0), 0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsets.only(top: 8, bottom: 8),
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.75 - 64,
                            height: 46,
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.2),
                              borderRadius: new BorderRadius.only(
                                topLeft: Radius.circular(0),
                                topRight: Radius.circular(28),
                                bottomLeft: Radius.circular(0),
                                bottomRight: Radius.circular(28),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  )
                : const SizedBox()
          ],
        ),
      ),
    );
  }

  Future<void> navigationtoScreen(DrawerIndex indexScreen) async {
    widget.callBackIndex(indexScreen);
  }

  void getDEOList() {

    drawerList = <DrawerList>[
      DrawerList(
        index: DrawerIndex.HOME,
        labelName: 'হোম',
        icon: Icon(Icons.home),
      ),
      DrawerList(
        index: DrawerIndex.NewAdd,
        labelName: 'নতুন নিবন্ধন',
        icon: Icon(Icons.accessible_forward),
        /*isAssetsImage: true,
        imageName: 'assets/images/supportIcon.png',*/
      ),
      /*
      DrawerList(
        index: DrawerIndex.DoctorVerify,
        labelName: 'ডাক্তার এর যাচাই',
        isAssetsImage: true,
        imageName: 'assets/images/doctor.png'
      ),*/
      DrawerList(
        index: DrawerIndex.ApprovedRecord,
        labelName: 'অনুমোদিত রেকর্ড',
        isAssetsImage: true,
        imageName: 'assets/images/approved.png',
      ),
     /* DrawerList(
          index: DrawerIndex.Print,
          labelName: 'প্রিন্টকৃত আইডির পরিমান',
          isAssetsImage: true,
          imageName: 'assets/images/id_card.png'
      ),*/
      DrawerList(
        index: DrawerIndex.pwdInfo,
        labelName: 'PWD যাচাই',
        icon: Icon(Icons.home),
      ),
    ];
  }

  void getDoctorList() {

    drawerList = <DrawerList>[
      DrawerList(
        index: DrawerIndex.HOME,
        labelName: 'হোম',
        icon: Icon(Icons.home),
      ),

     /* DrawerList(
        index: DrawerIndex.NewAdd,
        labelName: 'নতুন নিবন্ধন',
        icon: Icon(Icons.accessible_forward),
        *//*isAssetsImage: true,
        imageName: 'assets/images/supportIcon.png',*//*
      ),*/

      DrawerList(
        index: DrawerIndex.DoctorVerify,
        labelName: 'ডাক্তার এর যাচাই',
        isAssetsImage: true,
        imageName: 'assets/images/doctor.png'
      ),
      /*
      DrawerList(
        index: DrawerIndex.ApprovedRecord,
        labelName: 'অনুমোদিত রেকর্ড',
        isAssetsImage: true,
        imageName: 'assets/images/approved.png',
      ),
      DrawerList(
          index: DrawerIndex.Print,
          labelName: 'প্রিন্টকৃত আইডির পরিমান',
          isAssetsImage: true,
          imageName: 'assets/images/id_card.png'
      ),*/
      DrawerList(
        index: DrawerIndex.pwdInfo,
        labelName: 'প্রতিবন্ধী ব্যক্তির তথ্য যাচাই',
        isAssetsImage: false,
        icon: Icon(Icons.accessible_forward),
      ),
    ];
  }

  void getUSSOList() {
    drawerList = <DrawerList>[
      DrawerList(
        index: DrawerIndex.HOME,
        labelName: 'হোম',
        icon: Icon(Icons.home),
      ),

      DrawerList(
        index: DrawerIndex.NewAdd,
        labelName: 'নতুন নিবন্ধন',
        icon: Icon(Icons.accessible_forward),
        /*isAssetsImage: true,
        imageName: 'assets/images/supportIcon.png',*/
      ),
      DrawerList(
          index: DrawerIndex.RecordRecommend,
          labelName: 'রেকর্ড অনুমোদন',
          isAssetsImage: true,
          imageName: 'assets/images/recommend.png'
      ),
      DrawerList(
          index: DrawerIndex.RecordForwarded,
          labelName: 'অনলাইন আবেদন',
          isAssetsImage: true,
          imageName: 'assets/images/forward.png'
      ),
      /*
      DrawerList(
          index: DrawerIndex.DoctorVerify,
          labelName: 'ডাক্তার এর যাচাই',
          isAssetsImage: true,
          imageName: 'assets/images/doctor.png'
      ),*/
      /*DrawerList(
        index: DrawerIndex.Edit,
        labelName: 'রেকর্ড এডিট',
        icon: Icon(Icons.edit),
        *//*isAssetsImage: true,
        imageName: 'assets/images/supportIcon.png',*//*
      ),*/
      DrawerList(
        index: DrawerIndex.ApprovedRecord,
        labelName: 'অনুমোদিত রেকর্ড',
        isAssetsImage: true,
        imageName: 'assets/images/approved.png',
      ),
   /*   DrawerList(
        index: DrawerIndex.Print,
        labelName: 'প্রিন্টকৃত আইডির পরিমান',
        isAssetsImage: true,
        imageName: 'assets/images/id_card.png'
      ),*/
      /*DrawerList(
        index: DrawerIndex.PrintedRecordEdit,
        labelName: 'প্রিন্টকৃত রেকর্ড এডিট',
        icon: Icon(Icons.edit),
        *//*isAssetsImage: true,
        imageName: 'assets/images/supportIcon.png',*//*
      ),*/
      DrawerList(
        index: DrawerIndex.pwdInfo,
        labelName: 'PWD যাচাই',
        icon: Icon(Icons.home),
      ),

      DrawerList(
        index: DrawerIndex.OfficeContact,
        labelName: 'অফিস কন্টাক্ট',
        isAssetsImage: false,
        icon: Icon(Icons.person),
        //imageName: 'assets/fitness_app/tab_4.png'
      ),
    ];
  }

  void getUserAdminList() {
    drawerList = <DrawerList>[
      DrawerList(
        index: DrawerIndex.HOME,
        labelName: 'হোম',
        icon: Icon(Icons.home),
      ),
      DrawerList(
          index: DrawerIndex.RecordRecommend,
          labelName: 'রেকর্ড অনুমোদন',
          isAssetsImage: true,
          imageName: 'assets/images/recommend.png'
      ),
      DrawerList(
          index: DrawerIndex.RecordForwarded,
          labelName: 'অনলাইন আবেদন',
          isAssetsImage: true,
          imageName: 'assets/images/forward.png'
      ),
      DrawerList(
        index: DrawerIndex.ApprovedRecord,
        labelName: 'অনুমোদিত রেকর্ড',
        isAssetsImage: true,
        imageName: 'assets/images/approved.png',
      ),
      /*DrawerList(
          index: DrawerIndex.Print,
          labelName: 'প্রিন্টকৃত আইডির পরিমান',
          isAssetsImage: true,
          imageName: 'assets/images/id_card.png'
      ),*/
      DrawerList(
          index: DrawerIndex.OfficeUser,
          labelName: 'অফিস ইউজার',
          isAssetsImage: false,
          icon: Icon(Icons.person),
          //imageName: 'assets/fitness_app/tab_4.png'
      ),
      DrawerList(
        index: DrawerIndex.OfficeContact,
        labelName: 'যোগাযোগ',
        isAssetsImage: false,
        icon: Icon(Icons.person),
        //imageName: 'assets/fitness_app/tab_4.png'
      ),
      DrawerList(
        index: DrawerIndex.pwdInfo,
        labelName: 'প্রতিবন্ধী ব্যক্তির তথ্য যাচাই',
        icon: Icon(Icons.home),
      ),
    ];
  }

}

enum DrawerIndex {
  HOME,
  NewAdd,
  Edit,
  PrintedRecordEdit,
  Help,
  DoctorVerify,
  RecordRecommend,
  RecordForwarded,
  ApprovedRecord,
  Print,
  OfficeUser,
  Download,
  Testing,
  pwdInfo,
  OfficeContact
}

class DrawerList {
  DrawerList({
    this.isAssetsImage = false,
    this.labelName = '',
    this.icon,
    required this.index,
    this.imageName = '',
  });

  String labelName;
  Icon? icon;
  bool isAssetsImage;
  String imageName;
  DrawerIndex index;
}
