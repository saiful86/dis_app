
import 'package:dis_mobile/app/feature/home/logedin/auth_home_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/constants/home_theme.dart';

import '../halnagat_protibedon_list_view.dart';

class WorkoutView extends StatelessWidget {

  final AnimationController animationController;
  final Animation<double> animation;
  final HomeItem? data;

  const WorkoutView({Key? key, this.data, required this.animationController, required this.animation})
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
            child: SizedBox(
              //width: 150,
              height: 180,
              child: Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 25, left: 8, right: 8, bottom: 0),
                    child: Container(
                      decoration: BoxDecoration(
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                              color: HexColor(data!.cardBgColor)
                                  .withOpacity(0.6),
                              offset: const Offset(1.1, 4.0),
                              blurRadius: 8.0),
                        ],
                        gradient: LinearGradient(
                          colors: <HexColor>[
                            HexColor(data!.cardBgColor),
                            HexColor(data!.cardBgColor),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(22.0),
                          bottomLeft: Radius.circular(22.0),
                          topLeft: Radius.circular(22.0),
                          topRight: Radius.circular(22.0),
                        ),
                        border:Border.all(width: 2.0, color: HexColor(data!.cardBorderColor))
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: 30, left: 16, right: 16, bottom: 8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Text(
                              data!.text??'',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: HomeTheme.fontName,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                letterSpacing: 0.2,
                                color: HomeTheme.nearlyBlack,
                              ),
                            ),
                            SizedBox(height: 10,),
                             Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Text(
                                  data!=null && data!.count!=0?'${data!.count}':'',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: HomeTheme.fontName,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 28,
                                    letterSpacing: 0.2,
                                    color: HomeTheme.nearlyBlack,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 0,
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: HexColor('#FFFFFF').withOpacity(0.8),
                        shape: BoxShape.circle,
                        border:Border.all(width: 2.0, color: HexColor(data!.cardBorderColor))
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SizedBox(
                        width: 35,
                        height: 35,
                        child: Image.asset(
                          data!.imagePath??'',
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

          ),
        );
      },
    );
  }
}
