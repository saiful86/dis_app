import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section3data_vm.dart';
import 'dart:io';

class EditSection3DataMobileView extends BasePageViewWidget<EditSection3DataVM> {
  @override
  Widget build(BuildContext context, EditSection3DataVM model) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Column(
              children: [
                Container(
                  margin: EdgeInsets.only(
                    top: 2,
                  ),
                  child: Text(S.of(context).fourOfFour,
                      style: TextStyle(
                        color: AppColors.gray,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center),
                ),
                Container(
                  margin: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(
                          top: 5,
                          bottom: 10
                        ),
                        child: Text('[ সেকশন-৩ : প্রতিবন্ধিতাবিষয়ক]',
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),

                      SizedBox(height: 8,),
                      //is Eye problem
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২০ চোখে দেখতে অসুবিধা হয় কি? (উত্তর ‘না’ হলে ২১ নম্বর প্রশ্ন প্রযোজ্য নয়)',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedEyeProblem,
                                      //toggleable: true,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        //print(value);
                                        model.selectedEyeProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedEyeProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                       // print(value);
                                        model.selectedEyeProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      model.selectedEyeProblem =='(2) No'? Container(width: 0,height: 0,):
                      SizedBox(height: 16,),
                      // is eye problem with sun glass
                      model.selectedEyeProblem =='(2) No'? Container(width: 0,height: 0,):
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২১. চশমা থাকা সত্ত্বেও চোখে দেখতে অসুবিধা হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:'',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedEyeProblemWithGlass,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedEyeProblemWithGlass = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedEyeProblemWithGlass,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedEyeProblemWithGlass = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16,),
                      //is problem on day or night
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২২. অন্যদের তুলনায় দিনে বা রাতে দেখতে অসুবিধা হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedEyeProblemWithDayNight,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedEyeProblemWithDayNight = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedEyeProblemWithDayNight,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedEyeProblemWithDayNight = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //is ear problem
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২৩. কানে শুনতে অসুবিধা হয় কি? (উত্তর ‘না’ হলে ২৪ নম্বর প্রশ্ন প্রযোজ্য নয়)',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedEarProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedEarProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedEarProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedEarProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      model.selectedEarProblem =='(2) No'? Container(width: 0,height: 0,):
                      SizedBox(height: 8,),
                      model.selectedEarProblem =='(2) No'? Container(width: 0,height: 0,):
                      //is Earing AID problem
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২৪. হিয়ারিং এইড থাকা সত্ত্বেও কানে শুনতে অসুবিধা হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedHaringAIDProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedHaringAIDProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedHaringAIDProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedHaringAIDProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8,),
                      //is To walk problem
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২৫. হাঁটতে বা পদক্ষেপ নিতে অসুবিধা হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedWalkProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedWalkProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedWalkProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedWalkProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //is Difficulty in dressing
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২৬. শারীরিক পরিচ্ছন্নতা বা পোষাক পরিধানে অসুবিধা হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedDifficultyInDressing,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedDifficultyInDressing = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedDifficultyInDressing,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedDifficultyInDressing = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //is Inertia is prevented -- jorota
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২৭. হাঁটা বা হাত ঘোরানোর সময় হাত বা পা’য়ে দুর্বলতা বা জড়তাবোধ হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedInertiaIsPrevented,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedInertiaIsPrevented = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedInertiaIsPrevented,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedInertiaIsPrevented = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //28- Learning problem
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২৮. সমবয়সী অন্যদের তুলনায় সবকিছু শিখতে বুঝতে অসুবিধা হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedLearningProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedLearningProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedLearningProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedLearningProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //29  walking , setting problem then other
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '২৯. অন্যদের তুলনায় বসতে, দাঁড়াতে বা হাঁটতে অসুবিধা হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedWalkingSettingProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedWalkingSettingProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedWalkingSettingProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedWalkingSettingProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //30 -  Getting  Not Existence Sound problem
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩০. অস্তিত্ব নেই এমন কোনো আওয়াজ শুনতে বা কিছু দেখতে পায় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedGettingNotExistenceSoundProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedGettingNotExistenceSoundProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedGettingNotExistenceSoundProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedGettingNotExistenceSoundProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //31 - Fear of the unknown
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩১. অমূলক বা অজানা ভয়ের কারণে নিজেকে গুটিয়ে রাখে বা ক্ষিপ্ত হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedUnknownFear,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedUnknownFear = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedUnknownFear,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedUnknownFear = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      // 32- sound understanding
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩২. কথা বুঝতে অসুবিধা বা বিলম্ব হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedSoundUnderstandingProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedSoundUnderstandingProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedSoundUnderstandingProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedSoundUnderstandingProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //33- fear with face or body structure
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩৩. চেহারা বা শারীরিক গঠন দেখে ভিন্ন রকম মনে হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedFearWithFace,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedFearWithFace = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedFearWithFace,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedFearWithFace = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //34 - problem let understand to other
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩৪. কথায় বা আচরণে মনের ভাব প্রকাশ করতে অসুবিধা হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedProblemLetUnderstandToOther,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedProblemLetUnderstandToOther = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedProblemLetUnderstandToOther,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedProblemLetUnderstandToOther = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8,),
                      //35 - Eye Contact
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩৫. চোখে চোখে তাকায় কি? (Eye Contact)',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedEyeContactProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedEyeContactProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedEyeContactProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedEyeContactProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //36 - The tendency to be alone
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩৬. একা থাকার প্রবণতা রয়েছে কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedTendencyToBeAlone,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedTendencyToBeAlone = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedTendencyToBeAlone,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedTendencyToBeAlone = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8,),
                      //is imaging gaming problem
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩৭. কোনো খেলনা বা জিনিস নিয়ে কল্পনামূলক খেলা খেলতে অসুবিধা হয় কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedImagingGamingProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedImagingGamingProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedImagingGamingProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedImagingGamingProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //38 Gets angry
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩৮. কোনো কারণ ছাড়াই রেগে যায় বা ধ্বংসাত্মক কাজ করে কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedGetsAngryProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedGetsAngryProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedGetsAngryProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedGetsAngryProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //39 -  urination
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৩৯. যেখানে সেখানে প্রস্রাব পায়খানা করে অস্বস্তিকর অবস্থা তৈরি করে কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedUrinationProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedUrinationProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedUrinationProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedUrinationProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //40 - speaks repeatedly
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৪০. একই কথা বারবার বলে কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedSpeaksRepeatedlyProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedSpeaksRepeatedlyProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedSpeaksRepeatedlyProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedSpeaksRepeatedlyProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8,),
                      //41 - sleeping problem
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৪১. ঘুমের সমস্যা রয়েছে কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedSpeaksSleepingProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedSpeaksSleepingProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedSpeaksSleepingProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedSpeaksSleepingProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //42 - Does it hurt yourself or others?
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৪২. নিজেকে বা অন্যকে আঘাত করে কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedHurtYourselfOrOthersProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedHurtYourselfOrOthersProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedHurtYourselfOrOthersProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedHurtYourselfOrOthersProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8,),
                      //43 - What makes you laugh / cry alone
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৪৩. একা একা হাসি/ কান্না করে কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedMakesLaughAndCryAloneProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedMakesLaughAndCryAloneProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedMakesLaughAndCryAloneProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedMakesLaughAndCryAloneProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8,),
                      //44 - Repetitive behavior
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৪৪. পুনরাবৃত্তিমূলক আচরণ (যেমন অনবরত দুই হাত নাড়ানো, মাথা দোলানো) করে কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedRepetitiveBehaviorProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedRepetitiveBehaviorProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedRepetitiveBehaviorProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedRepetitiveBehaviorProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),
                      //45 - Epilepsy
                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: '৪৫. ফিট বা শক্ত হয়ে যাওয়া বা মৃগী রোগ (Epilepsy) আছে কি?',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),                                           ]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedEpilepsyProblem,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (String? value) {
                                        model.selectedEpilepsyProblem = value!;
                                      },
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedEpilepsyProblem,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(String? value) {
                                        model.selectedEpilepsyProblem = value!;
                                      },
                                    ),
                                    new Text( '(২) না',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8,),

                      Container(
                        padding: EdgeInsets.all(16.0),
                        width: double.infinity,
                        decoration: ShapeDecoration(
                          color: Colors.grey[200],
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                  text: 'স্ক্যান করা স্বাক্ষর আপলোড করুন',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:'',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),]
                              ),
                            ),
                            SizedBox(height: 5,),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                        height: 120,
                                        width: 120,
                                        decoration: BoxDecoration(
                                            border: Border.all()
                                        ),
                                        //model.pwdData.viewOnly?
                                        child: model.imagePath == null ? Image.network(model.apiSaveOfficePwdData.signatureFilePath??''):Image.file(File(model.imagePath))
                                      //Image.network(model.pwdData.photoUrl),
                                    ),
                                    SizedBox(width: 10,),
                                    AppButton(
                                      //model: model,
                                      onPressed: model.apiSaveOfficePwdData.viewOnly!?null: (BaseVM buttonVM) {
                                        //buttonVM.setBusy(true);
                                        model.showCameraOptions();
                                        //buttonVM.setBusy(false);
                                      },
                                      height: 44,
                                      width: 102,
                                      child: Center(
                                        child: Text(
                                          'আপলোড',
                                          style: TextStyle(
                                            color: AppColors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            fontStyle: FontStyle.normal,
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      //---------------------------
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(
                    top: 20,
                    bottom: 16,
                  ),
                  child: AppButton(
                    model: model,
                    onPressed: (BaseVM buttonVM) {
                      //buttonVM.setBusy(true);
                      model.submit( S.of(context));
                      //buttonVM.setBusy(false);
                    },
                    height: 44,
                    width: 140,
                    child: Center(
                      child: Text(
                        S.of(context).nextBl,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontStyle: FontStyle.normal,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
