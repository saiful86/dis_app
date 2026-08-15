import 'package:dis_mobile/app/feature/doctorverify/pwdform/section2/section2data_vm.dart';
import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/generated/l10n.dart';


class DoctorVerifyFormSection2MobileView extends BasePageViewWidget<DoctorVerifyFormSection2VM> {
  @override
  Widget build(BuildContext context, DoctorVerifyFormSection2VM model) {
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
                  child: Text('2 / 4',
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
                      /*Container(
                        margin: EdgeInsets.only(
                          top: 5,
                          bottom: 10
                        ),
                        child: Text('[ সেকশন-২: পেশা ও আয়]',
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),

                      SizedBox(height: 16,),*/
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
                                Text('১৮. পেশা/বৃত্তি/জীবিকা',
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
                                    Checkbox(
                                      value: model.selectedProfessionNoNeed, onChanged: (bool? value) {  },
                                    ),
                                    new Text( '(১) প্রযোজ্য নয়',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionAgriculture,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionAgriculture, onChanged: null,),
                                    new Text('(২) কৃষি',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionBusiness,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionBusiness, onChanged: null,),
                                    new Text( '(৩) ব্যবসা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionGovernmentJob,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionGovernmentJob, onChanged: null,),
                                    new Text('(৪) সরকারি চাকুরি',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionPrivateJob,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionPrivateJob, onChanged: null,),
                                    new Text( '(৫) বেসরকারি চাকুরি',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionTeaching,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionTeaching, onChanged: null,),
                                    new Text('(৬) শিক্ষকতা',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionTreatment,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionTreatment, onChanged: null,),
                                    new Text( '(৭) চিকিৎসা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionEngineering,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionEngineering, onChanged: null,),
                                    new Text('(৮) প্রকৌশল',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionLaw,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionLaw, onChanged: null,),
                                    new Text( '(১০) আইন',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionHousework,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionHousework, onChanged: null,),
                                    new Text('(১১) গৃহকর্ম',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionDayLaborer,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionDayLaborer, onChanged: null,),
                                    new Text( '(১২) দিনমজুর',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionBegging,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionBegging, onChanged: null,),
                                    new Text('(১৩) ভিক্ষাবৃত্তি',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionArtist,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionArtist, onChanged: null,),
                                    new Text( '(১৪) শিল্পী',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionUnemployed,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionUnemployed, onChanged: null,),
                                    new Text('(১৫) বেকার',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionEducation,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionEducation, onChanged: null,),
                                    new Text( '(১৬) লেখাপড়া',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                    !model.selectedProfessionNoNeed?
                                    Checkbox(
                                      value: model.selectedProfessionOther,onChanged: (bool? value) {  },

                                    ):Checkbox(value: model.selectedProfessionOther, onChanged: null,),
                                    new Text('(৯) অন্যান্য',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                model.selectedProfessionOther?
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                        semanticLabel: S.of(context).threeOfFour,
                                        viewModel: model,
                                        controller: model.txtProfessionEnglish,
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
                                        semanticLabel: S.of(context).threeOfFour,
                                        viewModel: model,
                                        controller: model.txtProfessionBangla,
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
                                Text('১৯. বার্ষিক আয়',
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
                                      value: 86,
                                      groupValue: model.selectedAnnualIncome, onChanged: (int? value) {  },

                                    ),
                                    new Text('(১) প্রযোজ্য নয়',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 87,
                                      groupValue: model.selectedAnnualIncome,onChanged: (int? value) {  },

                                    ),
                                    new Text( '(২) নাই',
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
                                      value: 88,
                                      groupValue: model.selectedAnnualIncome,onChanged: (int? value) {  },

                                    ),
                                    new Text('(৩) টা ২৪,০০০ এর নিচে',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 89,
                                      groupValue: model.selectedAnnualIncome,onChanged: (int? value) {  },

                                    ),
                                    new Text('(৪) টা ২৪,০০০-৪৮,০০০',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 90,
                                      groupValue: model.selectedAnnualIncome,onChanged: (int? value) {  },

                                    ),
                                    new Text(' (৫) টা ৪৮,০০০-৭২,০০০',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 91,
                                      groupValue: model.selectedAnnualIncome,onChanged: (int? value) {  },

                                    ),
                                    new Text('(৬) টা ৭২,০০০-১,০৮,০০০',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 92,
                                      groupValue: model.selectedAnnualIncome,onChanged: (int? value) {  },

                                    ),
                                    new Text('(৭) টা ১,০৮,০০০-২,৪০,০০০',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 93,
                                      groupValue: model.selectedAnnualIncome,onChanged: (int? value) {  },

                                    ),
                                    new Text('(৮)টা ২,৪০,০০০ এবং তদূর্ধ্ব',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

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
                      model.submit(S.of(context));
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
