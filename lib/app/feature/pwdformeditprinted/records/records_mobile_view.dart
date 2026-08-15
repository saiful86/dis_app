import 'package:dis_mobile/app/feature/pwdformeditprinted/records/records_vm.dart';
import 'package:dis_mobile/app/helpers/format_data.dart';
import 'package:dis_mobile/app/model/pwd_record_item.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'dart:math' as math;

import '../../../widgets/no_records_found.dart';

class PrintedEditRecordsMobileView extends BasePageViewWidget<PrintedEditRecordsVM> {

  @override
  Widget build(BuildContext context, PrintedEditRecordsVM model) {
    return SafeArea(
      child: SingleChildScrollView(
        //physics: BouncingScrollPhysics(),
        //physics: NeverScrollableScrollPhysics(),
        physics: ScrollPhysics(),
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SearchCard(model),
            model.forwardedRecords.isEmpty?Container( height:0,width:0):
            Container(
              color: Colors.white,
              height: 70,
              margin: EdgeInsets.only(left: 16,right: 16,top: 16,bottom: 0),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                       /* 'ডিসপ্লেতে ${DataFormat.convertEngToBngDigit(model.startDisplayCount.toString()) } - ${DataFormat.convertEngToBngDigit(model.endDisplayCount.toString())}  মোট রেকর্ডস  ${DataFormat.convertEngToBngDigit(model.totalRecords.toString())}',*/
                        'ডিসপ্লেতে ${DataFormat.convertEngToBngDigit(model.startDisplayCount.toString()) } - '
                            '${model.totalRecords > model.endDisplayCount? DataFormat.convertEngToBngDigit(model.endDisplayCount.toString()) : DataFormat.convertEngToBngDigit(model.totalRecords.toString())}  '
                            'মোট রেকর্ডস  ${DataFormat.convertEngToBngDigit(model.totalRecords.toString())}',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w300
                        ),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Container(
                      margin: const EdgeInsets.only(top: 3.0,bottom: 3.0),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey)
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'পূর্ববর্তী',
                            icon: Icon(Icons.navigate_before_rounded),
                            onPressed:model.startDisplayCount > 1?(){
                              model.previousRecord();
                            }:null,
                          ),
                          Text('|'),
                          IconButton(
                            tooltip: 'পরবর্তী',
                            icon: Icon(Icons.navigate_next_rounded),
                            onPressed: model.endDisplayCount < model.totalRecords?(){
                              model.nextRecord();
                            }:null,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            model.forwardedRecords != null && model.forwardedRecords.isNotEmpty?
            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: model.forwardedRecords.length,
              itemBuilder: (context, i) {
                return RecordItemCard(model: model,item: model.forwardedRecords[i],);
              },
            ): NoRecordsFound()
          ],
        ),
      ),
    );
  }

}

class SearchCard extends StatelessWidget {

  final PrintedEditRecordsVM model;

  SearchCard(this.model);

