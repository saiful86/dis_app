import 'dart:io';
import 'package:dis_mobile/app/constants/app_theme.dart';
import 'package:dis_mobile/app/constants/home_theme.dart';
import 'package:dis_mobile/app/feature/approvedpwddata/records/records_view.dart';
import 'package:dis_mobile/app/feature/doctorverify/records/records_view.dart';
import 'package:dis_mobile/app/feature/forward/records/records_view.dart';
import 'package:dis_mobile/app/feature/idcardprint/idcard_print_view.dart';
import 'package:dis_mobile/app/feature/recordrecommend/records/records_view.dart';
import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/app/helpers/static_fields.dart';
import 'package:dis_mobile/app/provider/user_provider.dart';
import 'package:dis_mobile/app/widgets/home/ui_view/workout_view.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/domain/usecase/app_update_info.dart';
import 'package:dis_mobile/domain/usecase/home_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_redirect/store_redirect.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../helpers/network_service.dart';
import '../../../main/app.dart';
import '../../../routes/route_paths.dart';
import '../../../theme/theme.dart';
import 'dart:developer' as developer;

class AuthHomeDetailsScreen extends StatefulWidget {
  const AuthHomeDetailsScreen({Key? key}) : super(key: key);

  @override
  _AuthHomeDetailsScreenState createState() => _AuthHomeDetailsScreenState();
}

class _AuthHomeDetailsScreenState extends State<AuthHomeDetailsScreen> with TickerProviderStateMixin,RouteAware {

