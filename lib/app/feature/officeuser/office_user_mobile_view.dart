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
import '../../widgets/no_records_found.dart';
import 'office_user_vm.dart';
import 'dart:math' as math;

class OfficeUserMobileView extends BasePageViewWidget<OfficeUserVM> {

  @override
  Widget build(BuildContext context, OfficeUserVM model) {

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
            model.userList != null && model.userList.isNotEmpty?
            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: model.userList.length,
              itemBuilder: (context, i) {
                return RecordItemCard(model: model,item: model.userList[i],);
              },
            ): NoRecordsFound()
          ],
        ),
      ),
    );
  }
}

class SearchCard extends StatelessWidget {

  final OfficeUserVM model;

  SearchCard(this.model);



  @override
  Widget build(BuildContext context) {

    void unFocus(){
      FocusScope.of(context).unfocus();
      FocusScope.of(context).requestFocus(new FocusNode());
    }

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
                              Text('ইউজার নাম (ইংরেজি)',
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
                              controller: model.userNameTextController,
                              labelText: '',
                              hintText: 'নাম (ইংরেজি)',
                              maxLength: 16,
                              width: double.infinity,
                              autofocus: false,
                              readOnly: false,
                              inputType: TextInputType.text,
                            ),
                          ),
                          /* Role ID */
                          /* Type */
                          Padding(
                            padding: const EdgeInsets.only(top: 16,),
                            child: Text('পদবী',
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
                                      unFocus();
                                      model.selectedRoleId= value;
                                    },
                                    hint: Text('${model.initRoleId}'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                     value: model.selectedRoleId,
                                    items: model.roleId.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                  ),
                                ),
                              ),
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
                                    onChanged: (ItemData? value) {
                                      unFocus();
                                      model.selectedDivisionDataPerAd = value;
                                      model.getDistrictData(value?.itemCode??'');
                                    },
                                    hint: Text('${model.user.divisionName}'),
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
                                    onChanged: (ItemData? value) {
                                      model.selectedDistrictDataPerAd = value;
                                    },
                                    hint: Text('${model.user.districtName}'),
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
                                    onChanged: (ItemData? value) {
                                      model.selectedMcuDataType= value;
                                      if(model.selectedDistrictDataPerAd!=null) {
                                        model.getMCUData(model.selectedDistrictDataPerAd?.itemCode??'',value?.itemCode??'');
                                      }
                                    },
                                    hint: Text('${model.user.mcuType}'),
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    ),
                                     value: model.selectedMcuDataType,
                                    items: model.mcuDataType.map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),

                                  ),
                                ),
                              ),
                            ),
                          ),
                          /* MCU / city  */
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
                                    onChanged: (ItemData? value) {
                                      model.selectedMCUDataPerAd = value;
                                    },
                                    hint: Text('${model.user.mcuName}'),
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

class RecordItemCard extends StatelessWidget {

  final OfficeUserInfo item;
  final OfficeUserVM model;

  RecordItemCard({required this.model,required this.item});

  @override
  Widget build(BuildContext context) {

    double fixPadding = 10.0;
    double width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child:Container(
          width: width - ((fixPadding * 2) + 100.0),
          padding: EdgeInsets.only(left: 6,right: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.all(fixPadding),
                    child: Text(
                      "UserName : ${item.userName}",
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.black,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: fixPadding, right: fixPadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //mainAxisAlignment: MainAxisAlignment.start,
                  //crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Mobile No  : ${item.mobileNumber}",
                      style: TextStyle(
                        fontSize: 17.0,
                        color: Colors.black,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.normal,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    InkWell(
                        onTap:(){
                          model.onClickCallButton(item.mobileNumber??'');
                        },
                        child: Icon(Icons.phone,size: 25,)
                    )

                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                    top: fixPadding,
                    bottom: fixPadding,
                    left: fixPadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Flexible(
                      child: Text(
                        item.office??'',
                        style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.black,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
