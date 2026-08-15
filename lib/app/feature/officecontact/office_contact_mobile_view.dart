import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/helpers/format_data.dart';
import 'package:dis_mobile/app/helpers/static_fields.dart';
import 'package:dis_mobile/app/model/office_user_info.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import '../../../data/model/office_contact_data.dart';
import 'office_contact_vm.dart';
import 'dart:math' as math;

class OfficeContactMobileView extends BasePageViewWidget<OfficeContactVM> {

  @override
  Widget build(BuildContext context, OfficeContactVM model) {

    double fixPadding = 12.0;
    double width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: SingleChildScrollView(
        //physics: BouncingScrollPhysics(),
        //physics: NeverScrollableScrollPhysics(),
        physics: ScrollPhysics(),
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SearchCard(model),
            model.userList.isEmpty?Container( height:0,width:0):
            Container(
              color: Colors.white,
              height: 70,
              margin: EdgeInsets.only(left: 16,right: 16,top: 16,bottom: 0),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 3.0,bottom: 3.0),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.white70)
                      ),

                    ),
                  ],
                ),
              ),
            ),
          model.isVisible?Card(
             color: Colors.indigoAccent.withOpacity(0.8),
              margin: EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                      padding: EdgeInsets.only(left: fixPadding,top: fixPadding,bottom: fixPadding),
                      child: RichText(
                        text: TextSpan(
                          text:  "অফিস : ",
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.orange,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                          ),
                          children: <TextSpan>[
                            TextSpan(text:  '${model.officeContactData?.office}', style: TextStyle(
                              fontSize: 16.0,
                              color: Colors.white,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w500,
                            )),
                          ],
                        ),
                      )
                  ),
                  //model.officeContactData?.mobile!=""?
                  Padding(
                      padding: EdgeInsets.only(left: fixPadding,bottom: fixPadding),
                      child: RichText(
                        text: TextSpan(
                          text:  "মোবাইল : ",
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.orange,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                          ),
                          children: <TextSpan>[
                            TextSpan(text:  '${model.officeContactData?.mobile}', style: TextStyle(
                              fontSize: 16.0,
                              color: Colors.white,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w500,
                            )),
                          ],
                        ),
                      )
                  ),//:SizedBox.shrink(),
                  //model.officeContactData?.email!=""?
                  Padding(
                      padding: EdgeInsets.only(left: fixPadding,bottom: fixPadding),
                      child: RichText(
                        text: TextSpan(
                          text:  "ইমেইল : ",
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.orange,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                          ),
                          children: <TextSpan>[
                            TextSpan(text:  '${model.officeContactData?.email}', style: TextStyle(
                              fontSize: 16.0,
                              color: Colors.white,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w500,
                            )),
                          ],
                        ),
                      )
                  ),//:SizedBox.shrink(),
                 // model.officeContactData?.address!=""?
                  Padding(
                      padding: EdgeInsets.only(left: fixPadding,top: fixPadding,bottom: fixPadding),
                      child: RichText(
                        text: TextSpan(
                          text:  "এড্রেস : ",
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.orange,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                          ),
                          children: <TextSpan>[
                            TextSpan(text:  '${model.officeContactData?.address}', style: TextStyle(
                              fontSize: 16.0,
                              color: Colors.white,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w500,
                            )),
                          ],
                        ),
                      )
                  )//:SizedBox.shrink(),
                ],
              ),
            ):SizedBox.shrink(),
          /*  ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: model.officeContactList.length,
              itemBuilder: (context, i) {
                return*//* model.officeContactList != null
                    ?*//* RecordItemCard(model: model,item: model.officeContactList[i],);
                *//*    : Container(
                  height: 0,
                  width: 0,
                );*//*
              },
            )*/
          ],
        ),
      ),
    );
  }
}

class SearchCard extends StatelessWidget {

  final OfficeContactVM model;

  SearchCard(this.model);



