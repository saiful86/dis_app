import 'package:dis_mobile/app/feature/pwdform/intro/constants/birthplace_en.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/my_separator.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import '../../../helpers/datetimehelper.dart';
import '../../../widgets/dropdown_day_month_year_date_picker.dart';
import 'introdata_vm.dart';

class IntroMobileView extends BasePageViewWidget<IntroDataVM> {
  @override
  Widget build(BuildContext context, IntroDataVM model) {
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
                  child: Text(S.of(context).oneOfFour,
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
                      Row(
                        children: [
                          Text(
                            S.of(context).nameInEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            ),
                          ),
                          Semantics(
                            label: 'Mandatory Field',
                            child: RichText(
                                text: TextSpan(
                              text: ' *',
                              style: TextStyle(color: Colors.red, fontSize: 16.0),
                            )),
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
                          hintText: 'Name of the PWD',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                          textCapitalization: TextCapitalization.words,
                          /*onChanged: (value){
                            if(model.nameOfPWDEngLength==value){
                              model.showEngKeyboardErrorMessage();
                            }else{
                              model.nameOfPWDEngLength=value;
                            }
                          },*/
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).nameInBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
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
                          controller: model.nameOfPWDBng,
                          labelText: '',
                          hintText: 'প্রতিবন্ধী ব্যক্তির নাম',
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.text,
                        ),
                      ),
                      //Nationality
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).nationalityInEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.nationalityEng,
                          labelText: '',
                          hintText: 'Nationality',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).nationalityInBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.nationalityBng,
                          labelText: '',
                          hintText: 'জাতীয়তা',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      // Ethnicity
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).ethnicityInEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: (ItemData? value) {
                                  model.unFocus();
                                  model.selectedEthnicity = value!;
                                },
                                hint: Text("Ethnicity"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedEthnicity,
                                items: model.ethnicity
                                    .map((ItemData e) => DropdownMenuItem(
                                        value: e,
                                        child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).ethnicityInBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: (ItemData? value) {
                                  model.unFocus();
                                  model.selectedEthnicity = value!;
                                },
                                hint: Text("জাতিসত্তা"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedEthnicity,
                                items: model.ethnicity
                                    .map((ItemData e) => DropdownMenuItem(
                                        value: e,
                                        child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //MotherName
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).motherNameInEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                            viewModel: model,
                            controller: model.motherNameEng,
                            labelText: '',
                            hintText: 'Mother’s Name',
                            width: double.infinity,
                            autofocus: false,
                            hasInputFormatter: false,
                            inputAction: TextInputAction.next,
                            inputType: TextInputType.text,
                            onChanged: (value) {
                              /*if(model.motherNameEng.text.length == value.length){
                              print('onChanged wrong input');
                            }else{
                              print('onChanged right input');
                            }*/

                              /*  RegExp phoneRegex =  RegExp(r'[a-zA-Z\-0-9\ ]');
                            if (!phoneRegex.hasMatch(value)) {
                              print('onChanged wrong input');
                            }else{
                              print('onChanged right input');
                            }*/
                            }),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).motherNameInBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.motherNameBng,
                          labelText: '',
                          hintText: 'মাতার নাম',
                          width: double.infinity,
                          autofocus: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),
                      // Father Name
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).fatherNameInEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.fatherNameEng,
                          labelText: '',
                          hintText: 'Father’s Name',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).fatherNameInBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.fatherNameBng,
                          labelText: '',
                          hintText: 'পিতার নাম',
                          width: double.infinity,
                          autofocus: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),
                      //Spouse Name
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).spouseNameInEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.spouseNameEng,
                          labelText: '',
                          hintText: 'Spouse Name',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).spouseNameInBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.spouseNameBng,
                          labelText: '',
                          hintText: 'স্বামী/স্ত্রীর নাম',
                          width: double.infinity,
                          autofocus: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),

                      //Guardian Name
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).guardianNameInEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.guardianNameEng,
                          labelText: '',
                          hintText: 'Guardian’s Name',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).guardianNameInBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.guardianNameBng,
                          labelText: '',
                          hintText: 'অভিভাবকের নাম',
                          width: double.infinity,
                          autofocus: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),

                      //Informer Information
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).informerNameInEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.informerNameEng,
                          labelText: '',
                          hintText: 'Name of the information provider',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).informerNameInBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.informerNameBng,
                          labelText: '',
                          hintText: 'তথ্য প্রদানকারীর নাম',
                          width: double.infinity,
                          autofocus: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),

                      // Informer Relative
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).informerRelationInEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.relationEng,
                          labelText: '',
                          hintText: 'Relation between the information provider and the PWD',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).informerRelationBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.relationBng,
                          labelText: '',
                          hintText: 'তথ্য প্রদানকারীর সঙ্গে প্রতিবন্ধী ব্যক্তির সম্পর্ক',
                          width: double.infinity,
                          autofocus: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),

                      //Mobile No
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).guardianMobileNo,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.mobileNo,
                          labelText: '',
                          hintText: 'Mobile No . of the PWD/Guardian',
                          maxLength: 11,
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.phone,
                        ),
                      ),
                      //Email
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).emailAddress,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.emailAddress,
                          labelText: '',
                          hintText: 'E-mail Address',
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.emailAddress,
                        ),
                      ),

                      SizedBox(
                        height: 20,
                      ),
                      MySeparator(),
                      // Date of Birth information
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).dateOfBirthInfoEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 10,
                        ),
                        child: Text(S.of(context).dateOfBirthInfoBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).dateOfBirth,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
                          ],
                        ),
                      ),
                      DropdownDatePicker(
                        onDateChanged: (date) {
                          //print(date);
                          //final f = new DateFormat('dd-MM-yyyy');
                          //dateOfBirth.text =  f.format(picked);
                          model.dateOfBirth.text = DateTimeHelper.convertDate(date.toString(), 'yyyy-MM-dd hh:mm:ss.SSS', 'dd-MM-yyyy');
                          model.selectedDate= date!;
                         // print(model.dateOfBirth.text);
                        },
                      ),
                      /*InkWell(
                        onTap: () {
                          model.unFocus();
                          model.selectDate(context);
                        },
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 05,
                          ),
                          child: IgnorePointer(
                            child: AppTextField(
                              viewModel: model,
                              readOnly: true,
                              controller: model.dateOfBirth,
                              labelText: '',
                              hintText: 'Date of Birth',
                              width: double.infinity,
                              suffixIcon: Icon(Icons.date_range),
                              autofocus: false,
                              inputType: TextInputType.text,
                            ),
                          ),
                        ),
                      ),*/
                      // Age
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).ageEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.ageEng,
                          labelText: '',
                          hintText: 'Age',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).ageBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.ageBng,
                          labelText: '',
                          hintText: 'বয়স',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      //Birthplace
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(
                            S.of(context).birthplaceEn +
                                " (" +
                                S.of(context).birthplaceBl +
                                ")",
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: (ItemData? value) {
                                  model.unFocus();
                                  model.selectedBirthplace = value!;
                                },
                                hint: Text("Birthplace"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedBirthplace,
                                items: model.birthPlaceData
                                    .map((ItemData e) => DropdownMenuItem(
                                        value: e,
                                        child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      MySeparator(),
                      // No. of family members
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).familyInfoEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 10,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).familyInfoBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
                          ],
                        ),
                      ),

                      // male
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).maleEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.familyMemberMaleEng,
                          labelText: '',
                          hintText: 'Male',
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).maleBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.familyMemberMaleBng,
                          labelText: '',
                          hintText: 'পুরুষ',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: false,
                          inputType: TextInputType.number,
                        ),
                      ),

                      //Female
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).femaleEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.familyMemberFemaleEng,
                          labelText: '',
                          hintText: 'Female',
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).femaleBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.familyMemberFemaleBng,
                          labelText: '',
                          hintText: 'মহিলা',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: false,
                          inputType: TextInputType.number,
                        ),
                      ),

                      //Third Gender
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).thirdGenderEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.familyMemberThirdGenderEng,
                          labelText: '',
                          hintText: 'ThirdGender',
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).thirdGenderBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.familyMemberThirdGenderBng,
                          labelText: '',
                          hintText: 'হিজড়া',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: false,
                          inputType: TextInputType.number,
                        ),
                      ),
                      //Total
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).totalEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.familyMemberTotalEng,
                          labelText: '',
                          hintText: 'Total',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).totalBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.familyMemberTotalBng,
                          labelText: '',
                          hintText: 'মোট',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      //National Id Card No
                      !model.visibleNationalIdField
                          ? Container(
                              height: 0,
                              width: 0,
                            )
                          : Padding(
                              padding: const EdgeInsets.only(
                                top: 16,
                              ),
                              child: Row(
                                children: [
                                  Text(S.of(context).nationalId,
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 14,
                                      )),
                                  Semantics(
                                    label: 'Mandatory Field',
                                    child: RichText(
                                        text: TextSpan(
                                          text: ' *',
                                          style:
                                          TextStyle(color: Colors.red, fontSize: 16.0),
                                        )),
                                  )
                                ],
                              ),
                            ),
                      !model.visibleNationalIdField
                          ? Container(
                              height: 0,
                              width: 0,
                            )
                          : Padding(
                              padding: EdgeInsets.only(
                                top: 05,
                              ),
                              child: AppTextField(
                                viewModel: model,
                                controller: model.nationalIdNo,
                                labelText: '',
                                hintText: 'National ID No of PWD/\'s.',
                                width: double.infinity,
                                autofocus: false,
                                maxLength: 17,
                                inputType: TextInputType.number,
                              ),
                            ),

                      !model.visibleNationalIdField ||
                              !model.visibleBirthRegistrationNoField
                          ? Container(
                              height: 0,
                              width: 0,
                            )
                          : Padding(
                              padding: const EdgeInsets.only(
                                top: 16,
                              ),
                              child: Text(S.of(context).orBl,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  )),
                            ),
                      //Birth Certificate Registration no
                      !model.visibleBirthRegistrationNoField
                          ? Container(
                              height: 0,
                              width: 0,
                            )
                          : Padding(
                              padding: const EdgeInsets.only(
                                top: 16,
                              ),
                              child: Row(
                                children: [
                                  Text(S.of(context).birthRegistrationNo,
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 14,
                                      )),
                                  Semantics(
                                    label: 'Mandatory Field',
                                    child: RichText(
                                        text: TextSpan(
                                          text: ' *',
                                          style:
                                          TextStyle(color: Colors.red, fontSize: 16.0),
                                        )),
                                  )
                                ],
                              ),
                            ),
                      !model.visibleBirthRegistrationNoField
                          ? Container(
                              height: 0,
                              width: 0,
                            )
                          : Padding(
                              padding: EdgeInsets.only(
                                top: 05,
                              ),
                              child: AppTextField(
                                viewModel: model,
                                controller: model.birthRegistrationNo,
                                labelText: '',
                                hintText: 'Birth Registration No of PWD/\'s. (if any)',
                                width: double.infinity,
                                autofocus: false,
                                inputType: TextInputType.number,
                              ),
                            ),

                      SizedBox(
                        height: 20,
                      ),
                      MySeparator(),

                      // Present Address Start

                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).presentAddressEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 10,
                        ),
                        child: Text(S.of(context).presentAddressBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),

                      // Division
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perDivisionEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.user.isLoggedInUser?null:(ItemData? value) {
                                        model.unFocus();
                                        model.selectedDivisionDataPreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            0, false);
                                        model.getDistrictData(
                                            value.itemCode!, false);
                                      },
                                hint: Text("Division"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDivisionDataPreAd,
                                items: model.divisionData
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perDivisionBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:model.user.isLoggedInUser?null:(ItemData? value) {
                                        model.unFocus();
                                        model.selectedDivisionDataPreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            0, false);
                                        model.getDistrictData(value.itemCode!, false);
                                      },
                                hint: Text("বিভাগ"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDivisionDataPreAd,
                                items: model.divisionData
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //District
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perDistrictEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.user.isLoggedInUser?null
                                    : (ItemData? value) {
                                        model.selectedDistrictDataPreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            1, false);
                                        model.unFocus();
                                        if (model.selectedMCUDataTypePreAd !=
                                            null) {
                                          model.getMCUData(
                                              value.itemCode!,
                                              model.selectedMCUDataTypePreAd!
                                                  .itemCode!,
                                              false);
                                        }
                                      },
                                hint: Text(
                                    '${model.selectedDistrictDataPreAd != null ? model.selectedDistrictDataPreAd!.itemNameEng : "District"}'),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDistrictDataPreAd,
                                items: model.districtDataPreAd == null ? []
                                    : model.districtDataPreAd
                                        .map((ItemData e) =>
                                            DropdownMenuItem<ItemData>(
                                                value: e,
                                                child:
                                                    Text("${e.itemNameEng}")))
                                        .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perDistrictBL,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.user.isLoggedInUser? null
                                    : (ItemData? value) {
                                        model.selectedDistrictDataPreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            1, false);
                                        model.unFocus();
                                        if (model.selectedMCUDataTypePreAd !=
                                            null) {
                                          model.getMCUData(
                                              value.itemCode!,
                                              model.selectedMCUDataTypePreAd!
                                                  .itemCode!,
                                              false);
                                        }
                                      },
                                hint: Text(
                                    '${model.selectedDistrictDataPreAd != null ? model.selectedDistrictDataPreAd!.itemNameEng : "জেলা"}'),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDistrictDataPreAd,
                                items: model.districtDataPreAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //Address Type
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perTypeEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.user.isLoggedInUser
                                    ? null
                                    : (ItemData? value) {
                                        model.selectedMCUDataTypePreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            2, false);
                                        if (model.selectedDistrictDataPreAd != null) {
                                          model.getMCUData(
                                              model.selectedDistrictDataPreAd!
                                                  .itemCode!,
                                              value.itemCode!,
                                              false);
                                        }
                                      },
                                hint: Text(
                                    "${model.selectedMCUDataTypePreAd != null ? model.selectedMCUDataTypePreAd!.itemNameEng : "Type (City corp/Upazila/Municipality)"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataTypePreAd,
                                items: model.mcuDataType
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perTypeBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.user.isLoggedInUser
                                    ? null
                                    : (ItemData? value) {
                                        model.selectedMCUDataTypePreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            2, false);
                                        if (model.selectedDistrictDataPreAd != null) {
                                          model.getMCUData(
                                              model.selectedDistrictDataPreAd!
                                                  .itemCode!,
                                              value.itemCode!,
                                              false);
                                        }
                                      },
                                hint: Text(
                                    "${model.selectedMCUDataTypePreAd != null ? model.selectedMCUDataTypePreAd!.itemNameEng : "ধরণ (সিটি কর্পোরেশন/উপজেলা/পৌরসভা)"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataTypePreAd,
                                items: model.mcuDataType
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //City
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perCityEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.user.isLoggedInUser &&
                                    model.selectedMCUDataTypePreAd?.itemCode !='CityCorp'?null
                                    : (ItemData? value) {
                                        model.selectedMCUDataPreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            3, false);
                                        if (model.selectedMCUDataTypePreAd!.itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePerAd!
                                                    .itemCode ==
                                                'Municipality') {
                                          model.getWardData(
                                              model.selectedDistrictDataPreAd!
                                                  .itemCode!,
                                              value.itemCode!,
                                              '0',
                                              false);
                                        } else {
                                          model.getUMData(
                                              model.selectedDistrictDataPreAd!
                                                  .itemCode!,
                                              value.itemCode!,
                                              false);
                                        }
                                        //model.getUMData(model.selectedDistrictDataPreAd.itemCode,value.itemCode);
                                      },
                                hint: Text(
                                    "${model.selectedMCUDataPreAd != null ? model.selectedMCUDataPreAd!.itemNameEng:"City corp/Upazila/Municipality"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataPreAd,
                                items: model.mcuDataPreAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perCityBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                    text: ' *',
                                    style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                                  )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.user.isLoggedInUser &&
                                    model.selectedMCUDataTypePreAd?.itemCode !='CityCorp'?null
                                    : (ItemData? value) {
                                        model.selectedMCUDataPreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            3, false);
                                        if (model.selectedMCUDataTypePreAd!
                                                    .itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePreAd!
                                                    .itemCode ==
                                                'Municipality') {
                                          model.getWardData(
                                              model.selectedDistrictDataPreAd!.itemCode!,
                                              value.itemCode!,
                                              '0',
                                              false);
                                        } else {
                                          model.getUMData(
                                              model.selectedDistrictDataPreAd!
                                                  .itemCode!,
                                              value.itemCode!,
                                              false);
                                        }
                                        /*model.getUMData(model.selectedDistrictDataPerAd.itemCode,value.itemCode);*/
                                      },
                                hint: Text(
                                    "${model.selectedMCUDataPreAd != null ? model.selectedMCUDataPreAd!.itemNameBng : 'সিটি কর্পোরেশন/উপজেলা/পৌরসভা'}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataPreAd,
                                items: model.mcuDataPreAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //Union
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perUnionEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: model.selectedMCUDataTypePreAd != null
                                    ? (model.selectedMCUDataTypePreAd!.itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePreAd!
                                                    .itemCode ==
                                                'Municipality')
                                        ? ' '
                                        : ' *'
                                    : '*',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:(ItemData? value) {
                                        model.selectedUMDataPreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            4, false);
                                        model.getWardData(
                                            model.selectedDistrictDataPreAd!
                                                .itemCode!,
                                            model.selectedMCUDataPreAd!.itemCode!,
                                            value.itemCode!,
                                            false);
                                      },
                                hint: Text(
                                    "${model.selectedUMDataPreAd != null ? model.selectedUMDataPreAd!.itemNameEng : "Union/Municipality"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedUMDataPreAd,
                                items: model.umDataPreAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perUnionBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: model.selectedMCUDataTypePreAd != null
                                    ? (model.selectedMCUDataTypePreAd!.itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePreAd!
                                                    .itemCode ==
                                                'Municipality')
                                        ? ' '
                                        : ' *'
                                    : '*',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:(ItemData? value) {
                                        model.selectedUMDataPreAd = value!;
                                        model.clearDropDownFieldHierarchyWise(
                                            4, false);
                                        model.getWardData(
                                            model.selectedDistrictDataPreAd!
                                                .itemCode!,
                                            model.selectedMCUDataPreAd!.itemCode!,
                                            value.itemCode!,
                                            false);
                                      },
                                hint: Text(
                                    "${model.selectedUMDataPreAd != null ? model.selectedUMDataPreAd!.itemNameBng : 'ইউনিয়ন/পৌরসভা'}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedUMDataPreAd,
                                items: model.umDataPreAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //Word
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perWardEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: model.selectedMCUDataTypePreAd != null
                                    ? (model.selectedMCUDataTypePreAd!.itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePreAd!
                                                    .itemCode ==
                                                'Municipality')
                                        ? ' *'
                                        : ' '
                                    : '',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:(ItemData? value) {
                                     model.unFocus();
                                     model.selectedWardDataPreAd = value!;
                                },
                                hint: Text(
                                    "${model.selectedWardDataPreAd != null ? model.selectedWardDataPreAd!.itemNameEng : "Ward"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedWardDataPreAd,
                                items: model.wardDataPreAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perWardBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: model.selectedMCUDataTypePreAd != null
                                    ? (model.selectedMCUDataTypePreAd!.itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePreAd!
                                                    .itemCode ==
                                                'Municipality')
                                        ? ' *'
                                        : ' '
                                    : '',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:(ItemData? value) {
                                     model.unFocus();
                                     model.selectedWardDataPreAd = value!;
                                },
                                hint: Text(
                                    "${model.selectedWardDataPreAd != null ? model.selectedWardDataPreAd!.itemNameBng : "ওয়ার্ড"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedWardDataPreAd,
                                items: model.wardDataPreAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //House
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perHouseEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.preHouseNoEng,
                          labelText: '',
                          hintText: 'House/Road No. & Name/Village',
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perHouseBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.preHouseNoBng,
                          labelText: '',
                          hintText: 'বাড়ি/সড়ক নম্বর ও নাম/গ্রাম',
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.text,
                        ),
                      ),
                      // Present Address End

                      SizedBox(
                        height: 20,
                      ),
                      MySeparator(),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 25,
                          top: 16,
                        ),
                        child: Text(S.of(context).permanentAddressInfoEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: model.isSamePresentAsPermanentAddress,
                              onChanged: (value) {
                                model.unFocus();
                                model.isSamePresentAsPermanentAddress = value!;
                                model.changePermanentPresentAddressCheckBox(
                                    value!);
                              },
                            ),
                            Flexible(
                              child: Text(S.of(context).permanentAddressInfoBl,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                    fontSize: 14,
                                  )),
                            ),
                          ],
                        ),
                      ),
                      // MySeparator(),

                      // Permanent Address Start

                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Text(S.of(context).permanentAddressEn,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 16,
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 10,
                        ),
                        child: Text(S.of(context).permanentAddressBl,
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 16,
                            )),
                      ),

                      // Division
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perDivisionEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:model.isSamePresentAsPermanentAddress ?null
                                    : (ItemData? value){
                                  model.unFocus();
                                  model.selectedDivisionDataPerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      0, true);
                                  model.getDistrictData(value.itemCode!, true);
                                },
                                hint: Text("${model.selectedDivisionDataPerAd != null ? model.selectedDivisionDataPerAd!.itemNameEng : "Division"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDivisionDataPerAd,
                                items: model.divisionData
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perDivisionBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress ? null
                                    : (ItemData? value){
                                  model.unFocus();
                                  model.selectedDivisionDataPerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      0, true);
                                  model.getDistrictData(value.itemCode!, true);
                                },
                                hint: Text("${model.selectedDivisionDataPerAd != null ? model.selectedDivisionDataPerAd!.itemNameBng : "বিভাগ"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDivisionDataPerAd,
                                items: model.divisionData
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //District
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perDistrictEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress!?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedDistrictDataPerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      1, true);
                                  if (model.selectedMCUDataTypePerAd != null) {
                                    model.getMCUData(
                                        value.itemCode!,
                                        model.selectedMCUDataTypePerAd!.itemCode!,
                                        true);
                                  }
                                },
                                hint: Text(
                                    '${model.selectedDistrictDataPerAd != null ? model.selectedDistrictDataPerAd!.itemNameEng : "District"}'),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDistrictDataPerAd,
                                items: model.districtDataPerAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perDistrictBL,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress! ? null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedDistrictDataPerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      1, true);
                                  if (model.selectedMCUDataTypePerAd != null) {
                                    model.getMCUData(
                                        value.itemCode!,
                                        model.selectedMCUDataTypePerAd!.itemCode!,
                                        true);
                                  }
                                },
                                hint: Text("${model.selectedDistrictDataPerAd != null ? model.selectedDistrictDataPerAd!.itemNameBng: "জেলা"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDistrictDataPerAd,
                                items: model.districtDataPerAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //Address Type
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perTypeEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:model.isSamePresentAsPermanentAddress!
                                    ? null
                                    : (ItemData? value) {
                                  model.unFocus();
                                  model.selectedMCUDataTypePerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      2, true);
                                  if (model.selectedDistrictDataPerAd != null) {
                                    model.getMCUData(
                                        model
                                            .selectedDistrictDataPerAd!.itemCode!,
                                        value.itemCode!,
                                        true);
                                  }
                                },
                                hint: Text(
                                    '${model.selectedMCUDataTypePerAd != null ? model.selectedMCUDataTypePerAd!.itemNameEng : "Type (City corp/Upazila/Municipality)"}'),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataTypePerAd,
                                items: model.mcuDataType
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perTypeBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress!?null: (ItemData? value) {
                                  model.unFocus();
                                  model.selectedMCUDataTypePerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      2, true);
                                  if (model.selectedDistrictDataPerAd != null) {
                                    model.getMCUData(
                                        model
                                            .selectedDistrictDataPerAd!.itemCode!,
                                        value.itemCode!,
                                        true);
                                  }
                                },
                                hint: Text("${model.selectedMCUDataTypePerAd != null ? model.selectedMCUDataTypePerAd!.itemNameBng : "ধরণ (সিটি কর্পোরেশন/উপজেলা/পৌরসভা)"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataTypePerAd,
                                items: model.mcuDataType
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //City
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perCityEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress!?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedMCUDataPerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      3, true);
                                  if (model.selectedMCUDataTypePerAd!.itemCode ==
                                          'CityCorp' ||
                                      model.selectedMCUDataTypePerAd!.itemCode ==
                                          'Municipality') {
                                    model.getWardData(
                                        model
                                            .selectedDistrictDataPerAd!.itemCode!,
                                        value.itemCode!,
                                        '0',
                                        true);
                                  } else {
                                    model.getUMData(
                                        model
                                            .selectedDistrictDataPerAd!.itemCode!,
                                        value.itemCode!,
                                        true);
                                  }
                                },
                                hint: Text("${model.selectedMCUDataPerAd != null ? model.selectedMCUDataPerAd!.itemNameEng : "City corp/Upazila/Municipality"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataPerAd,
                                items: model.mcuDataPerAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perCityBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress!?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedMCUDataPerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      3, true);
                                  if (model.selectedMCUDataTypePerAd!.itemCode ==
                                          'CityCorp' ||
                                      model.selectedMCUDataTypePerAd!.itemCode ==
                                          'Municipality') {
                                    model.getWardData(
                                        model
                                            .selectedDistrictDataPerAd!.itemCode!,
                                        value.itemCode!,
                                        '0',
                                        true);
                                  } else {
                                    model.getUMData(
                                        model
                                            .selectedDistrictDataPerAd!.itemCode!,
                                        value.itemCode!,
                                        true);
                                  }
                                },
                                hint: Text("${model.selectedMCUDataPerAd != null ? model.selectedMCUDataPerAd!.itemNameBng : "সিটি কর্পোরেশন/উপজেলা/পৌরসভা"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataPerAd,
                                items: model.mcuDataPerAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //Union
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perUnionEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: model.selectedMCUDataTypePerAd != null
                                    ? (model.selectedMCUDataTypePerAd!.itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePerAd!
                                                    .itemCode ==
                                                'Municipality')
                                        ? ' '
                                        : ' *'
                                    : '*',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress!?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedUMDataPerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      4, true);
                                  model.getWardData(
                                      model.selectedDistrictDataPerAd!.itemCode!,
                                      model.selectedMCUDataPerAd!.itemCode!,
                                      value.itemCode!,
                                      true);
                                },
                                hint: Text("${model.selectedUMDataPerAd != null ? model.selectedUMDataPerAd!.itemNameEng : "Union/Municipality"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedUMDataPerAd,
                                items: model.umDataPerAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perUnionBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: model.selectedMCUDataTypePerAd != null
                                    ? (model.selectedMCUDataTypePerAd!.itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePerAd!
                                                    .itemCode ==
                                                'Municipality')
                                        ? ' '
                                        : ' *'
                                    : '*',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress!?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedUMDataPerAd = value!;
                                  model.clearDropDownFieldHierarchyWise(
                                      4, true);
                                  model.getWardData(
                                      model.selectedDistrictDataPerAd!.itemCode!,
                                      model.selectedMCUDataPerAd!.itemCode!,
                                      value.itemCode!,
                                      true);
                                },
                                hint: Text("${model.selectedUMDataPerAd != null ? model.selectedUMDataPerAd!.itemNameBng : "ইউনিয়ন/পৌরসভা"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedUMDataPerAd,
                                items: model.umDataPerAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //Word
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perWardEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: model.selectedMCUDataTypePerAd != null
                                    ? (model.selectedMCUDataTypePerAd!.itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePerAd!
                                                    .itemCode ==
                                                'Municipality')
                                        ? ' *'
                                        : ' '
                                    : '',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress!?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedWardDataPerAd = value!;
                                },
                                hint: Text("${model.selectedWardDataPerAd != null ? model.selectedWardDataPerAd!.itemNameEng : "Ward"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedWardDataPerAd,
                                items: model.wardDataPerAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameEng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perWardBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: model.selectedMCUDataTypePerAd != null
                                    ? (model.selectedMCUDataTypePerAd!.itemCode ==
                                                'CityCorp' ||
                                            model.selectedMCUDataTypePerAd!
                                                    .itemCode ==
                                                'Municipality')
                                        ? ' *'
                                        : ' '
                                    : '',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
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
                                side: BorderSide(
                                    width: 1.0,
                                    style: BorderStyle.solid,
                                    color: Colors.grey),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4.0)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.DropdownButtonVerPadding, vertical: AppSizes.DropdownButtonVerPadding),
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged: model.isSamePresentAsPermanentAddress!?null:(ItemData? value) {
                                  model.selectedWardDataPerAd = value!;
                                },
                                hint: Text("${model.selectedWardDataPerAd != null ? model.selectedWardDataPerAd!.itemNameBng : "ওয়ার্ড"}"),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedWardDataPerAd,
                                items: model.wardDataPerAd
                                    .map((ItemData e) =>
                                        DropdownMenuItem<ItemData>(
                                            value: e,
                                            child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      //House
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perHouseEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.perHouseNoEng,
                          labelText: '',
                          hintText: 'House/Road No. & Name/Village',
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 16,
                        ),
                        child: Row(
                          children: [
                            Text(S.of(context).perHouseBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )),
                            Semantics(
                              label: 'Mandatory Field',
                              child: RichText(
                                  text: TextSpan(
                                text: ' *',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          controller: model.perHouseNoBng,
                          labelText: '',
                          hintText: 'বাড়ি/সড়ক নম্বর ও নাম/গ্রাম',
                          width: double.infinity,
                          autofocus: false,
                          inputType: TextInputType.text,
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),

                      // Permanent Address End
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

  Future<Null> showPicker(BuildContext context, IntroDataVM model) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2101));

    if (picked != null && picked != model.selectedDate) {
      model.selectedDate = picked;
    }
  }
}
