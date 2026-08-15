import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/constants/home_theme.dart';
import 'package:dis_mobile/app/feature/home/bottom_navigation_view/bottom_bar_view.dart';
import 'package:dis_mobile/app/feature/home/notlogedin/home_vm.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/app/widgets/home/accessible_table.dart';
import 'package:dis_mobile/app/widgets/home/halnagat_protibedon_list_view.dart';
import 'package:dis_mobile/app/widgets/home/home_screen.dart';
import 'package:dis_mobile/app/widgets/home/models/tabIcon_data.dart';
import 'package:dis_mobile/app/widgets/home/ui_view/dis_info_view.dart';
import 'package:dis_mobile/app/widgets/home/ui_view/notice_board_view.dart';
import 'package:dis_mobile/app/widgets/home/ui_view/title_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../constants/app_theme.dart';
import '../../../helpers/connectivity.dart';
import '../../../widgets/home/halnagat_protibedon_detail_list_view.dart';

class HomeMobileView extends BasePageViewWidget<HomeVM> {

  List<TabIconData> tabIconsList = TabIconData.tabIconsList;

  final AnimationController animationController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController scrollController = ScrollController();

  double topBarOpacity = 0.0;

  bool firstTime = true;

  late Animation<double> topBarAnimation;
  List<Widget> listViews = <Widget>[];

  HomeMobileView(this.animationController);

  Widget tabBody = Container(
    color: HomeTheme.background,
  );

  Future<void> _launchUrl(String url) async {
    if(await canLaunch(url)){
      await launch(url);
    }else {
      throw 'Could not launch $url';
    }
  }


  @override
  Widget build(BuildContext context, HomeVM model) {

    if(firstTime) {
      tabBody = HomeScreen(
        animationController: animationController!, disStatus: model.disStatus,);

      topBarAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
              parent: animationController,
              curve: Interval(0, 0.5, curve: Curves.fastOutSlowIn)));

      addAllListData(model);

