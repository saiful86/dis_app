import 'package:dis_mobile/app/constants/home_theme.dart';
import 'package:flutter/material.dart';

import '../../../routes/route_paths.dart';
import '../halnagat_protibedon_list_view.dart';

class NoticeBoard extends StatelessWidget {
  final AnimationController animationController;
  final Animation<double> animation;

  const NoticeBoard(
      {Key? key, required this.animationController, required this.animation})
      : super(key: key);


  @override
  Widget build(BuildContext context) {

    return AnimatedBuilder(
      animation: animationController,
      builder: (BuildContext context, Widget? child) {
        return FadeTransition(
          opacity: animation,
          child: new Transform(
            transform: new Matrix4.translationValues(
                0.0, 30 * (1.0 - animation.value), 0.0),
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 16, right: 16, top: 16, bottom: 16),
              child: InkWell(
                onTap: (){  Navigator.pushNamed(context, RoutePaths.pwdInfo);},
                child: Container(
                  decoration: BoxDecoration(
                    color: HexColor('#f6a963'),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8.0),
                        bottomLeft: Radius.circular(8.0),
                        bottomRight: Radius.circular(8.0),
                        topRight: Radius.circular(8.0)),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                          color: HomeTheme.grey.withOpacity(0.2),
                          offset: Offset(1.1, 1.1),
                          blurRadius: 10.0),
                    ],
                  ),
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 16, right: 16, top: 15, bottom: 15),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: <Widget>[
                                  //SizedBox(height: 8,),
                                  Text(
                                    'প্রতিবন্ধী ব্যক্তির তথ্য যাচাই',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: HomeTheme.fontName,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 19,
                                      letterSpacing: 0.1,
                                      color:HexColor('#0e3765'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

