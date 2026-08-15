import 'package:dis_mobile/app/constants/home_theme.dart';
import 'package:flutter/material.dart';

class DisInfoView extends StatelessWidget {
  final AnimationController animationController;
  final Animation<double> animation;

  const DisInfoView(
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
                  left: 14, right: 14, top: 10, bottom: 10),
              child: Container(
                decoration: BoxDecoration(
                  color: HomeTheme.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8.0),
                      bottomLeft: Radius.circular(8.0),
                      bottomRight: Radius.circular(8.0),
                      topRight: Radius.circular(40.0)),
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
                          left: 24, right: 24, top: 8, bottom: 16),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                SizedBox(height: 8,),
                                Text(
                                  'প্রতিবন্ধিতা নয় কোন পাপ, নয় অভিশাপ ভ্রান্ত ধারণা যত যাক মুছে যাক',
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontFamily: HomeTheme.fontName,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                    letterSpacing: -0.2,
                                    color: Color(0xFF007bff),
                                  ),
                                ),
                                /*SizedBox(height: 8,),
                                Text(
                                  'প্রতিবন্ধিতা জীববৈচিত্রের একটি অংশ। সব প্রতিবন্ধিতা দৃশ্যমান নয়।',
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontFamily: HomeTheme.fontName,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                    letterSpacing: -0.2,
                                    color: HomeTheme.grey,
                                  ),
                                ),*/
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
        );
      },
    );
  }
}