  @override
  Widget build(BuildContext context) {

    void unFocus(){
      FocusScope.of(context).unfocus();
      FocusScope.of(context).requestFocus(new FocusNode());
    }

    return ExpandableNotifier(
        controller: model.expandableController,
       // initialExpanded: true,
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
                          /* Division*/
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: RichText(
                              text: TextSpan(
                                text: S.of(context).perDivisionBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                ),
                                children: const <TextSpan>[
                                  TextSpan(text: ' *', style: TextStyle(color: Colors.red, fontSize: 16.0)),
                                ],
                              ),
                            )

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
                                    onChanged:(ItemData? value) {
                                      unFocus();
                                      model.selectedDivisionDataPerAd = value;
                                      model.getDistrictData(value?.itemCode??'');
                                    },
                                    hint: Text('বিভাগ'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                    value: model.selectedDivisionDataPerAd,
                                    items: model.divisionData.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                  ),
                                ),
                              ),
                            ),
                          ),

                          /* District */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: RichText(
                              text: TextSpan(
                                text: S.of(context).perDistrictBL,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                ),
                                children: const <TextSpan>[
                                  TextSpan(text: ' *', style: TextStyle(color: Colors.red, fontSize: 16.0)),
                                ],
                              ),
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
                                      model.selectedDistrictDataPerAd = value;
                                    },
                                    hint: Text('জেলা'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                     value: model.selectedDistrictDataPerAd,
                                    items: model.districtData.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                  ),
                                ),
                              ),
                            ),
                          ),
                          /* Type */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: RichText(
                              text: TextSpan(
                                text: S.of(context).perTypeBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                ),
                                children: const <TextSpan>[
                                  TextSpan(text: ' *', style: TextStyle(color: Colors.red, fontSize: 16.0)),
                                ],
                              ),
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
                                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.DropdownButtonHorPadding, vertical: AppSizes.DropdownButtonVerPadding),
                                  child: DropdownButton<ItemData>(
                                    isDense: true,
                                    isExpanded: true,
                                    itemHeight : AppSizes.DropdownButtonHeight,
                                    onChanged:(ItemData? value) {
                                      model.selectedMCUDataTypePerAd= value;
                                      if(model.selectedDistrictDataPerAd!=null) {
                                        model.getMCUData(model.selectedDistrictDataPerAd?.itemCode??'',value!.itemCode??'');
                                      }
                                    },
                                    hint: Text('ধরণ (সিটি কর্পোরেশন/উপজেলা/পৌরসভা)'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                    value: model.selectedMCUDataTypePerAd,
                                    items: model.mcuDataType.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                  ),
                                ),
                              ),
                            ),
                          ),
                          /* Upazila */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: RichText(
                              text: TextSpan(
                                text: S.of(context).perCityBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                ),
                                children: const <TextSpan>[
                                  TextSpan(text: ' *', style: TextStyle(color: Colors.red, fontSize: 16.0)),
                                ],
                              ),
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
                                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.DropdownButtonHorPadding, vertical: AppSizes.DropdownButtonVerPadding),
                                  child: DropdownButton<ItemData>(
                                    isDense: true,
                                    isExpanded: true,
                                    itemHeight : AppSizes.DropdownButtonHeight,
                                    onChanged: (ItemData? value) {
                                      model.selectedMCUDataPerAd = value;
                                      if(model.selectedMCUDataTypePerAd?.itemCode=='CityCorp'){
                                        model.getWardData(model.selectedDistrictDataPerAd?.itemCode??'',value!.itemCode??'','0');
                                      }else{
                                        model.getUMData(model.selectedDistrictDataPerAd?.itemCode??'',value!.itemCode??'');
                                      }
                                    },
                                    hint: Text('সিটি কর্পোরেশন/উপজেলা/পৌরসভা'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                    value: model.selectedMCUDataPerAd,
                                    items: model.mcuData.map((ItemData e) =>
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
                                unFocus();
                                model.search();
                                // buttonVM.setBusy(false);
                              },
                              height: 50,
                              width: 130,
                              child: Center(
                                child: Row(
                                  children :[
                                    RotatedBox(quarterTurns:1,child: Icon(Icons.search,color: Colors.white)),
                                    SizedBox(width: 5,),
                                    Text(
                                      'অনুসন্ধান',
                                      style: TextStyle(
                                        color: AppColors.white,
                                        fontSize: 14,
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
