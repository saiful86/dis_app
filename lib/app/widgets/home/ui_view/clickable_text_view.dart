import 'package:dis_mobile/app/constants/home_theme.dart';
import 'package:flutter/material.dart';

class ClickableTextView extends StatelessWidget {
  final String titleTxt;
  final AnimationController animationController;
  final Animation<double> animation;
  final Function clickOnTab;

  const ClickableTextView(
      {Key? key,
        required this.clickOnTab,
        this.titleTxt = "",
        required this.animationController,
        required this.animation})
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
            child: Container(
              child: Padding(
                padding: const EdgeInsets.only(left: 2, right: 2),
                child: InkWell(
                  highlightColor: Colors.transparent,
                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                  onTap: () { clickOnTab();},
                  child: Padding(
                    padding: const EdgeInsets.only(left:8.0),
                    child: Semantics(
                      label: titleTxt=='আবেদন করুন'?'প্রতিবন্ধী তথ্য নিবন্ধনের জন্য আবেদন করুন':titleTxt=='লগইন'?'লগইন করুন':'',
                      child: Text(
                        titleTxt,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: HomeTheme.fontName,
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          letterSpacing: -0.2,
                          color: HomeTheme.darkText,
                        ),
                      ),
                    ),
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