  List<HomeItem> homeList = [];
  late AnimationController animationController;
  bool isUpdateApiCalled = false;
  late User user;
  late UserPreferences preferences;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);

    preferences = new UserPreferences();

    _intData();
  }

  _intData() async {

    getUserDataAndHomeListData();

    preferences.getUser().then((user) {
      this.user = user!;
      getUserDashboardData();

      int? totalWaitingRecords = user!.roleName == UserRole.DEO ?user.waitingForDoctorVerify:user.waitingForApproved;
      int totalIDCards = user?.totalIdCards??0;
      int approvedRecords = user?.approvedRecords??0;
      int onlineApplications = user?.onlineApplications??0;

      if(user.roleName == UserRole.USSO) {
        setHomeCardListForSSO(totalWaitingRecords??0, approvedRecords,totalIDCards,onlineApplications);
      }else if(user.roleName == UserRole.SuperAdmin){
        //setHomeCardListForSuperAdmin(totalWaitingRecords??0, approvedRecords,totalIDCards,onlineApplications);
        setHomeCardListForDeo(totalWaitingRecords??0, approvedRecords, totalIDCards);
      }else{
        setHomeCardListForDeo(totalWaitingRecords??0, approvedRecords, totalIDCards);
      }
    });

  }

  getUserDataAndHomeListData() async {

    preferences.getUser().then((user) async {
        if(user!=null && user.token!=null){
          user.isLoggedInUser = true;
        }else{
          user?.isLoggedInUser = false;
        }
        this.user = user!;

      //print("hasListForVarification ${user.hasListForVarification}");
      if(user.hasListForVarification??false) {
        bool? status = await _dialogBuilder(context);
        if(status == true) {
          Navigator.pushNamed(context, RoutePaths.DoctorVerifyRecords);
        }
       // RecordsView
      }
       // getUserDashboardData();
    });
  }

  Future<bool?> _dialogBuilder(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('ডিআইএস মোবাইল অ্যাপ্লিকেশন এ আপনাকে স্বাগতম',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: Colors.blue),),
          content: const Text(
            'ভেরিফিকেশনের জন্য অপেক্ষমান তালিকা দেখুন ।',style: TextStyle(fontSize: 15),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(textStyle: Theme.of(context).textTheme.labelLarge,
                  backgroundColor: AppColors.blue,
                foregroundColor: Colors.white, // Text color
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7), // Rectangle shape (no border radius)
                ),
              ),
              child: const Text('পরে',style: TextStyle(
                color: AppColors.white,
                fontSize: 22,
                fontWeight: FontWeight.w600,
                fontStyle: FontStyle.normal,
              )),
              onPressed: () {
                Navigator.of(context).pop(false);
              },
            ),
            TextButton(
              style: TextButton.styleFrom(textStyle: Theme.of(context).textTheme.labelLarge,
                backgroundColor: AppColors.blue,
                foregroundColor: Colors.white, // Text color
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7), // Rectangle shape (no border radius)
                ),
              ),
              child: const Text('ওকে',style: TextStyle(
                color: AppColors.white,
                fontSize: 22,
                fontWeight: FontWeight.w600,
                fontStyle: FontStyle.normal,
              )),
              onPressed: () {
                Navigator.of(context).pop(true);
              },
            ),
          ],
        );
      },
    );
  }

  setHomeCardListForDeo(int? waitingDoctorVerify, int? approvedRecords, int? totalIdCards){

    homeList =  [
      HomeItem(
          imagePath: 'assets/images/doctor.png',
          navigateScreen:RecordsView(),
          count: waitingDoctorVerify??0,
          text:'ডাক্তারের যাচাইয়ের জন্য অপেক্ষমাণ',
          cardBgColor: '#FFECE7',
          cardBorderColor: '#FFFDAE9A'
      ),
    /*  HomeItem(
        imagePath: 'assets/images/new_reg.png',
        navigateScreen: IntroDataView(),
        text: 'নতুন নিবন্ধন',
        count: 0,
        cardBgColor: '#DCE4EA',
        cardBorderColor: '#FF80BFEC'
      ),
      HomeItem(
        imagePath: 'assets/images/approved.png',
        navigateScreen: ApprovedRecordsView(),
        text: 'অনুমোদিত রেকর্ড',
        count: approvedRecords??0,
        cardBgColor: '#E6F7EF',
        cardBorderColor: '#FF90F6C5'
      ),
      HomeItem(
        imagePath: 'assets/images/id_card.png',
        navigateScreen: IDCardPrintView(),
        text: 'প্রিন্টকৃত আইডির পরিমান',
        count: totalIdCards??0,
        cardBgColor: '#FFF0C0FA',
        cardBorderColor: '#FFEA9AFA'
      ),*/
    ];
  }

  setHomeCardListForSuperAdmin(int? waitingApproval, int? approvedRecords, int? totalIdCards,int? onlineApplication){
    homeList =  [
      HomeItem(
          imagePath: 'assets/images/recommend.png',
          navigateScreen:RRecordsView(),
          count: waitingApproval??0,
          text:'রেকর্ড অনুমোদনের জন্য অপেক্ষমাণ',
          cardBgColor: '#FFECE7',
          cardBorderColor: '#FFFDAE9A'
      ),
      HomeItem(
        imagePath: 'assets/images/forward.png',
        navigateScreen: FRecordsView(),
        text: 'অনলাইন আবেদন',
        count: onlineApplication??0,
        cardBgColor: '#DCE4EA',
        cardBorderColor: '#FF80BFEC'
      ),
      HomeItem(
        imagePath: 'assets/images/approved.png',
        navigateScreen: ApprovedRecordsView(),
        text: 'অনুমোদিত রেকর্ড',
        count: approvedRecords??0,
        cardBgColor: '#E6F7EF',
        cardBorderColor: '#FF90F6C5'
      ),
      HomeItem(
        imagePath: 'assets/images/id_card.png',
        navigateScreen: IDCardPrintView(),
        text: 'প্রিন্টকৃত আইডির পরিমান',
        count: totalIdCards??0,
        cardBgColor: '#8AADB4F6',
        cardBorderColor: '#8A5867F6'
      )
    ];
  }

  setHomeCardListForSSO(int? waitingApproval, int? approvedRecords, int? totalIdCards,int? onlineApplication){
    homeList =  [
      HomeItem(
          imagePath: 'assets/images/recommend.png',
          navigateScreen:RRecordsView(),
          count: waitingApproval??0,
          text:'রেকর্ড অনুমোদনের জন্য অপেক্ষমাণ',
          cardBgColor: '#FFECE7',
          cardBorderColor: '#FFFDAE9A'
      ),
      HomeItem(
        imagePath: 'assets/images/forward.png',
        navigateScreen: FRecordsView(),
        text: 'অনলাইন আবেদন',
        count: onlineApplication??0,
        cardBgColor: '#DCE4EA',
        cardBorderColor: '#FF80BFEC'

      ),
      HomeItem(
        imagePath: 'assets/images/approved.png',
        navigateScreen: ApprovedRecordsView(),
        text: 'অনুমোদিত রেকর্ড',
        count: approvedRecords??0,
        cardBgColor: '#E6F7EF',
        cardBorderColor: '#FF90F6C5'
      ),
     /* HomeItem(
        imagePath: 'assets/images/edit.png',
        navigateScreen: EditRecordsView(),
        text: 'রেকর্ড এডিট',
        count: 0,
        cardBgColor: '#FFF0C0FA',
        cardBorderColor: '#FFEA9AFA'
      ),*/
      HomeItem(
        imagePath: 'assets/images/id_card.png',
        navigateScreen: IDCardPrintView(),
        text: 'প্রিন্টকৃত আইডির পরিমান',
        count: totalIdCards??0,
        cardBgColor: '#8AADB4F6',
        cardBorderColor: '#8A5867F6'
      ),
     /* HomeItem(
        imagePath: 'assets/images/edit.png',
        navigateScreen: PrintedEditRecordsView(),
        text: 'প্রিন্টকৃত রেকর্ড এডিট',
        count: 0,
        cardBgColor: '#FFFDF6B4',
        cardBorderColor: '#FFF6EC8B'
      ),*/
    ];
  }

  Future<bool> getData() async {
    print('AuthHomeDetailsScreen call getData');
    //await Future<dynamic>.delayed(const Duration(milliseconds: 0));
    return true;
  }

  Future<bool> getUserDashboardData() async {

    //bool connect = await Connectivity.internetConnectivity();
    bool connectivity = await NetworkService.hasInternetConnection();
    if(!connectivity)
      return false;

   /* developer.log(
        'log me',
        name: 'my.app.category',
        error: getRequestDataToJson().toString()
    );*/

    HomeDataUseCase homeDataUseCase = Provider.of<HomeDataUseCase>(context,listen: false);
    homeDataUseCase.execute(params:getRequestDataToJson()).then((event) {

      if(event.data!=null){

        int? doctorVerify = event.data?.waitingForDoctorVerify!=null?event.data?.waitingForDoctorVerify:0;
        int? approval = event.data?.waitingForApproved!=null?event.data?.waitingForApproved:0;
        int? completedRegistration = event.data?.approvedRecords!=null?event.data?.approvedRecords:0;
        int? idCards = event.data?.totalIdCards!=null?event.data?.totalIdCards:0;
        int? onlineRegistration = event.data?.onlineApplications!=null?event.data?.onlineApplications:0;

        preferences.setUserDashboardData(doctorVerify,approval,completedRegistration,idCards,onlineRegistration);

        user.waitingForDoctorVerify = doctorVerify;
        user.waitingForApproved = approval;
        user.approvedRecords = completedRegistration;
        user.totalIdCards = idCards;
        user.onlineApplications = onlineRegistration;

        Provider.of<UserProvider>(context,listen: false).setUser(user);

        setState(() {
          if(user.roleName == UserRole.USSO) {
            setHomeCardListForSSO(approval, completedRegistration,idCards,onlineRegistration);
          }else if(user.roleName == UserRole.SuperAdmin){
            setHomeCardListForSuperAdmin(approval, completedRegistration,idCards,onlineRegistration);
          }else{
            setHomeCardListForDeo(doctorVerify, completedRegistration, idCards);
          }
        });

      }

    }).catchError((e) {
      print(e);
    });

    return true;
  }

  Map<String, dynamic> getRequestDataToJson() {

    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserName'] = user.userName;
    data['Id'] = user.id;
    data['RoleId'] = user.roleId;
    data['DivisionCode'] = user.divisionCode;
    data['DistrictCode'] = user.districtCode;
    data['McuCode'] = user.mcuCode;
    data['McuType'] = "";
    data['UcdNo'] = user.ucdNo;

    return data;

  }

  @override
  void didPopNext() {
    // Called when coming back to this screen
    print("Call didPopNext, Returned to Screen AuthHomeDetailsScreen!");
    getUserDashboardData();
    //setState(() {}); // refresh UI
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  void dispose() {
    animationController.dispose();
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    //final screenWidth = MediaQuery.of(context).size.width/2;
   // print('screenWidth $screenWidth');
   // checkAppUpdate();

    print('AuthHomeDetailsScreen call build');

    return Scaffold(
      backgroundColor: HomeTheme.white,
      body: FutureBuilder<bool>(
        future: getData(),
        builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
          if (!snapshot.hasData) {
            return const SizedBox();
          } else {
            return Padding(
              padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  appBar(),
                  Expanded(
                    child: FutureBuilder<bool>(
                      future: getData(),
                      builder:
                          (BuildContext context, AsyncSnapshot<bool> snapshot) {
                        if (!snapshot.hasData) {
                          return const SizedBox();
                        } else {
                          return GridView(
                            padding: const EdgeInsets.only(
                                top: 10, left: 8, right: 8),
                            physics: const BouncingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            children: List<Widget>.generate(
                              homeList.length,
                              (int index) {
                                final int count = homeList.length;
                                final Animation<double> animation =
                                    Tween<double>(begin: 0.0, end: 1.0).animate(
                                  CurvedAnimation(
                                    parent: animationController,
                                    curve: Interval((1 / count) * index, 1.0,
                                        curve: Curves.fastOutSlowIn),
                                  ),
                                );
                                animationController.forward();
                                return HomeListView (
                                  animation: animation,
                                  animationController: animationController,
                                  data: homeList[index],
                                  callBack: () async {
                                    bool value = await Connectivity.internetConnectivity();
                                    if(value) {
                                      Navigator.push<dynamic>(
                                        context,
                                        MaterialPageRoute<dynamic>(
                                          builder: (BuildContext context) =>
                                          homeList[index].navigateScreen,
                                        ),
                                      );
                                    }else{
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                );
                              },
                            ),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 5.0,
                              crossAxisSpacing: 5.0,
                              childAspectRatio: .94,
                            ),

                          );
                        }
                      },
                    ),
                  ),
                  //Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0,bottom: 5.0),
                    child: Container(
                      alignment: Alignment.bottomRight,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap:(){_launchURL('http://dss.gov.bd/');},
                            child: Text('©সমাজসেবা অধিদফতর  | সমাজকল্যাণ মন্ত্রণালয়',
                              style: TextStyle(fontSize: 15,color: Colors.blue,fontWeight: FontWeight.normal,fontStyle: FontStyle.italic),),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 10.0),
                                child: Text('Version ${Constants.AppVersionName}',
                                  style: TextStyle(
                                    fontFamily: HomeTheme.fontName,
                                    fontWeight: FontWeight.w300,
                                    fontSize: 12,
                                    letterSpacing: -0.2,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap:(){_launchURL('https://www.4beatsolutions.com/');},
                                child: Text('Developed by 4Beasts Solutions',
                                  style: TextStyle(fontSize: 15,color: Colors.blue,fontWeight: FontWeight.normal,fontStyle: FontStyle.italic),),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            );
          }
        },
      ),
    );

  }

  Widget appBar() {
    return Container(
      color: Colors.blue.withOpacity(0.2),
      child: SizedBox(
        height: AppBar().preferredSize.height +10,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 8, left: 8),
              child: Container(
                width: AppBar().preferredSize.height - 8,
                height: AppBar().preferredSize.height - 8,
              ),
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                   'স্বাগতম, ${user.ucdName??""}',
                    style: TextStyle(
                      fontSize: 20,
                      color: Color(0xFF007bff),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool?> checkAppUpdate() async {

    print("AppUpdateInfo checkAppUpdate 527 ");

    if(!isUpdateApiCalled) {

      isUpdateApiCalled = true;
      //bool connect = await Connectivity.internetConnectivity();
      bool connectivity = await NetworkService.hasInternetConnection();
      if(!connectivity)
        return false;

      AppUpdateInfoUseCase appDataUseCase = Provider.of<AppUpdateInfoUseCase>(context,listen: false);
      appDataUseCase.execute().then((event) {

        if(event.data!=null && event.data!.versionCode > Constants.AppVersionCode){

          //print("AppUpdateInfo ${event.data.versionName}");
          //print("AppUpdateInfo ${event.data.isSoftUpdate}");

          _showMyDialog(event.data!.isSoftUpdate).then((yes) {
            if(yes) {
              StoreRedirect.redirect(androidAppId: "bd.gov.dis.dis_mobile",
                  iOSAppId: "585027354");
            }else{
              if(!event.data!.isSoftUpdate){
                exit(0);
              }
            }
          });
        }

      }).catchError((e) {
        print(e);
      });

    }
  }

  Future<dynamic> _showMyDialog(bool isSoftUpdate) async {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) => AlertDialog(
            title: Text('New Update available'),
            content: Text('Would you like to update now?'),
            actions: [
              TextButton(
                  onPressed: (){
                      Navigator.of(context).pop(false);
                  },
                  child: Text(isSoftUpdate?'Later':"Exit")),
              TextButton(
                  onPressed: (){
                    Navigator.of(context).pop(true);
                  },
                  child: Text(isSoftUpdate?'Update':"Must Update")),
            ],
          ));
  }

  _launchURL(String url) async {
    //const url = 'https://flutter.io';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

}

class HomeListView extends StatelessWidget {

  const HomeListView(
      {Key? key,
      this.data,
        this.callBack,
      required this.animationController,
      required this.animation})
      : super(key: key);

  final HomeItem? data;
  final VoidCallback? callBack;
  final AnimationController animationController;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      builder: (BuildContext context, Widget? child) {
        return FadeTransition(
          opacity: animation,
          child: Transform(
            transform: Matrix4.translationValues(
                0.0, 50 * (1.0 - animation.value), 0.0),
            child: AspectRatio(
              aspectRatio: 1.5,
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(4.0)),
                child: Stack(
                  alignment: AlignmentDirectional.center,
                  children: <Widget>[
                    WorkoutView(
                      data: data,
                      animation: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
                          parent: animationController,
                          curve:
                          Interval((1 / 5) * 2, 1.0, curve: Curves.fastOutSlowIn))),
                      animationController: animationController,
                    ),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        splashColor: Colors.grey.withOpacity(0.2),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(4.0)),
                        onTap: () {
                          if(callBack !=null){
                            callBack!();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class HomeItem {

  final Widget navigateScreen;
  final String imagePath;
  final int count;
  final String text;
  final String cardBgColor;
  final String cardBorderColor;

  HomeItem({
    required this.navigateScreen,
    this.imagePath = '',
    required this.count,
    required this.text,
    required this.cardBgColor,
    required this.cardBorderColor
  });

}
