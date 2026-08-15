import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section1data_vm.dart';

class RecomFormSection1MobileView extends BasePageViewWidget<RecomFormSection1VM> {
  @override
  Widget build(BuildContext context, RecomFormSection1VM model) {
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
                  child: Text('2 / 6',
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
                        child: Text('[ সেকশন-১ : সামাজিক ও পুনর্বাসন ]',
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),

                      //Gender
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
                            Row(
                              children: [
                                Text('৩. লিঙ্গ',
                                    style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 12,
                                      groupValue: int.parse(model.pwdData.genderId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedGenderId = value;
                                      },*/
                                    ),
                                    new Text('(১) পুরুষ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 13,
                                      groupValue: int.parse(model.pwdData.genderId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedGenderId = value;
                                      }*/
                                    ),
                                    new Text( '(২) মহিলা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 14,
                                      groupValue: int.parse(model.pwdData.genderId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedGenderId = value;
                                      },*/
                                    ),
                                    new Text('(৩) হিজড়া',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                          ],
                        ),
                      ),

                      SizedBox(height: 16,),
                      //Marital Status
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
                            Row(
                              children: [
                                Text('৪. বৈবাহিক অবস্থা',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 15,
                                      groupValue: int.parse(model.pwdData.maritalId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedMaritalStatusId = value;
                                      },*/
                                    ),
                                    new Text('(১) অবিবাহিত',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 16,
                                      groupValue: int.parse(model.pwdData.maritalId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedMaritalStatusId = value;
                                      },*/
                                    ),
                                    new Text( '(২) বিবাহিত',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 17,
                                      groupValue: int.parse(model.pwdData.maritalId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedMaritalStatusId = value;
                                      },*/
                                    ),
                                    new Text('(৩) তালাকপ্রাপ্ত',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 18,
                                      groupValue: int.parse(model.pwdData.maritalId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedMaritalStatusId = value;
                                      },*/
                                    ),
                                    new Text( '(৪) বিধবা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 19,
                                      groupValue: int.parse(model.pwdData.maritalId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedMaritalStatusId = value;
                                      },*/
                                    ),
                                    new Text('(৫) বিপত্নীক',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 20,
                                      groupValue: int.parse(model.pwdData.maritalId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedMaritalStatusId = value;
                                      },*/
                                    ),
                                    new Text( '(৬) বহুবিবাহ',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 21,
                                      groupValue: int.parse(model.pwdData.maritalId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedMaritalStatusId = value;
                                      },*/
                                    ),
                                    new Text('(৭) স্বামী / স্ত্রী বিচ্ছিন্ন',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      //Religion
                      SizedBox(height: 16,),
                      //Marital Status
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
                            Row(
                              children: [
                                Text('৫. ধর্ম',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 22,
                                      groupValue: int.parse(model.pwdData.religionId!), onChanged: (int? value) {  },
                                     /* onChanged: (int value) {
                                        model.selectedReligionId = value;
                                      },*/
                                    ),
                                    new Text('(১) ইসলাম',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 23,
                                      groupValue: int.parse(model.pwdData.religionId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedReligionId = value;
                                      },*/
                                    ),
                                    new Text( '(২) হিন্দু',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 24,
                                      groupValue: int.parse(model.pwdData.religionId!), onChanged: (int? value) {  },
                                     /* onChanged: (int value) {
                                        model.selectedReligionId = value;
                                      },*/
                                    ),
                                    new Text('(৩) বৌদ্ধ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 25,
                                      groupValue: int.parse(model.pwdData.religionId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedReligionId = value;
                                      },*/
                                    ),
                                    new Text( '(৪) খ্রিস্টান',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 26,
                                      groupValue: int.parse(model.pwdData.religionId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedReligionId = value;
                                      }*/
                                    ),
                                    new Text('(৯) অন্যান্য',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                int.parse(model.pwdData.religionId!)==26?
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).twoOfFour,
                                        viewModel: model,
                                        controller: model.txtReligionEnglish,
                                        labelText: 'Enter English Text',
                                        hintText: 'Enter English Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).twoOfFour,
                                        viewModel: model,
                                        controller: model.txtReligionBangla,
                                        labelText: 'Enter Bangla Text',
                                        hintText: 'Enter Bangla Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                  ],
                                ):Container(height: 0,width:0,)
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16,),
                      //Habitat Location Area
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
                            Row(
                              children: [
                                Text('৬. আবাসস্থলের অবস্থান (এলাকা)',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 27,
                                      groupValue: int.parse(model.pwdData.livingAreaId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedLivingArea = value;
                                      },*/
                                    ),
                                    new Text('(১) গ্রাম',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 28,
                                      groupValue: int.parse(model.pwdData.livingAreaId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedLivingArea = value;
                                      },*/
                                    ),
                                    new Text( '(২) শহর',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 29,
                                      groupValue: int.parse(model.pwdData.livingAreaId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedLivingArea = value;
                                      },*/
                                    ),
                                    new Text('(৩) বস্তি',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16,),
                      //Habitat Location Geographical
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
                            Row(
                              children: [
                                Text('৭. আবাসস্থলের অবস্থান (ভৌগোলিক)',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 30,
                                      groupValue: int.parse(model.pwdData.livingGeoId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedLivingGeo = value;
                                      },*/
                                    ),
                                    new Text('(১) সমতল',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 31,
                                      groupValue: int.parse(model.pwdData.livingGeoId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedLivingGeo = value;
                                      },*/
                                    ),
                                    new Text( '(২) হাওড়',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 32,
                                      groupValue: int.parse(model.pwdData.livingGeoId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedLivingGeo = value;
                                      },*/
                                    ),
                                    new Text('(৩) উপকূল',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 33,
                                      groupValue: int.parse(model.pwdData.livingGeoId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedLivingGeo = value;
                                      },*/
                                    ),
                                    new Text( '(৪) চর',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 34,
                                      groupValue: int.parse(model.pwdData.livingGeoId!), onChanged: (int? value) {  },
                                     /* onChanged: (int value) {
                                        model.selectedLivingGeo = value;
                                      },*/
                                    ),
                                    new Text('(৫) পাহাড়',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 35,
                                      groupValue: int.parse(model.pwdData.livingGeoId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedLivingGeo = value;
                                      },*/
                                    ),
                                    new Text( '(৬) বন',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 36,
                                      groupValue: int.parse(model.pwdData.livingGeoId!), onChanged: (int? value) {  },
                                     /* onChanged: (int value) {
                                        model.selectedLivingGeo = value;
                                      },*/
                                    ),
                                    new Text('(৯) অন্যান্য',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                int.parse(model.pwdData.livingGeoId!)==36?
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).twoOfFour,
                                        viewModel: model,
                                        controller: model.txtLivingGeoEnglish,
                                        labelText: 'Enter English Text',
                                        hintText: 'Enter English Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).twoOfFour,
                                        viewModel: model,
                                        controller: model.txtLivingGeoBangla,
                                        labelText: 'Enter Bangla Text',
                                        hintText: 'Enter Bangla Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                  ],
                                ):Container(height: 0,width:0,)
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16,),
                      //Educational status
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
                            Row(
                              children: [
                                Text('৮. শিক্ষাগত অবস্থা (স্তরভিত্তিক সমমান প্রযোজ্য)',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 37,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text('(১) নিরক্ষর',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 38,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text( '(২) সাক্ষর',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 39,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!), onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text('(৩) পি এস সি/৫ম শ্রেণি',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 40,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!),onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text( '(৪) জে এস সি/৮ম শ্রেণি ',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 41,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!),onChanged: (int? value) {  },
                                     /* onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text('(৫) এস এস সি ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 42,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!),onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text( '(৬) এইচ এস সি ',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 43,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!),onChanged: (int? value) {  },
                                      /* onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text('(৭) স্নাতক',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 44,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!),onChanged: (int? value) {  },
                                     /* onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text( '(৮) স্নাতকোত্তর',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 45,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!),onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text('(১০) বিশেষ শিক্ষা',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 46,
                                      groupValue: int.parse(model.pwdData.educationalStatusId!),onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedEducationalStatus = value;
                                      },*/
                                    ),
                                    new Text( '(৯) অন্যান্য',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                int.parse(model.pwdData.educationalStatusId!)==46?
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).twoOfFour,
                                        viewModel: model,
                                        controller: model.txtEducationalStatusEnglish,
                                        labelText: 'Enter English Text',
                                        hintText: 'Enter English Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).twoOfFour,
                                        viewModel: model,
                                        controller: model.txtEducationalStatusBangla,
                                        labelText: 'Enter Bangla Text',
                                        hintText: 'Enter Bangla Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                  ],
                                ):Container(height: 0,width:0,)
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16,),
                      //Reasons for disability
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
                            Row(
                              children: [
                                Text('৯. প্রতিবন্ধিতার কারণ',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 47,
                                      groupValue: int.parse(model.pwdData.disabilityCauseId!),onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedDisabilityCause = value;
                                      },*/
                                    ),
                                    new Text('(১) জন্মগত',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 48,
                                      groupValue: int.parse(model.pwdData.disabilityCauseId!),onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedDisabilityCause = value;
                                      },*/
                                    ),
                                    new Text( '(২) দুর্ঘটনা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 49,
                                      groupValue: int.parse(model.pwdData.disabilityCauseId!),onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedDisabilityCause = value;
                                      },*/
                                    ),
                                    new Text('(৩) অসুস্থতা',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 50,
                                      groupValue: int.parse(model.pwdData.disabilityCauseId!),onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedDisabilityCause = value;
                                      },*/
                                    ),
                                    new Text( '(৪) ভুল চিকিৎসা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 51,
                                      groupValue: int.parse(model.pwdData.disabilityCauseId!),onChanged: (int? value) {  },
                                      /*onChanged: (int value) {
                                        model.selectedDisabilityCause = value;
                                      },*/
                                    ),
                                    new Text('(৯) অন্যান্য',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                int.parse(model.pwdData.disabilityCauseId!)==51?
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).twoOfFour,
                                        viewModel: model,
                                        controller: model.txtDisabilityCauseEnglish,
                                        labelText: 'Enter English Text',
                                        hintText: 'Enter English Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).twoOfFour,
                                        viewModel: model,
                                        controller: model.txtDisabilityCauseBangla,
                                        labelText: 'Enter Bangla Text',
                                        hintText: 'Enter Bangla Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                  ],
                                ):Container(height: 0,width:0,)
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16,),
                      //Description of torture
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
                                  text: '১০. নির্যাতনের বিবরণ (প্রযোজ্যক্ষেত্রে উত্তর একাধিক হতে পারে)',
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
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedViolence1, onChanged: (bool? value) {  },
                                    ),
                                    Text('(১) হয়নি',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    !model.selectedViolence1?
                                    Checkbox(
                                      value: model.selectedViolence2,onChanged: (bool? value) {  },
                                    ):Checkbox(value: model.selectedViolence2, onChanged: null,),
                                    new Text( '(২) শারীরিক',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedViolence1?
                                    Checkbox(
                                      value: model.selectedViolence3,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedViolence3, onChanged: null,),
                                    new Text('(৩) মানসিক',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    !model.selectedViolence1?
                                    Checkbox(
                                      value: model.selectedViolence4,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedViolence4, onChanged: null,),
                                    new Text( '(৪) যৌন',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedViolence1?
                                    Checkbox(
                                      value: model.selectedViolence5,onChanged: (bool? value) {  },
                                    ):Checkbox(value: model.selectedViolence5, onChanged: null,),
                                    new Text('(৫) সামাজিক',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    !model.selectedViolence1?
                                    Checkbox(
                                      value: model.selectedViolence6,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedViolence6, onChanged: null,),
                                    new Text( '(৬) টিজিং',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedViolence1?
                                    Checkbox(
                                      value: model.selectedViolence9,onChanged: (bool? value) {  },
                                    ):Checkbox(value: model.selectedViolence9, onChanged: null,),
                                    new Text('(৯) অন্যান্য',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                model.selectedViolence9?
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                          semanticLabel: S.of(context).twoOfFour,
                                          viewModel: model,
                                        controller: model.txtViolenceDescriptionEnglish,
                                        labelText: 'Enter English Text',
                                        hintText: 'Enter English Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                          semanticLabel: S.of(context).twoOfFour,
                                          viewModel: model,
                                        controller: model.txtViolenceDescriptionBangla,
                                        labelText: 'Enter Bangla Text',
                                        hintText: 'Enter Bangla Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                  ],
                                ):Container(height: 0,width:0,)
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16,),
                      //Benefit details  - sheba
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
                                  text: '১১. সরকারি/বেসরকারি সেবা বা সুবিধাপ্রাপ্তির বিবরণ (প্রযোজ্যক্ষেত্রে উত্তর একাধিক হতে পারে)',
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
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedServiceBenefit1,onChanged: (bool? value) {  },

                                    ),
                                    Text('(১) পায়নি',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit2,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedServiceBenefit2, onChanged: null,),
                                    new Text( '(২) প্রতিবন্ধী ভাতা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit3,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedServiceBenefit3, onChanged: null,),
                                    Text('(৩) উপবৃত্তি',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit4,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedServiceBenefit4, onChanged: null,),
                                    new Text( '(৪) ক্ষুদ্রঋণ',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit5,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedServiceBenefit5, onChanged: null,),
                                    Text('(৫) প্রশিক্ষণ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit6,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedServiceBenefit5, onChanged: null,),
                                    Text( '(৬) সহায়ক উপকরণ',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit7,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedServiceBenefit7, onChanged: null,),
                                    Text('(৭) পুনর্বাসন ভাতা',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit8,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedServiceBenefit8, onChanged: null,),
                                    new Text( '(৮) স্বাস্থ্যসেবা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit10,onChanged: (bool? value) {  },
                                    ):Checkbox(value: model.selectedServiceBenefit10, onChanged: null,),
                                    Text('(১০) কাউন্সেলিং',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit11,onChanged: (bool? value) {  },
                                    ):Checkbox(value: model.selectedServiceBenefit11, onChanged: null,),
                                    Text( '(১১) পুনর্বাসন সেবা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedServiceBenefit1?
                                    Checkbox(
                                      value: model.selectedServiceBenefit9,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedServiceBenefit9, onChanged: null,),
                                    Text('(৯) অন্যান্য',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                model.selectedServiceBenefit9?
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                          semanticLabel: S.of(context).twoOfFour,
                                          viewModel: model,
                                        controller: model.txtServiceBenefitEnglish,
                                        labelText: 'Enter English Text',
                                        hintText: 'Enter English Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).twoOfFour,
                                        viewModel: model,
                                        controller: model.txtServiceBenefitBangla,
                                        labelText: 'Enter Bangla Text',
                                        hintText: 'Enter Bangla Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: true,
                                        hasInputFormatter: false,
                                        inputAction: TextInputAction.next,
                                        inputType: TextInputType.text,
                                        textFontSize: 16,
                                        hintTextFontSize: 14,
                                      ),
                                    ),
                                  ],
                                ):Container(height: 0,width:0,)
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16,),
                      //Shredded - cinnomul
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
                                  text: '১২. ছিন্নমূল/ভাসমান কি? (উত্তর ‘হ্যাঁ’ হলে ১৩ নম্বর প্রশ্ন প্রযোজ্য নয়)',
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
                                      groupValue: model.selectedRootless, onChanged: (String? value) {  },
                                      /*onChanged: (String value) {
                                        model.selectedRootless = value;
                                      },*/
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedRootless, onChanged: (String? value) {  },
                                      /*onChanged: (String value) {
                                        model.selectedRootless = value;
                                      },*/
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
                      //Own Property - boshod bari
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
                            Text('১৩. নিজস্ব বসতবাড়ি/জমি/সম্পত্তি আছে কি?',
                              style: TextStyle(
                                color: AppColors.black,
                                fontWeight: FontWeight.w400,
                                fontStyle: FontStyle.normal,
                                fontSize: 14,
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedHouseOwner, onChanged: (String? value) {  },
                                     /* onChanged: (String value) {
                                        model.selectedHouseOwner = value;
                                      },*/
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedHouseOwner, onChanged: (String? value) {  },
                                      /*onChanged: (String value) {
                                        model.selectedHouseOwner = value;
                                      },*/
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
                      //Has any more disabilities  - ar kono protibondi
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
                            Row(
                              children: [
                                Text('১৪. বংশে আর কোনো প্রতিবন্ধীব্যক্তি আছে কি?',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedFamilyDisability, onChanged: (String? value) {  },
                                     /* onChanged: (String value) {
                                        model.selectedFamilyDisability = value;
                                      },*/
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value:'(2) No',
                                      groupValue: model.selectedFamilyDisability, onChanged: (String? value) {  },
                                      /*onChanged: (String value) {
                                        model.selectedFamilyDisability = value;
                                      },*/
                                    ),
                                    new Text('(২) না',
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
                      //Member of disability organization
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
                                  text: '১৫. কোনো সমিতি/সামাজিক সংগঠন/ প্রতিবন্ধী সংগঠনের সদস্য কি?',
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
                                      groupValue: model.selectedClubMember, onChanged: (String? value) {  },
                                      /*onChanged: (String value) {
                                        model.selectedClubMember = value;
                                      },*/
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedClubMember, onChanged: (String? value) {  },
                                      /*onChanged: (String value) {
                                        model.selectedClubMember = value;
                                      },*/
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
                      //is dependant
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
                            Row(
                              children: [
                                Text('১৬. অন্যের ওপর নির্ভরশীল কি?',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: '(1) Yes',
                                      groupValue: model.selectedDependant, onChanged: (String? value) {  },
                                      /*onChanged: (String value) {
                                        model.selectedDependant = value;
                                      },*/
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedDependant, onChanged: (String? value) {  },
                                      /*onChanged: (String value) {
                                        model.selectedDependant = value;
                                      },*/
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
                      //Certificate of Disability - shonod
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
                            Row(
                              children: [
                                Expanded(
                                  child: Text('১৭. সমাজসেবা অধিদপ্তরের প্রতিবন্ধীসনদ পেয়েছে কি?',
                                    style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14, overflow: TextOverflow.visible
                                    ),
                                  ),
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' *',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value:'(1) Yes',
                                      groupValue: model.selectedObtainedCertificate, onChanged: (String? value) {  },
                                      /*onChanged: (String value) {
                                        model.selectedObtainedCertificate = value;
                                      },*/
                                    ),
                                    new Text('(১) হ্যাঁ',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: '(2) No',
                                      groupValue: model.selectedObtainedCertificate, onChanged: (String? value) {  },
                                     /* onChanged: (String value) {
                                        model.selectedObtainedCertificate = value;
                                      },*/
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

                      //-----------------------------------
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    top: 20,
                    bottom: 16,
                  ),
                  child: AppButton(
                    onPressed: (BaseVM buttonVM) {
                      buttonVM.setBusy(true);
                      model.submit( S.of(context));
                      buttonVM.setBusy(false);
                    },
                    height: 44,
                    width: 102,
                    child: Center(
                      child: Text(
                        S.of(context).nextBl,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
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