      firstTime = false;
    }

    return Container(
      color: HomeTheme.background,
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.transparent,
        drawer: Drawer(
          backgroundColor: HexColor('#f3f6f4'),
          child: ListView(
            children: <Widget>[
              UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),
                currentAccountPicture: Container(
                  //padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.white,          // Background color
                      shape: BoxShape.rectangle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          spreadRadius: 2,
                          offset: Offset(0, 5),
                        ),
                      ],// Makes the container circular
                    ),
                    child: Semantics( sortKey: OrdinalSortKey(1), label:"লোগো - সমাজসেবা অধিদফতর", child: Image.asset('assets/images/social_service.png'))),
                accountName: Semantics(sortKey: OrdinalSortKey(2), child: Text("প্রতিবন্ধিতা তথ্য সিস্টেম")),
                accountEmail: Semantics(sortKey: OrdinalSortKey(3),child: Text("@সমাজসেবা অধিদফতর")),
              ),
              
              ListTile(
                title: Text("প্রতিবন্ধী ব্যক্তির তথ্য যাচাই"),
                leading: Icon(Icons.book_online),
                trailing: Icon(Icons.arrow_forward),
                onTap:() async {
                  bool value = await Connectivity.internetConnectivity();
                  if(value) {
                    Navigator.pushNamed(context, RoutePaths.pwdInfo);
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
              ),

              ListTile(
                title: Text("অনলাইন আবেদন (ওয়েবসাইট)"),
                leading: Icon(Icons.book_online),
                trailing: Icon(Icons.arrow_forward),
                onTap:() async {
                  bool value = await Connectivity.internetConnectivity();
                  if(value) {
                    _launchUrl('https://www.dis.gov.bd/SurveyForm/OnlineApplication');
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
              ),
              ExpansionTile(
                title: Text("আইন-বিধি-নীতিমালা"),
                leading: Icon(Icons.rule_folder_outlined), //add icon
                childrenPadding: EdgeInsets.only(left:60), //children padding
                children: [
                  ListTile(
                    title: Text("প্রতিবন্ধী ব্যক্তির অধিকার ও সুরক্ষা আইন, ২০১৩"),
                    trailing: Icon(Icons.arrow_forward),
                    onTap:() async {
                      bool value = await Connectivity.internetConnectivity();
                      if(value) {
                       /* _launchUrl('https://www.dis.gov.bd/Documents/DisForm/protibondhibektirodhikarosurokkahaiyn.pdf');*/
                        _launchUrl('http://43.229.15.162/documents/legaldocs/DisabilityAct.html');
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                  ListTile(
                    title: Text("প্রতিবন্ধী ব্যক্তির অধিকার ও সুরক্ষা বিধিমালা, ২০১৫"),
                    trailing: Icon(Icons.arrow_forward),
                    onTap:() async {
                      bool value = await Connectivity.internetConnectivity();
                      if(value) {
                       /* _launchUrl('https://www.dis.gov.bd/Documents/DisForm/%E0%A6%AC%E0%A6%BF%E0%A6%A7%E0%A6%BF%E0%A6%AE%E0%A6%BE%E0%A6%B2%E0%A6%BE.pdf');*/
                        _launchUrl('http://43.229.15.162/documents/legaldocs/LawBidiMala.html');
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }

                    },
                  ),
                  ListTile(
                    title: Text("প্রতিবন্ধী ব্যক্তির তথ্য-উপাত্ত ব্যবহার নীতিমালা, ২০২১"),
                    trailing: Icon(Icons.arrow_forward),
                    onTap:() async{
                      bool value = await Connectivity.internetConnectivity();
                      if(value) {
                        _launchUrl('https://www.dis.gov.bd/Documents/DisForm/%E0%A6%AA%E0%A7%8D%E0%A6%B0%E0%A6%A4%E0%A6%BF%E0%A6%AC%E0%A6%A8%E0%A7%8D%E0%A6%A7%E0%A7%80-%E0%A6%AC%E0%A7%8D%E0%A6%AF%E0%A6%95%E0%A7%8D%E0%A6%A4%E0%A6%BF%E0%A6%B0-%E0%A6%A4%E0%A6%A5%E0%A7%8D%E0%A6%AF-%E0%A6%89%E0%A6%AA%E0%A6%BE%E0%A6%A4%E0%A7%8D%E0%A6%A4-%E0%A6%AC%E0%A7%8D%E0%A6%AF%E0%A6%AC%E0%A6%B9%E0%A6%BE%E0%A6%B0-%E0%A6%A8%E0%A7%80%E0%A6%A4%E0%A6%BF%E0%A6%AE%E0%A6%BE%E0%A6%B2%E0%A6%BE-%E0%A7%A8%E0%A7%A6%E0%A7%A8%E0%A7%A7.pdf');
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }

                    },
                  ),
                ],
              ),

              ExpansionTile (
                title: Text("ফর্ম"),
                leading: Icon(Icons.file_copy), //add icon
                childrenPadding: EdgeInsets.only(left:60), //children padding
                children: [
                  ListTile(
                    title: Text("নিবন্ধন/প্রতিবন্ধিতা শনাক্তকরণ ফর্ম"),
                    trailing: Icon(Icons.arrow_forward),
                    onTap:() async {
                      bool value = await Connectivity.internetConnectivity();
                      if(value) {
                        _launchUrl('https://www.dis.gov.bd/Documents/DisForm/Disability%20Form.pdf');
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),

              ExpansionTile(
                title: Text("যোগাযোগ"),
                leading: Icon(Icons.book_online), //add icon
                childrenPadding: EdgeInsets.only(left:60), //children padding
                children: [
                  ListTile(
                    title: Text("সমাজসেবা অফিস"),
                    trailing: Icon(Icons.arrow_forward),
                    onTap:() async {
                      bool value = await Connectivity.internetConnectivity();
                      if(value) {
                        Navigator.pushNamed(context, RoutePaths.OfficeContact);
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }

                    },
                  ),
                  ListTile(
                    title: Text("সদর দপ্তর"),
                    trailing: Icon(Icons.arrow_forward),
                    onTap:() async {
                      bool value = await Connectivity.internetConnectivity();
                      if(value) {
                        _launchUrl('https://www.dis.gov.bd/Home/Contact');
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                  ListTile(
                    title: Text("সমাজকল্যাণ মন্ত্রণালয়"),
                    trailing: Icon(Icons.arrow_forward),
                    onTap:() async{
                      bool value = await Connectivity.internetConnectivity();
                      if(value) {
                        _launchUrl('https://msw.gov.bd/site/page/398de3d0-518c-4777-a36a-fff92a789888/%E0%A6%AF%E0%A7%8B%E0%A6%97%E0%A6%BE%E0%A6%AF%E0%A7%8B%E0%A6%97-%E0%A6%A0%E0%A6%BF%E0%A6%95%E0%A6%BE%E0%A6%A8%E0%A6%BE');
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
              SizedBox(height: 85,)
            ],
          ),
        ),
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              getAppBarUI(context),
              Expanded(child: getMainListViewUI(context)),
              bottomBar(context)
            ],
          ),
        ),
      ),
    );
  }

  Widget getAppBarUI(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.only(
          left: 8.0,
          right: 8.0,
          top: 8.0,
          bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          InkWell(
            onTap: () {
              print(" Click Menu Icon ");
              //Scaffold.of(context).openDrawer();
              _scaffoldKey.currentState!.openDrawer();
              },
            child: Padding(
                padding: const EdgeInsets.only(left: 8.0,right: 10.0),
                child: Semantics( label:"Navigation Menu", child: Icon(Icons.menu_rounded))
            ),

          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  sortKey: OrdinalSortKey(1),
                  child: Text('প্রতিবন্ধিতা তথ্য সিস্টেম',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: HomeTheme.fontName,
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                      letterSpacing: -0.2,
                      color: Color(0xFF007bff),
                    ),
                  ),
                ),
                Semantics(
                  sortKey: OrdinalSortKey(2),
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
              ],
            ),
          ),
          SizedBox(
            height: 60,
            width: 60,
            child: Semantics( label:"লোগো - বাংলাদেশ সরকার", child: Image.asset('assets/images/ic_gov_cricle.png')),
          ),
        ],
      ),
    );
  }

  Widget getMainListViewUI(BuildContext context) {
    return FutureBuilder<bool>(
      future: getData(),
      builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox();
        } else {
          return ListView.builder(
            controller: scrollController,
            padding: EdgeInsets.only(
              top: 0.0,
              //bottom: 62 + MediaQuery.of(context).padding.bottom,
            ),
            itemCount: listViews.length,
            scrollDirection: Axis.vertical,
            itemBuilder: (BuildContext context, int index) {
              animationController.forward();
              return listViews[index];
            },
          );
        }
      },
    );
  }

  void addAllListData(HomeVM model) {

    listViews.clear();
    const int count = 8;

    listViews.add(
      DisInfoView(
        animation: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
            parent: animationController,
            curve:
            Interval((1 / count) * 1, 1.0, curve: Curves.fastOutSlowIn))),
        animationController: animationController,
      ),

    );

    listViews.add(
      NoticeBoard(
        animation: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
            parent: animationController,
            curve: Interval((1 / count) * 1, 1.0, curve: Curves.fastOutSlowIn))),
        animationController: animationController,
      ),
    );

    listViews.add(
      TitleView(
        titleTxt: 'প্রতিবন্ধিতা বিষয়ক প্রতিবেদন',
        subTxt: '',
        animation: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
            parent: animationController,
            curve:
            Interval((1 / count) * 2, 1.0, curve: Curves.fastOutSlowIn))),
        animationController: animationController,
      ),
    );

    listViews.add(
        AccessibleTableExample(disStatus:model.disStatus)
     /* HalnagatInfoView (
        disStatus: model.disStatus,
        mainScreenAnimation: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(
                parent: animationController,
                curve: Interval((1 / count) * 3, 1.0,
                    curve: Curves.fastOutSlowIn))),
        mainScreenAnimationController: animationController,
      ),*/
    );
  }

  Future<bool> getData() async {
    await Future<dynamic>.delayed(const Duration(milliseconds: 200));
    return true;
  }

  Widget bottomBar(BuildContext context) {
    return Column(
      children: <Widget>[
        /*const Expanded(
          child: SizedBox(),
        ),*/
        BottomBarView(
          tabIconsList: tabIconsList,
          addClick: () {},
          changeIndex: (int index) {

            //print("BottomBarView item click $index");
            // Navigator.pushReplacementNamed(context, RoutePaths.IntroData);
            if(index == 0) {
              Navigator.pushNamed(context, RoutePaths.IntroData);
            }else{
              Navigator.pushNamed(context, RoutePaths.SignIn);
            }
          },
        ),
      ],
    );
  }

}