import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section4data_vm.dart';

class EditSection4MobileView extends BasePageViewWidget<EditSection4VM> {
  @override
  Widget build(BuildContext context, EditSection4VM model) {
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
                  child: Text('5 / 6',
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
                        child: Text('[ সেকশন-৪ : ডাক্তার/কনসালট্যান্ট কর্তৃক]',
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                      SizedBox(height: 8,),
                      //46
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
                                  text: '৪৬. প্রতিবন্ধিতার ধরন {কোড ১১ (বহুমাত্রিকপ্রতিবন্ধী) হলে ৪৮-এ নির্দিষ্ট করতে হবে}',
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
                                    new Radio(
                                      value: 94,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value){
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(০১) অটিজম',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 95,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text( '(০২) শারীরিক প্রতিবন্ধিতা',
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
                                      value: 96,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    Flexible(
                                      child: new Text('(০৩) দীর্ঘস্থায়ী মানসিক অসুস্থতাজানিত প্রতিবন্ধিতা ',
                                        style: new TextStyle(fontSize: 16.0),
                                      ),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 97,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(০৪) দৃষ্টিপ্রতিবন্ধিতা ',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 98,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(০৫) বাকপ্রতিবন্ধিতা',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 99,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(০৬) বুদ্ধি প্রতিবন্ধিতা',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 100,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(০৭) শ্রবণ প্রতিবন্ধিতা',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 101,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(০৮) শ্রবণদৃষ্টি প্রতিবন্ধিতা',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 102,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(১০) সেরিব্রালপালসি ',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 103,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(১১) বহুমাত্রিক প্রতিবন্ধিতা',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 104,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(১২) ডাউন সিনড্রম',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    new Radio(
                                      value: 105,
                                      groupValue: model.selectedDisabilityTypeId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDisabilityTypeId = value as int?;
                                      },
                                    ),
                                    new Text('(৯) অন্যান্য',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                                model.selectedDisabilityTypeId==105?
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 05,
                                      ),
                                      child: AppTextField(
                                                                                // TODO(a11y): name derived from the field - confirm wording.
semanticLabel: 'Disability Type, English',
                                        viewModel: model,
                                        controller: model.txtDisabilityTypeEnglish,
                                        labelText: 'Enter English Text',
                                        hintText: 'Enter English Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: model.apiSaveOfficePwdData.viewOnly,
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
                                                                                // TODO(a11y): name derived from the field - confirm wording.
semanticLabel: 'Disability Type, Bengali',
                                        viewModel: model,
                                        controller: model.txtDisabilityTypeBangla,
                                        labelText: 'Enter Bangla Text',
                                        hintText: 'Enter Bangla Text',
                                        width: double.infinity,
                                        autofocus: false,
                                        readOnly: model.apiSaveOfficePwdData.viewOnly,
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
                      //47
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
                                  text: '৪৭. প্রতিবন্ধিতার মাত্রা',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:'*',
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
                                      value: 106,
                                      groupValue: model.selectedDegreeofDisabilityId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDegreeofDisabilityId = value as int;
                                      },

                                    ),
                                    new Text('(১) মৃদু',
                                      style: new TextStyle(fontSize: 16.0),
                                    ),
                                    new Radio(
                                      value: 107,
                                      groupValue: model.selectedDegreeofDisabilityId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDegreeofDisabilityId = value as int;
                                      },
                                    ),
                                    new Text( '(২) মাঝারি',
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
                                      value: 108,
                                      groupValue: model.selectedDegreeofDisabilityId,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedDegreeofDisabilityId = value as int;
                                      },
                                    ),
                                    new Text('(৩) তীব্র',
                                      style: new TextStyle(fontSize: 16.0),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16,),
                      model.selectedDisabilityTypeId != 103?Container(width: 0,height: 0,):
                      //48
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
                                  text: '৪৮. বহুমাত্রিক/একাধিক প্রতিবন্ধিতার ক্ষেত্রে ধরন ও মাত্রার কোড নির্দিষ্ট করুন',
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
                            SizedBox(height: 10,),
                            IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text( 'ধরন',
                                          style: new TextStyle(
                                            fontSize: 16.0,
                                          ),
                                        ),
                                        Container(
                                          color: Colors.white,
                                          child: DropdownButtonHideUnderline(
                                            child: DecoratedBox(
                                              decoration: ShapeDecoration(
                                                color: Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                                                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
                                                child: DropdownButton<ItemData>(
                                                  isDense: false,
                                                  isExpanded: true,
                                                  itemHeight: 50,
                                                  hint: Text(""),
                                                  onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                                    model.disabilityType1 = value!;
                                                  },
                                                  value: model.disabilityType1,
                                                  items: model.disabilityTypes.map((ItemData e) =>
                                                      DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text( 'মাত্রা',
                                          style: new TextStyle(
                                            fontSize: 16.0,
                                          ),
                                        ),
                                        Container(
                                          color: Colors.white,
                                          child: DropdownButtonHideUnderline(
                                            child: DecoratedBox(
                                              decoration: ShapeDecoration(
                                                color: Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                                                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
                                                child: DropdownButton<ItemData>(
                                                  isDense: false,
                                                  isExpanded: true,
                                                  itemHeight: 50,
                                                  hint: Text(""),
                                                  onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                                    model.disabilityDegree1 = value!;
                                                  },
                                                  value: model.disabilityDegree1,
                                                  items: model.disabilityDegrees.map((ItemData e) =>
                                                      DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10,),
                            IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text( 'ধরন',
                                          style: new TextStyle(
                                            fontSize: 16.0,
                                          ),
                                        ),
                                        Container(
                                          color: Colors.white,
                                          child: DropdownButtonHideUnderline(
                                            child: DecoratedBox(
                                              decoration: ShapeDecoration(
                                                color: Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                                                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
                                                child: DropdownButton<ItemData>(
                                                  isDense: false,
                                                  isExpanded: true,
                                                  itemHeight: 50,
                                                  hint: Text(""),
                                                  onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                                    model.disabilityType2 = value!;
                                                  },
                                                  value: model.disabilityType2,
                                                  items: model.disabilityTypes.map((ItemData e) =>
                                                      DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text( 'মাত্রা',
                                          style: new TextStyle(
                                            fontSize: 16.0,
                                          ),
                                        ),
                                        Container(
                                          color: Colors.white,
                                          child: DropdownButtonHideUnderline(
                                            child: DecoratedBox(
                                              decoration: ShapeDecoration(
                                                color: Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                                                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
                                                child: DropdownButton<ItemData>(
                                                  isDense: false,
                                                  isExpanded: true,
                                                  itemHeight: 50,
                                                  hint: Text(""),
                                                  onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                                    model.disabilityDegree2 = value!;
                                                  },
                                                  value: model.disabilityDegree2,
                                                  items: model.disabilityDegrees.map((ItemData e) =>
                                                      DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10,),
                            IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text( 'ধরন',
                                          style: new TextStyle(
                                            fontSize: 16.0,
                                          ),
                                        ),
                                        Container(
                                          color: Colors.white,
                                          child: DropdownButtonHideUnderline(
                                            child: DecoratedBox(
                                              decoration: ShapeDecoration(
                                                color: Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                                                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
                                                child: DropdownButton<ItemData>(
                                                  isDense: false,
                                                  isExpanded: true,
                                                  itemHeight: 50,
                                                  hint: Text(""),
                                                  onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                                    model.disabilityType3 = value!;
                                                  },
                                                  value: model.disabilityType3,
                                                  items: model.disabilityTypes.map((ItemData e) =>
                                                      DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text( 'মাত্রা',
                                          style: new TextStyle(
                                            fontSize: 16.0,
                                          ),
                                        ),
                                        Container(
                                          color: Colors.white,
                                          child: DropdownButtonHideUnderline(
                                            child: DecoratedBox(
                                              decoration: ShapeDecoration(
                                                color: Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                                                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
                                                child: DropdownButton<ItemData>(
                                                  isDense: false,
                                                  isExpanded: true,
                                                  itemHeight: 50,
                                                  hint: Text(""),
                                                  onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                                    model.disabilityDegree3 = value!;
                                                  },
                                                  value: model.disabilityDegree3,
                                                  items: model.disabilityDegrees.map((ItemData e) =>
                                                      DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                                ),
                                              ),
                                            ),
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
                      model.selectedDisabilityTypeId != 103?Container(width: 0,height: 0,):
                      SizedBox(height: 16,),
                      //49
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
                                  text: '৪৯. প্রতিবন্ধীব্যক্তির জন্য কোন ধরনের সহায়তা প্রয়োজন (প্রযোজ্যক্ষেত্রে উত্তর একাধিক হতে পারে)',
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
                                    ),]
                              ),
                            ),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedNoNeed,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = value!;
                                        if(value){
                                          model.selectedHelp2 = false;
                                          model.selectedHelp3 = false;
                                          model.selectedHelp4 = false;
                                          model.selectedHelp5 = false;
                                          model.selectedHelp6 = false;
                                          model.selectedHelp7 = false;
                                          model.selectedHelp8 = false;
                                          model.selectedHelp9 = false;
                                          model.selectedHelp10= false;
                                          model.selectedHelp11 = false;
                                          model.selectedHelp12 = false;
                                          model.selectedHelp13 = false;
                                          model.selectedHelp14 = false;
                                          model.selectedHelp15 = false;
                                        }
                                      },
                                    ),
                                    new Text( '(১) প্রয়োজন নেই',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp2,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp2 = value!;
                                      },
                                    ),
                                    new Text( '(২) লাঠি',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),

                                    Checkbox(
                                      value: model.selectedHelp3,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp3 = value!;
                                      },
                                    ),
                                    new Text( '(৩) সাদাছড়ি ',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),


                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp4,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp4 = value!;
                                      },
                                    ),
                                    new Text( '(৪) হুইল চেয়ার',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),

                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp5,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp5 = value!;
                                      },
                                    ),
                                    new Text( '(৫) ট্রাই সাইকেল',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),

                                 new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp6,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp6 = value!;
                                      },
                                    ),
                                    new Text( '(৬) ক্র্যাচ ',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                    Checkbox(
                                      value: model.selectedHelp7,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp7 = value!;
                                      },
                                    ),
                                    new Text( '(৭) ট্রলি',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp8,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp8 = value!;
                                      },
                                    ),
                                    new Text( '(৮) ওয়াকার ',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                    Checkbox(
                                      value: model.selectedHelp10,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp10 = value!;
                                      },
                                    ),
                                    new Text( '(১০) কৃত্রিম পা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),

                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp11,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp11 = value!;
                                      },
                                    ),
                                    new Text('(১১) বিশেষ জুতা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp12,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp12 = value!;
                                      },
                                    ),
                                    new Text('(১২) কৃত্রিম হাত',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp13,
                                      onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp13 = value!;
                                      },
                                    ),
                                    new Text('(১৩) শ্রবণ যন্ত্র',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp14,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp14 = value!;
                                      },
                                    ),
                                    new Text('(১৪) সাদা/ কালো চশমা',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: model.selectedHelp15,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp15 = value!;
                                      },
                                    ),
                                    new Text('(১৫) আতশী কাঁচ',
                                      style: new TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                    Checkbox(
                                      value: model.selectedHelp9,
                                      onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                        model.selectedNoNeed = false;
                                        model.selectedHelp9 = value!;
                                      },
                                    ),
                                    new Text('(৯) অন্যান্য',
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
                      //Blood Group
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
                                  text: 'রক্তের গ্রূপ',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14),
                                  children:
                                  [
                                    TextSpan(
                                      text:' ',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    ),]
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: 12,
                              ),
                              child: Container(
                                color: Colors.white,
                                child: DropdownButtonHideUnderline(
                                  child: DecoratedBox(
                                    decoration: ShapeDecoration(
                                      color: Colors.transparent,
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(width: 1.0, style: BorderStyle.solid, color: Colors.grey),
                                        borderRadius: BorderRadius.all(Radius.circular(4.0)),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
                                      child: DropdownButton<ItemData>(
                                        isDense: false,
                                        isExpanded: true,
                                        itemHeight: 56,
                                        hint: Text(
                                            model.getBloodGroup(model.apiSaveOfficePwdData.bloodGroupID!),
                                            style: TextStyle(
                                              fontFamily: 'WorkSans',
                                              color: AppColors.black,
                                              fontSize: AppSizes.form_text_field_font_size,
                                              fontWeight: FontWeight.w300,
                                              fontStyle: FontStyle.normal,
                                            )
                                        ),
                                        onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                          model.selectedBloodGroup = value!;
                                        },
                                        value: model.selectedBloodGroup,
                                        items: model.bloodGroup.map((ItemData e) =>
                                           DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),

                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8,),
                      //Doctor Information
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
                                  text: 'Doctor\'s Registration No (English)',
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
                                    ),]
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: 05,
                              ),
                              child: Container(
                                color: Colors.white,
                                child: AppTextField(
                                                                    // TODO(a11y): name derived from the field - confirm wording.
semanticLabel: 'Doctor Registration Number, English',
                                  viewModel: model,
                                  controller: model.doctorRegiNoEng,
                                  labelText: '',
                                  hintText: '',
                                  width: double.infinity,
                                  autofocus: false,
                                  readOnly: model.apiSaveOfficePwdData.viewOnly,
                                  inputType: TextInputType.number,
                                  suffixIcon: Container(
                                    margin: EdgeInsets.only(right: 3.0),
                                    child: AppButton(
                                      onPressed:(BaseVM buttonVM) async {
                                        if(!model.apiSaveOfficePwdData.viewOnly!) {
                                          FocusScope.of(context).unfocus();
                                          FocusScope.of(context).requestFocus(new FocusNode());
                                          buttonVM.setBusy(true);
                                          await model.searchDoctor();
                                          buttonVM.setBusy(false);
                                        }
                                      },
                                      height: 30,
                                      width: 30,
                                      child: Center(
                                        child: Icon(Icons.search,color: Colors.white,size: 22,),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height:20),
                            RichText(
                              text: TextSpan(
                                  text: 'ডাক্তারের রেজিস্ট্রেশন নম্বর (বাংলা)',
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
                                    ),]
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: 05,
                              ),
                              child: Container(
                                color: Colors.white,
                                child: AppTextField(
                                                                    // TODO(a11y): name derived from the field - confirm wording.
semanticLabel: 'Doctor Registration Number, Bengali',
                                  viewModel: model,
                                  controller: model.doctorRegiNoBng,
                                  labelText: '',
                                  hintText: '',
                                  width: double.infinity,
                                  autofocus: false,
                                  readOnly: model.apiSaveOfficePwdData.viewOnly,
                                  inputType: TextInputType.text,
                                ),
                              ),
                            ),
                            SizedBox(height:20),
                            RichText(
                              text: TextSpan(
                                  text: 'Doctor\'s Name (English)',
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
                                    ),]
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: 05,
                              ),
                              child: Container(
                                color: Colors.white,
                                child: AppTextField(
                                                                    // TODO(a11y): name derived from the field - confirm wording.
semanticLabel: 'Doctor Name, English',
                                  viewModel: model,
                                  controller: model.doctorNameEng,
                                  labelText: '',
                                  hintText: '',
                                  width: double.infinity,
                                  autofocus: false,
                                  readOnly: model.apiSaveOfficePwdData.viewOnly,
                                  inputType: TextInputType.text,
                                ),
                              ),
                            ),
                            SizedBox(height:20),
                            RichText(
                              text: TextSpan(
                                  text: 'ডাক্তারের নাম (বাংলা)',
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
                                    ),]
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: 05,
                              ),
                              child: Container(
                                color: Colors.white,
                                child: AppTextField(
                                                                    // TODO(a11y): name derived from the field - confirm wording.
semanticLabel: 'Doctor Name, Bengali',
                                  viewModel: model,
                                  controller: model.doctorNameBng,
                                  labelText: '',
                                  hintText: '',
                                  width: double.infinity,
                                  autofocus: false,
                                  readOnly: model.apiSaveOfficePwdData.viewOnly,
                                  inputType: TextInputType.text,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 8,),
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
                      FocusScope.of(context).unfocus();
                      FocusScope.of(context).requestFocus(new FocusNode());
                      //buttonVM.setBusy(true);
                      model.unFocus(context);
                      model.submit( S.of(context));
                      //buttonVM.setBusy(false);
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
