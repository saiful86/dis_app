import 'dart:math' as math;
import 'package:dis_mobile/app/constants/home_theme.dart';
import 'package:dis_mobile/app/widgets/home/models/tabIcon_data.dart';
import 'package:dis_mobile/app/widgets/home/ui_view/clickable_text_view.dart';
import 'package:flutter/material.dart';

import '../../../helpers/connectivity.dart';

class BottomBarView extends StatefulWidget {
  const BottomBarView(
      {Key? key, this.tabIconsList, this.changeIndex, this.addClick})
      : super(key: key);

  final Function(int index)? changeIndex;
  final Function? addClick;
  final List<TabIconData>? tabIconsList;

  @override
  _BottomBarViewState createState() => _BottomBarViewState();

}

class _BottomBarViewState extends State<BottomBarView>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  int count = 9;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _animationController.forward();
    super.initState();
  }

  @override
  void dispose() {
    _animationController.dispose();   // stop ticker
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.bottomCenter,
      children: <Widget>[
        AnimatedBuilder(
          animation: _animationController,
          builder: (BuildContext context, Widget? child) {
            return Transform(
              transform: Matrix4.translationValues(0.0, 0.0, 0.0),
              child: PhysicalShape(
                color: HomeTheme.white,
                elevation: 16.0,
                clipper: TabClipper(
                    radius: Tween<double>(begin: 0.0, end: 1.0)
                        .animate(CurvedAnimation(
                        parent: _animationController,
                        curve: Curves.fastOutSlowIn))
                        .value *40.0
                ),
                child: Column(
                  children: <Widget>[
                    SizedBox(
                      height: 62,
                      child: Padding(
                        padding:
                        const EdgeInsets.only(left: 8, right: 8, top: 4),
                        child: Row(
                          children: <Widget>[
                            /* Expanded(
                              child: TabIcons(
                                  tabIconData: widget.tabIconsList[0],
                                  removeAllSelect: () {
                                    setRemoveAllSelection(
                                        widget.tabIconsList[0]);
                                    widget.changeIndex(0);
                                  }),
                            ),*/
                            /*Expanded(
                              child: TabIcons(
                                  tabIconData: widget.tabIconsList[1],
                                  removeAllSelect: () {
                                    setRemoveAllSelection(
                                        widget.tabIconsList[1]);
                                    widget.changeIndex(1);
                                  }),
                            ),*/

                            Expanded(
                              child: ClickableTextView(
                                clickOnTab: () async {

                                  bool value = await Connectivity.internetConnectivity();
                                  if(value) {
                                    if (widget.changeIndex != null) {
                                      widget.changeIndex!(0);
                                    }
                                  }else{
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }

                                },
                                titleTxt: 'আবেদন করুন',
                                animation: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
                                    parent: _animationController,
                                    curve:
                                    Interval((1 / count) * 0, 1.0, curve: Curves.fastOutSlowIn))),
                                animationController: _animationController,
                              ),
                            ),
                            SizedBox(
                              width: Tween<double>(begin: 0.0, end: 1.0)
                                  .animate(CurvedAnimation(
                                  parent: _animationController,
                                  curve: Curves.fastOutSlowIn))
                                  .value *
                                  64.0,
                            ),
                            Expanded(
                              child: ClickableTextView(
                                clickOnTab: () async {

                                  bool value = await Connectivity.internetConnectivity();
                                  if(value) {
                                    if(widget.changeIndex !=null) {
                                      widget.changeIndex!(1);
                                    }
                                  }else{
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }


                                },
                                titleTxt: 'লগইন',
                                animation: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
                                    parent: _animationController,
                                    curve:
                                    Interval((1 / count) * 0, 1.0, curve: Curves.fastOutSlowIn))),
                                animationController: _animationController,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).padding.bottom,
                    )
                  ],
                ),
              ),
            );
          },
        ),
        Padding(
          padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          child: SizedBox(
            width: 38 * 2.0,
            height: 38 + 62.0,
            child: Container(
              alignment: Alignment.topCenter,
              color: Colors.transparent,
              child: SizedBox(
                width: 38 * 2.0,
                height: 38 * 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ScaleTransition(
                    alignment: Alignment.center,
                    scale: Tween<double>(begin: 0.0, end: 1.0).animate(
                        CurvedAnimation(
                            parent: _animationController,
                            curve: Curves.fastOutSlowIn)),
                    child: Material(
                      color: Colors.transparent,
                      child: Semantics(image: true, label: 'লোগো - সমাজ সেবা অধিদপ্তর', child: Image.asset('assets/images/dss.png')),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class TabClipper extends CustomClipper<Path> {
  TabClipper({this.radius = 38.0});

  final double radius;

  @override
  Path getClip(Size size) {
    final Path path = Path();

    final double v = radius * 2;
    path.lineTo(0, 0);
    path.arcTo(Rect.fromLTWH(0, 0, radius, radius), degreeToRadians(180),
        degreeToRadians(90), false);
    path.arcTo(
        Rect.fromLTWH(
            ((size.width / 2) - v / 2) - radius + v * 0.04, 0, radius, radius),
        degreeToRadians(270),
        degreeToRadians(70),
        false);

    path.arcTo(Rect.fromLTWH((size.width / 2) - v / 2, -v / 2, v, v),
        degreeToRadians(160), degreeToRadians(-140), false);

    path.arcTo(
        Rect.fromLTWH((size.width - ((size.width / 2) - v / 2)) - v * 0.04, 0,
            radius, radius),
        degreeToRadians(200),
        degreeToRadians(70),
        false);
    path.arcTo(Rect.fromLTWH(size.width - radius, 0, radius, radius),
        degreeToRadians(270), degreeToRadians(90), false);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(TabClipper oldClipper) => true;

  double degreeToRadians(double degree) {
    final double redian = (math.pi / 180) * degree;
    return redian;
  }
}