  @override
  Widget build(BuildContext context) {

    return ExpandableNotifier(
        controller: model.expandableController,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: ScrollOnExpand(
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: <Widget>[
                  ExpandablePanel(
                    theme: const ExpandableThemeData(
                      headerAlignment: ExpandablePanelHeaderAlignment.center,
                      tapBodyToExpand: false,
                      tapBodyToCollapse: false,
                      tapHeaderToExpand: true,
                      hasIcon: false,
                    ),
                    header: Container(
                      color: Colors.indigoAccent,
                      height: 55,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          children: [
                            ExpandableIcon(
                              theme: const ExpandableThemeData(
                                expandIcon: Icons.add,
                                collapseIcon: Icons.remove,
                                iconColor: Colors.white,
                                iconSize: 28.0,
                                iconRotationAngle: math.pi / 2,
                                iconPadding: EdgeInsets.only(right: 5),
                                hasIcon: false,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                "অনুসন্ধান",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    collapsed: Container(),
                    expanded: Container(
                      margin: EdgeInsets.only(
                        left: 16,
                        right: 16,
                        top: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /* Name */
                          Row(
                            children: [
                              Text('নাম (ইংরেজি)',
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                ),
                              ),
                              RichText(
                                  text:  TextSpan(
                                    text:' ',
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 16.0),
                                  )
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 05,
                            ),
                            child: AppTextField(
                              viewModel: model,
                              controller: model.nameOfPWDEng,
                              labelText: '',
                              hintText: 'নাম (ইংরেজি)',
                              maxLength: 50,
                              width: double.infinity,
                              autofocus: false,
                              readOnly: false,
                              inputType: TextInputType.text,
                            ),
                          ),
                          /* Form ID */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: Row(
                              children: [
                                Text('ফর্ম আইডি',
                                    style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    )
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' ',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 05,
                            ),
                            child: AppTextField(
                              viewModel: model,
                              controller: model.formID,
                              labelText: '',
                              hintText: 'ফর্ম আইডি',
                              maxLength: 30,
                              width: double.infinity,
                              autofocus: false,
                              inputType: TextInputType.text,
                            ),
                          ),
                          /* PWD ID / DIS ID */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: Row(
                              children: [
                                Text('PWD ID / DIS ID',
                                    style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    )
                                ),
                                RichText(
                                    text:  TextSpan(
                                      text:' ',
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 16.0),
                                    )
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 05,
                            ),
                            child: AppTextField(
                              viewModel: model,
                              controller: model.pwdId,
                              labelText: '',
                              hintText: 'PWD ID / DIS ID',
                              maxLength: 30,
                              width: double.infinity,
                              autofocus: false,
                              inputType: TextInputType.text,
                            ),
                          ),
                          /* Division*/
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: Text(S.of(context).perDivisionBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 12,
                            ),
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
                                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                                  child: DropdownButton<ItemData>(
                                    isDense: true,
                                    isExpanded: true,
                                    itemHeight : AppSizes.DropdownButtonHeight,
                                    /*onChanged: (ItemData value) {
                                      model.selectedDivisionDataPerAd = value;
                                      model.getDistrictData(value.itemCode);
                                    },*/
                                    hint: Text('${model.user.divisionName}'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                    items: [],
                                    onChanged: (ItemData? value) {  },
                                    /*value: model.selectedDivisionDataPerAd,
                                    items: model.divisionData.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                                  */
                                  ),
                                ),
                              ),
                            ),
                          ),
                          /* District */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: Text(S.of(context).perDistrictBL,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 12,
                            ),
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
                                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                                  child: DropdownButton<ItemData>(
                                    isDense: true,
                                    isExpanded: true,
                                    itemHeight : AppSizes.DropdownButtonHeight,
                                    /*onChanged: (ItemData value) {
                                      model.selectedDistrictDataPerAd = value;
                                      // model.getMCUData(value.itemCode);
                                    },*/
                                    hint: Text('${model.user.districtName}'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                    items: [],
                                    onChanged: (ItemData? value) {  },
                                   /* value: model.selectedDistrictDataPerAd,
                                    items: model.districtData.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                                  */
                                  ),
                                ),
                              ),
                            ),
                          ),
                          /* Type */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: Text(S.of(context).perTypeBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 12,
                            ),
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
                                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                                  child: DropdownButton<ItemData>(
                                    isDense: true,
                                    isExpanded: true,
                                    itemHeight : AppSizes.DropdownButtonHeight,
                                    /*onChanged: (ItemData value) {
                                      model.selectedMCUDataTypePerAd= value;
                                      if(model.selectedDistrictDataPerAd!=null) {
                                        model.getMCUData(model.selectedDistrictDataPerAd.itemCode,value.itemCode);
                                      }
                                    },*/
                                    hint: Text('${model.user.mcuType}'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                    items: [],
                                    onChanged: (ItemData? value) {  },
                                   /* value: model.selectedMCUDataTypePerAd,
                                    items: model.mcuDataType.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                                  */
                                  ),
                                ),
                              ),
                            ),
                          ),
                          /* Upazila */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: Text(S.of(context).perCityBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 12,
                            ),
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
                                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                                  child: DropdownButton<ItemData>(
                                    isDense: true,
                                    isExpanded: true,
                                    itemHeight : AppSizes.DropdownButtonHeight,
                                    /*onChanged: (ItemData value) {
                                      model.selectedMCUDataPerAd = value;
                                      if(model.selectedMCUDataTypePerAd.itemCode=='CityCorp'){
                                        model.getWardData(model.selectedDistrictDataPerAd.itemCode,value.itemCode,'0');
                                      }else{
                                        model.getUMData(model.selectedDistrictDataPerAd.itemCode,value.itemCode);
                                      }
                                    },*/
                                    hint: Text('${model.user.mcuName}'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                    items: [],
                                    onChanged: (ItemData? value) {  },
                                   /* value: model.selectedMCUDataPerAd,
                                    items: model.mcuData.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                                  */
                                  ),
                                ),
                              ),
                            ),
                          ),
                          /* Union */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: Text(S.of(context).perUnionBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 12,
                            ),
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
                                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                                  child: DropdownButton<ItemData>(
                                    isDense: true,
                                    isExpanded: true,
                                    itemHeight : AppSizes.DropdownButtonHeight,
                                    onChanged: (ItemData? value) {
                                      model.selectedUMDataPerAd = value!;
                                      model.getWardData(model.user.districtCode??'',model.user.mcuCode??'',value.itemCode??'');
                                    },
                                    hint: Text(""),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                    value: model.selectedUMDataPerAd,
                                    items: model.umData.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          /* Ward */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: Text(S.of(context).perWardBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 12,
                            ),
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
                                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                                  child: DropdownButton<ItemData>(
                                    isDense: true,
                                    isExpanded: true,
                                    itemHeight : AppSizes.DropdownButtonHeight,
                                    onChanged: (ItemData? value) {
                                      model.selectedWardDataPerAd = value!;

                                    },
                                    hint: Text(""),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                    value: model.selectedWardDataPerAd,
                                    items: model.wardData.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Container(
                            alignment: Alignment.bottomRight,
                            margin: EdgeInsets.only(
                              top: 20,
                              bottom: 16,
                            ),
                            child: AppButton(
                              model: model,
                              onPressed: (BaseVM buttonVM) async {
                               // buttonVM.setBusy(true);
                                model.search();
                               // buttonVM.setBusy(false);
                              },
                              height: 50,
                              width: 140,
                              child: Center(
                                child: Row(
                                  children :[
                                    RotatedBox(quarterTurns:1,child: Icon(Icons.search,color: Colors.white)),
                                    SizedBox(width: 5,),
                                    Text(
                                      'অনুসন্ধান',
                                      style: TextStyle(
                                        color: AppColors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FontStyle.normal,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}

class RecordItemCard extends StatelessWidget {

  final PwdRecordItem item;
  final PrintedEditRecordsVM model;

  RecordItemCard({required this.model,required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child:Container(
          margin: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /* Form Id */
              Container(
                height: 40.0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('ফর্ম আইডি  ',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 16,
                      ),
                    ),
                    Text('${item.formID}',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                height: 20,
                thickness: 2,
              ),
              /* Name Bangla */
              Container(
                height: 40.0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('নাম (বাংলায়)  ',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                    ),
                    Text('${item.nameBng}',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                height: 20,
                thickness: 2,
              ),
              /* Name English */
              Container(
                height: 40,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('নাম (ইংরেজি)  ',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                    ),
                    Text('${item.nameEng}',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                height: 20,
                thickness: 2,
              ),
              /* Father Name */
              Container(
                height: 40.0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('পিতার নাম',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                    ),
                    Text('${item.fatherName}',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                height: 20,
                thickness: 2,
              ),
              /* Mother Name */
              Container(
                height: 40.0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('মাতার নাম',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                    ),
                    Text('${item.motherName}',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                height: 20,
                thickness: 2,
              ),
              /* Button */
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    alignment: Alignment.bottomRight,
                    margin: EdgeInsets.only(
                      top: 10,
                      bottom: 6,
                    ),
                    child: AppButton(
                      model: model,
                      onPressed: (BaseVM buttonVM) async {
                        buttonVM.setBusy(true);
                        await model.viewRecord(item.formID??'');
                        buttonVM.setBusy(false);
                      },
                      height: 50,
                      width: 110,
                      child: Center(
                        child: Row(
                          children :[
                            Icon(Icons.remove_red_eye_outlined,color: Colors.white),
                            SizedBox(width: 5,),
                            Text(
                              'দেখুন',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontStyle: FontStyle.normal,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.bottomRight,
                    margin: EdgeInsets.only(
                      top: 10,
                      bottom: 6,
                    ),
                    child: AppButton(
                      //model: model,
                      onPressed: (BaseVM buttonVM) async {
                        buttonVM.setBusy(true);
                        await model.approveRecord(item.formID??'');
                        buttonVM.setBusy(false);
                      },
                      height: 50,
                      width: 140,
                      child: Center(
                        child: Row(
                          children :[
                            Icon(Icons.check_circle_outline,color: Colors.white),
                            SizedBox(width: 5,),
                            Text(
                              'এডিট করুন',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontStyle: FontStyle.normal,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  _showDialog(context) async {
    return showDialog(
        context: context,
        builder: (context) =>
            AlertDialog(
              title: Text('আপনি কি নিশ্চিত?'),
              content: Text('ফরম কি দাখিল করতে চান?',style: TextStyle(fontSize: 16),),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(false);
                    },
                    child: Text('না',style: TextStyle(fontSize: 16))),
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(true);
                    },
                    child: Text('হ্যা',style: TextStyle(fontSize: 16))),
              ],
            ));
  }

}