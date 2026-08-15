import 'package:dis_mobile/app/feature/pwdform/intro/constants/birthplace_en.dart';
import 'package:dis_mobile/app/widgets/my_separator.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:flutter/material.dart';

import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'introdata_vm.dart';

class DoctorVerifyFormIntroMobileView extends BasePageViewWidget<DoctorVerifyFormIntroVM> {
  @override
  Widget build(BuildContext context, DoctorVerifyFormIntroVM model) {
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
                  child: Text('1 / 3',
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
                      //Name
                      Row(
                        children: [
                          Text(S.of(context).nameInEn,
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
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).nameInEn,
                          viewModel: model,
                          //controller: model.nameOfPWDEng,
                          labelText: '${model.pwdData.nameEng}',
                          hintText: '${model.pwdData.nameEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          textCapitalization: TextCapitalization.characters,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).nameInBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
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
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).nameInBl,
                          viewModel: model,
                         // controller: model.nameOfPWDBng,
                          labelText: '${model.pwdData.nameBng}',
                          hintText: '${model.pwdData.nameBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      //Nationality
                      /*Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child:Text(S.of(context).nationalityInEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).nationalityInEn,
                          viewModel: model,
                          //controller: model.nationalityEng,
                          labelText: model.pwdData.nationalityEng!=null?'${model.pwdData.nationalityEng}':'',
                          hintText: model.pwdData.nationalityEng!=null?'${model.pwdData.nationalityEng}':'',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).nationalityInBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).nationalityInBl,
                          viewModel: model,
                          //controller: model.nationalityBng,
                          labelText: '${model.pwdData.nationalityBng}',
                          hintText: '${model.pwdData.nationalityBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),*/
                      // Ethnicity
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).ethnicityInEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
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
                                itemHeight: AppSizes.DropdownButtonHeight,
                               /* onChanged: (ItemData value) {
                                  model.selectedEthnicity = value;
                                }*/
                                hint: Text(model.pwdData.ethnicityEng!=null?'${model.pwdData.ethnicityEng}':''),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ), items: [], onChanged: (ItemData? value) {  },

                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).ethnicityInBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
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
                                itemHeight: AppSizes.DropdownButtonHeight,
                                /*onChanged: (ItemData value) {
                                  model.selectedEthnicity = value;
                                },*/
                                hint: Text(model.pwdData.ethnicityBng!=null?'${model.pwdData.ethnicityBng}':''),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                items: [], onChanged: (ItemData? value) {  },
                                //value: model.selectedEthnicity,
                                /*items: model.ethnicity
                                    .map((ItemData e) => DropdownMenuItem(
                                    value: e, child: Text("${e.itemNameBng}")))
                                    .toList(),*/
                              ),
                            ),
                          ),
                        ),
                      ),
                      */
                      //MotherName
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).motherNameInEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text:' *',
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 16.0),
                                )
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).motherNameInEn,
                          viewModel: model,
                          //controller: model.motherNameEng,
                          labelText: '${model.pwdData.mothersNameEng}',
                          hintText: '${model.pwdData.mothersNameEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).motherNameInBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text:' *',
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 16.0),
                                )
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).motherNameInBl,
                          viewModel: model,
                          //controller: model.motherNameBng,
                          labelText: '${model.pwdData.mothersNameBng}',
                          hintText: '${model.pwdData.mothersNameBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      // Father Name
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).fatherNameInEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text:' *',
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 16.0),
                                )
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).fatherNameInEn,
                          viewModel: model,
                          //controller: model.fatherNameEng,
                          labelText: '${model.pwdData.fathersNameEng}',
                          hintText: '${model.pwdData.fathersNameEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).fatherNameInBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text:' *',
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 16.0),
                                )
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).fatherNameInBl,
                          viewModel: model,
                          //controller: model.fatherNameBng,
                          labelText: '${model.pwdData.fathersNameBng}',
                          hintText: '${model.pwdData.fathersNameBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      //Spouse Name
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).spouseNameInEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).spouseNameInEn,
                          viewModel: model,
                          //controller: model.spouseNameEng,
                          labelText: '${model.pwdData.spouseNameEng}',
                          hintText: '${model.pwdData.spouseNameEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).spouseNameInBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).spouseNameInBl,
                          viewModel: model,
                          //controller: model.spouseNameBng,
                          labelText: '${model.pwdData.spouseNameBng}',
                          hintText: '${model.pwdData.spouseNameBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      */
                      //Guardian Name
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).guardianNameInEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).guardianNameInEn,
                          viewModel: model,
                          //controller: model.guardianNameEng,
                          labelText: '${model.pwdData.guardianNameEng}',
                          hintText: '${model.pwdData.guardianNameEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).guardianNameInBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).guardianNameInBl,
                          viewModel: model,
                          //controller: model.guardianNameBng,
                          labelText: '${model.pwdData.guardianNameBng}',
                          hintText: '${model.pwdData.guardianNameBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      */
                      //Informer Information
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).informerNameInEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).informerNameInEn,
                          viewModel: model,
                          //controller: model.informerNameEng,
                          labelText: '${model.pwdData.providerNameEng}',
                          hintText: '${model.pwdData.providerNameEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).informerNameInBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).informerNameInBl,
                          viewModel: model,
                          //controller: model.informerNameBng,
                          labelText: '${model.pwdData.providerNameBng}',
                          hintText: '${model.pwdData.providerNameBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                       */
                      // Informer Relative
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).informerRelationInEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).informerRelationInEn,
                          viewModel: model,
                          //controller: model.relationEng,
                          labelText: '${model.pwdData.providerRelationEng}',
                          hintText: '${model.pwdData.providerRelationEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).informerRelationBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).informerRelationBl,
                          viewModel: model,
                          //controller: model.relationBng,
                          labelText: '${model.pwdData.providerRelationBng}',
                          hintText: '${model.pwdData.providerRelationBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      */
                      //Mobile No
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).guardianMobileNo,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).guardianMobileNo,
                          viewModel: model,
                          //controller: model.mobileNo,
                          labelText: '${model.pwdData.guardianInfoMobile}',
                          hintText: '${model.pwdData.guardianInfoMobile}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.phone,
                        ),
                      ),
                       */
                      //Email
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).emailAddress,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).emailAddress,
                          viewModel: model,
                          //controller: model.emailAddress,
                          labelText: '${model.pwdData.guardianinfoemail}',
                          hintText: '${model.pwdData.guardianinfoemail}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),

                      SizedBox(height: 20,),
                      MySeparator(),
                       */
                      // Date of Birth information
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).dateOfBirthInfoEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10,),
                        child: Text(S.of(context).dateOfBirthInfoBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).dateOfBirth,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text:' *',
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 16.0),
                                )
                            )
                          ],
                        ),
                      ),
                      InkWell(
                        //onTap: ()=>model.selectDate(context),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 05,
                          ),
                          child: IgnorePointer(
                            child: AppTextField(
                              semanticLabel: S.of(context).dateOfBirth,
                              viewModel: model,
                              readOnly: true,
                              //controller: model.dateOfBirth,
                              labelText: '${model.pwdData.dateOfBirth}',
                              hintText: '${model.pwdData.dateOfBirth}',
                              maxLength: 16,
                              width: double.infinity,
                              autofocus: false,
                              suffixIcon:  IconButton(
                                tooltip: 'তারিখ নির্বাচন করুন',
                                onPressed: () => print('date'),
                                icon: Icon(Icons.date_range),
                              ),
                              inputType: TextInputType.text,
                            ),
                          ),
                        ),
                      ),
                       */
                      // Age
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).ageEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).ageEn,
                          viewModel: model,
                          //controller: model.ageEng,
                          labelText: '${model.pwdData.ageEng}',
                          hintText: '${model.pwdData.ageEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).ageBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).ageBl,
                          viewModel: model,
                          //controller: model.ageBng,
                          labelText: '${model.pwdData.ageBng}',
                          hintText: '${model.pwdData.ageBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                       */
                      //Birthplace
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).birthplaceEn+" ("+S.of(context).birthplaceBl+")",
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
                              child: DropdownButton<BirthplaceEn>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight: AppSizes.DropdownButtonHeight,
                                /*onChanged: (BirthplaceEn value) {
                                  model.selectedBirthplaceEn = value;
                                  //FocusScope.of(context).unfocus();
                                },*/
                                hint: Text(model.pwdData.birthplaceBng!=null?"${model.pwdData.birthplaceBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                items: [], onChanged: (BirthplaceEn? value) {  },

                                //value: model.selectedBirthplaceEn,
                              /*  items: BirthplaceEn.values
                                    .map((BirthplaceEn e) => DropdownMenuItem(
                                    value: e, child: Text("${e.toShortString()}")))
                                    .toList(),*/
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20,),
                      MySeparator(),
                       */
                      // Family Member Information
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).familyInfoEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10,),
                        child: Text(S.of(context).familyInfoBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                       */
                      // male
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).maleEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).maleEn,
                          viewModel: model,
                          //controller: model.familyMemberMaleEng,
                          labelText: '${model.pwdData.familyMemberMaleEng}',
                          hintText: '${model.pwdData.familyMemberMaleEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).maleBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).maleBl,
                          viewModel: model,
                          //controller: model.familyMemberMaleBng,
                          labelText: '${model.pwdData.familyMemberMaleBng}',
                          hintText: '${model.pwdData.familyMemberMaleBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                       */

                      //Female
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).femaleEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).femaleEn,
                          viewModel: model,
                          //controller: model.familyMemberFemaleEng,
                          labelText: '${model.pwdData.familyMemberFemaleEng}',
                          hintText: '${model.pwdData.familyMemberFemaleEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).femaleBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).femaleBl,
                          viewModel: model,
                          //controller: model.familyMemberFemaleBng,
                          labelText: '${model.pwdData.familyMemberFemaleBng}',
                          hintText: '${model.pwdData.familyMemberFemaleBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      */
                      //Third Gender
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).thirdGenderEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).thirdGenderEn,
                          viewModel: model,
                          //controller: model.familyMemberThirdGenderEng,
                          labelText: model.pwdData.familyMemberThirdGenderEng!=null?'${model.pwdData.familyMemberThirdGenderEng}':'',
                          hintText: model.pwdData.familyMemberThirdGenderEng!=null?'${model.pwdData.familyMemberThirdGenderEng}':'',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).thirdGenderBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).thirdGenderBl,
                          viewModel: model,
                         // controller: model.familyMemberThirdGenderBng,
                          labelText: model.pwdData.familyMemberThirdGenderBng!=null?'${model.pwdData.familyMemberThirdGenderBng}':'',
                          hintText: model.pwdData.familyMemberThirdGenderBng!=null?'${model.pwdData.familyMemberThirdGenderBng}':'',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),

                       */
                      //Total
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).totalEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).totalEn,
                          viewModel: model,
                          //controller: model.familyMemberTotalEng,
                          labelText: '${model.pwdData.totalFamilyMemberEng}',
                          hintText: '${model.pwdData.totalFamilyMemberEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).totalBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).totalBl,
                          viewModel: model,
                          //controller: model.familyMemberTotalBng,
                          labelText: '${model.pwdData.totalFamilyMemberBng}',
                          hintText: '${model.pwdData.totalFamilyMemberBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      */
                      //National Id Card No
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).nationalId,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).nationalId,
                          viewModel: model,
                          //controller: model.nationalIdNo,
                          labelText: '${model.pwdData.nID}',
                          hintText: '${model.pwdData.nID}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).orBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                       */
                      //Birth Certificate Registration no
                      /*
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).birthRegistrationNo,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).birthRegistrationNo,
                          viewModel: model,
                          //controller: model.birthRegistrationNo,
                          labelText: '${model.pwdData.bRIS}',
                          hintText: '${model.pwdData.bRIS}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      SizedBox(height: 20,),
                      MySeparator(),
                      */
                      /* Present Address Start */
                      /*
                      //Present Address
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).presentAddressEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10,),
                        child: Text(S.of(context).presentAddressBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                      // Division
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perDivisionEn,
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
                                isDense:true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                /*onChanged: model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedDivisionDataPreAd = value;
                                  //model.getDistrictData(value.itemCode);
                                },*/
                                hint: Text(model.pwdData.presAddrDivisionEng!=null?"${model.pwdData.presAddrDivisionEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                items: [], onChanged: (ItemData? value) {  },
                                /*value: model.selectedDivisionDataPreAd,
                                items:model.divisionData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                /*onChanged: model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedDivisionDataPreAd = value;
                                  //model.getDistrictData(value.itemCode);
                                },*/
                                hint: Text(model.pwdData.presAddrDivisionBng!=null?"${model.pwdData.presAddrDivisionBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedDivisionDataPreAd,
                                items: model.divisionData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //District
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perDistrictEn,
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
                                /*onChanged: model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedDistrictDataPreAd = value;
                                 // model.getMCUData(value.itemCode);
                                },*/
                                hint: Text(model.pwdData.presAddrDistrictEng!=null?"${model.pwdData.presAddrDistrictEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedDistrictDataPreAd,
                                items: model.districtData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                /*onChanged:model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedDistrictDataPreAd = value;
                                 // model.getMCUData(value.itemCode);
                                },*/
                                hint: Text(model.pwdData.presAddrDistrictBng!=null?"${model.pwdData.presAddrDistrictBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*  value: model.selectedDistrictDataPreAd,
                                items: model.districtData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Address Type
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perTypeEn,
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
                                /* onChanged: (ItemData value) {
                                  model.selectedMCUDataTypePreAd = value;
                                  if(model.selectedDistrictDataPreAd!=null) {
                                    model.getMCUData(model.selectedDistrictDataPreAd.itemCode,value.itemCode);
                                  }
                                },*/
                                hint: Text(model.pwdData.presAddrMCUTypeEng!=null?"${model.pwdData.presAddrMCUTypeEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedMCUDataTypePreAd,
                                items: model.mcuDataType.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                  model.selectedMCUDataTypePreAd = value;
                                  if(model.selectedDistrictDataPreAd!=null) {
                                    model.getMCUData(model.selectedDistrictDataPreAd.itemCode,value.itemCode);
                                  }
                                },*/
                                hint: Text(model.pwdData.presAddrMCUTypeBng!=null?"${model.pwdData.presAddrMCUTypeBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*  value: model.selectedMCUDataTypePreAd,
                                items: model.mcuDataType.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //City
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perCityEn,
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
                                /* onChanged:model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedMCUDataPreAd = value;
                                  if(model.selectedMCUDataTypePreAd.itemCode=='CityCorp'){
                                    model.getWardData(model.selectedDistrictDataPreAd.itemCode,value.itemCode,'0');
                                  }else{
                                    model.getUMData(model.selectedDistrictDataPreAd.itemCode,value.itemCode);
                                  }
                                  //model.getUMData(model.selectedDistrictDataPreAd.itemCode,value.itemCode);
                                },*/
                                hint: Text(model.pwdData.presAddrCityMCUEng!=null?"${model.pwdData.presAddrCityMCUEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*value: model.selectedMCUDataPreAd,
                                items: model.mcuData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                /* onChanged:model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedMCUDataPreAd = value;
                                  if(model.selectedMCUDataTypePreAd.itemCode=='CityCorp'){
                                    model.getWardData(model.selectedDistrictDataPreAd.itemCode,value.itemCode,'0');
                                  }else{
                                    model.getUMData(model.selectedDistrictDataPreAd.itemCode,value.itemCode);
                                  }
                                  //model.getUMData(model.selectedDistrictDataPerAd.itemCode,value.itemCode);
                                },*/
                                hint: Text(model.pwdData.presAddrCityMCUBng!=null?"${model.pwdData.presAddrCityMCUBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedMCUDataPreAd,
                                items: model.mcuData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Union
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perUnionEn,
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
                                /*onChanged:model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedUMDataPreAd = value;
                                  //model.getWardData(model.selectedDistrictDataPerAd.itemCode,model.selectedMCUDataPerAd.itemCode,value.itemCode);
                                },*/
                                hint: Text(model.pwdData.presAddrUMEng!=null?"${model.pwdData.presAddrUMEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedUMDataPreAd,
                                items: model.umData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                /*onChanged:model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedUMDataPreAd = value;
                                  //model.getWardData(model.selectedDistrictDataPerAd.itemCode,model.selectedMCUDataPerAd.itemCode,value.itemCode);
                                },*/
                                hint: Text(model.pwdData.presAddrUMBng!=null?"${model.pwdData.presAddrUMBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedUMDataPreAd,
                                items: model.umData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Word
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perWardEn,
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
                                /*onChanged:model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedWardDataPreAd = value;
                                },*/
                                hint: Text(model.pwdData.presAddrCityWardEng!=null?"${model.pwdData.presAddrCityWardEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedWardDataPreAd,
                                items: model.wardData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
*/
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                /*onChanged:model.isSamePresentAsPermanentAddress?null:(ItemData value) {
                                  model.selectedWardDataPreAd = value;
                                },*/
                                hint: Text(model.pwdData.presAddrCityWardBng!=null?"${model.pwdData.presAddrCityWardBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedWardDataPreAd,
                                items: model.wardData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //House
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perHouseEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: 'বর্তমান ঠিকানা, ' + S.of(context).perHouseEn,
                          viewModel: model,
                          //controller: model.preHouseNoEng,
                          labelText: '${model.pwdData.presAddrHouseEng}',
                          hintText: '${model.pwdData.presAddrHouseEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perHouseBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: 'বর্তমান ঠিকানা, ' + S.of(context).perHouseBl,
                          viewModel: model,
                          //controller: model.preHouseNoBng,
                          labelText: '${model.pwdData.presAddrHouseBng}',
                          hintText: '${model.pwdData.presAddrHouseBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      /* Present Address End */
                      SizedBox(height: 20,),
                      MySeparator(),
                      Padding(
                        padding: const EdgeInsets.only(left: 25, top: 16,),
                        child: Text(S.of(context).permanentAddressInfoEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10,),
                        child:Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: model.pwdData.addressCheckBox!=null?model.pwdData.addressCheckBox:false, onChanged: (bool? value) {  },
                              /*onChanged: (value) {
                                model.isSamePresentAsPermanentAddress = value;
                                model.changePermanentPresentAddressCheckBox(value);
                              },*/
                            ),
                            Flexible(
                              child: Text(S.of(context).permanentAddressInfoBl,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  )
                              ),
                            ),
                          ],
                        ),
                      ),

                      /* Permanent Address Start */
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).permanentAddressEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10,),
                        child: Text(S.of(context).permanentAddressBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),
                      // Division
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perDivisionEn,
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
                                /*  onChanged: (ItemData value) {
                                  model.selectedDivisionDataPerAd = value;
                                  model.getDistrictData(value.itemCode);
                                },*/
                                hint: Text(model.pwdData.permAddrDivisionEng!=null?"${model.pwdData.permAddrDivisionEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*value: model.selectedDivisionDataPerAd,
                                items: model.divisionData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                             */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                /* onChanged: (ItemData value) {
                                  model.selectedDivisionDataPerAd = value;
                                  model.getDistrictData(value.itemCode);
                                },*/
                                hint: Text(model.pwdData.permAddrDivisionBng!=null?"${model.pwdData.permAddrDivisionBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedDivisionDataPerAd,
                                items: model.divisionData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //District
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perDistrictEn,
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
                                  //model.getMCUData(value.itemCode);
                                },*/
                                hint: Text(model.pwdData.permAddrDistrictEng!=null?"${model.pwdData.permAddrDistrictEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*value: model.selectedDistrictDataPerAd,
                                items: model.districtData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                hint: Text(model.pwdData.permAddrDistrictBng!=null?"${model.pwdData.permAddrDistrictBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*value: model.selectedDistrictDataPerAd,
                                items: model.districtData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Address Type
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perTypeEn,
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
                                /* onChanged: (ItemData value) {
                                  model.selectedMCUDataTypePerAd = value;
                                  if(model.selectedDistrictDataPerAd!=null) {
                                    model.getMCUData(model.selectedDistrictDataPerAd.itemCode,value.itemCode);
                                  }
                                },*/
                                hint: Text(model.pwdData.permAddrMCUTypeEng!=null?"${model.pwdData.permAddrMCUTypeEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedMCUDataTypePerAd,
                                items: model.mcuDataType.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                hint: Text(model.pwdData.permAddrMCUTypeBng!=null?"${model.pwdData.permAddrMCUTypeBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedMCUDataTypePerAd,
                                items: model.mcuDataType.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //City
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perCityEn,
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
                                hint: Text(model.pwdData.permAddrCityMCUEng!=null?"${model.pwdData.permAddrCityMCUEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedMCUDataPerAd,
                                items: model.mcuData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                hint: Text(model.pwdData.permAddrCityMCUBng!=null?"${model.pwdData.permAddrCityMCUBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /* value: model.selectedMCUDataPerAd,
                                items: model.mcuData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Union
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perUnionEn,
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
                                  model.selectedUMDataPerAd = value;
                                  model.getWardData(model.selectedDistrictDataPerAd.itemCode,model.selectedMCUDataPerAd.itemCode,value.itemCode);
                                },*/
                                hint: Text(model.pwdData.permAddrUMEng!=null?"${model.pwdData.permAddrUMEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*value: model.selectedUMDataPerAd,
                                items: model.umData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                             */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                /*onChanged: (ItemData value) {
                                  model.selectedUMDataPerAd = value;
                                  model.getWardData(model.selectedDistrictDataPerAd.itemCode,model.selectedMCUDataPerAd.itemCode,value.itemCode);
                                },*/
                                hint: Text(model.pwdData.permAddrUMBng!=null?"${model.pwdData.permAddrUMBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*value: model.selectedUMDataPerAd,
                                items: model.umData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                             */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Word
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perWardEn,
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
                                  model.selectedWardDataPerAd = value;
                                },*/
                                hint: Text(model.pwdData.permAddrCityWardEng!=null?"${model.pwdData.permAddrCityWardEng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*value: model.selectedWardDataPerAd,
                                items: model.wardData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                             */
                              ),
                            ),
                          ),
                        ),
                      ),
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
                                /*onChanged: (ItemData value) {
                                  model.selectedWardDataPerAd = value;
                                },*/
                                hint: Text(model.pwdData.permAddrCityWardBng!=null?"${model.pwdData.permAddrCityWardBng}":""),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),items: [], onChanged: (ItemData? value) {  },
                                /*value: model.selectedWardDataPerAd,
                                items: model.wardData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              */
                              ),
                            ),
                          ),
                        ),
                      ),
                      //House
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perHouseEn,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: 'স্থায়ী ঠিকানা, ' + S.of(context).perHouseEn,
                          viewModel: model,
                          // controller: model.perHouseNoEng,
                          labelText: '${model.pwdData.permAddrHouseEng}',
                          hintText: '${model.pwdData.permAddrHouseEng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Text(S.of(context).perHouseBl,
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
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: 'স্থায়ী ঠিকানা, ' + S.of(context).perHouseBl,
                          viewModel: model,
                          //controller: model.perHouseNoBng,
                          labelText: '${model.pwdData.permAddrHouseBng}',
                          hintText: '${model.pwdData.permAddrHouseBng}',
                          maxLength: 16,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                        */
                      /* Permanent Address End */

                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(
                    top: 20,
                    bottom: 16,
                  ),
                  child: AppButton(
                    onPressed: (BaseVM buttonVM) async {
                      buttonVM.setBusy(true);
                      model.submit();
                      buttonVM.setBusy(false);
                    },
                    height: 44,
                    width: 102,
                    child: Center(
                      child: Text(
                        S.of(context).nextBl,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 14,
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

 /* Future<Null> showPicker(BuildContext context, IntroDataVM model) async {
    final DateTime picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2101));

    if (picked != null && picked != model.selectedDate) {
      model.selectedDate = picked;
    }
  }*/
}
