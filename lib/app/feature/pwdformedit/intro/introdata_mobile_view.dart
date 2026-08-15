import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/my_separator.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'introdata_vm.dart';

class EditIntroMobileView extends BasePageViewWidget<EditIntroDataVM> {

  @override
  Widget build(BuildContext context, EditIntroDataVM model) {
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
                          controller: model.nameOfPWDEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          textCapitalization: TextCapitalization.characters,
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
                          controller: model.nameOfPWDBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.text,
                        ),
                      ),
                      //Nationality
                      Padding(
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
                          controller: model.nationalityEng,
                          labelText: '',
                          hintText: '',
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
                          controller: model.nationalityBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.text,
                        ),
                      ),
                      // Ethnicity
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
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedEthnicity = value;
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.ethnicityEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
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
                                    value: e, child: Text("${e.itemNameEng}")))
                                    .toList(),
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
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedEthnicity = value;
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.ethnicityBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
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
                                    value: e, child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),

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
                          controller: model.motherNameEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                          onChanged: (value){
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
                          }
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
                          controller: model.motherNameBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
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
                          controller: model.fatherNameEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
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
                          controller: model.fatherNameBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),
                      //Spouse Name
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
                          controller: model.spouseNameEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          hasInputFormatter: false,
                          inputAction: TextInputAction.next,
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
                          controller: model.spouseNameBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),

                      //Guardian Name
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
                          controller: model.guardianNameEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          hasInputFormatter: false,
                          inputAction: TextInputAction.next,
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
                          controller: model.guardianNameBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),

                      //Informer Information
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
                          controller: model.informerNameEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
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
                          controller: model.informerNameBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),

                      // Informer Relative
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
                          controller: model.relationEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          hasInputFormatter: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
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
                          controller: model.relationBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputAction: TextInputAction.next,
                          inputType: TextInputType.text,
                        ),
                      ),

                      //Mobile No
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).guardianMobileNo,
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
                          semanticLabel: S.of(context).guardianMobileNo,
                          viewModel: model,
                          controller: model.mobileNo,
                          labelText: '',
                          hintText: '',
                          maxLength: 11,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.phone,
                        ),
                      ),
                      //Email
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
                          controller: model.emailAddress,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.emailAddress,
                        ),
                      ),

                      SizedBox(height: 20,),
                      MySeparator(),
                      // Date of Birth information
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
                        onTap:model.apiSaveOfficePwdData.viewOnly!?null:(){
                          model.unFocus();
                          model.selectDate(context,model.dateOfBirth.text);
                        },
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 05,
                          ),
                          child: IgnorePointer(
                            child: AppTextField(
                              semanticLabel: S.of(context).dateOfBirth,
                              viewModel: model,
                              readOnly: true,
                              controller: model.dateOfBirth,
                              labelText: '',
                              hintText: '',
                              width: double.infinity,
                              suffixIcon:  Icon(Icons.date_range),
                              autofocus: false,
                              inputType: TextInputType.text,
                            ),
                          ),
                        ),
                      ),
                      // Age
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
                          controller: model.ageEng,
                          labelText: '',
                          hintText: '',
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
                          controller: model.ageBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: true,
                          inputType: TextInputType.number,
                        ),
                      ),
                      //Birthplace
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
                              child: DropdownButton<ItemData>(
                                isDense: true,
                                isExpanded: true,
                                itemHeight : AppSizes.DropdownButtonHeight,
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value){
                                  model.unFocus();
                                  model.selectedBirthplace = value;
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.birthplaceEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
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
                                    value: e, child: Text("${e.itemNameBng}")))
                                    .toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20,),
                      MySeparator(),
                      // No. of family members
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).familyInfoEn,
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
                        padding: const EdgeInsets.only(top: 10,),
                        child: Row(
                          children: [
                            Text(S.of(context).familyInfoBl,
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

                      // male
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
                          controller: model.familyMemberMaleEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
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
                          controller: model.familyMemberMaleBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.number,
                        ),
                      ),

                      //Female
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
                          controller: model.familyMemberFemaleEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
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
                          controller: model.familyMemberFemaleBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.number,
                        ),
                      ),

                      //Third Gender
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
                          controller: model.familyMemberThirdGenderEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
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
                          controller: model.familyMemberThirdGenderBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.number,
                        ),
                      ),
                      //Total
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
                          controller: model.familyMemberTotalEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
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
                          controller: model.familyMemberTotalBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.number,
                        ),
                      ),
                      //National Id Card No
                      !model.visibleNationalIdField?Container(height: 0,width: 0,):
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).nationalId,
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
                      !model.visibleNationalIdField?Container(height: 0,width: 0,):
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).nationalId,
                          viewModel: model,
                          controller: model.nationalIdNo,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          maxLength: 17,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.number,
                        ),
                      ),

                      !model.visibleNationalIdField||!model.visibleBirthRegistrationNoField?Container(height: 0,width: 0,):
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
                      //Birth Certificate Registration no
                      !model.visibleBirthRegistrationNoField?Container(height: 0,width: 0,):
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).birthRegistrationNo,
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
                      !model.visibleBirthRegistrationNoField?Container(height: 0,width: 0,):
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          semanticLabel: S.of(context).birthRegistrationNo,
                          viewModel: model,
                          controller: model.birthRegistrationNo,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.number,
                        ),
                      ),

                      SizedBox(height: 20,),
                      MySeparator(),

                      /* Present Address Start */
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
                        child: Row(
                          children: [
                            Text(S.of(context).perDivisionEn,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedDivisionDataPreAd = value;
                                  model.clearDropDownFieldHierarchyWise(0,false);
                                  model.getDistrictData(value!.itemCode??'',false);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrDivisionEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDivisionDataPreAd,
                                items:model.divisionData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perDivisionBl,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedDivisionDataPreAd = value;
                                  model.clearDropDownFieldHierarchyWise(0,false);
                                  model.getDistrictData(value?.itemCode??"",false);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrDivisionBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDivisionDataPreAd,
                                items: model.divisionData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //District
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perDistrictEn,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedDistrictDataPreAd = value;
                                  model.clearDropDownFieldHierarchyWise(1,false);
                                  //model.getMCUData(model.selectedDistrictDataPreAd.itemCode,value.itemCode,false);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrDistrictEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDistrictDataPreAd,
                                items: model.districtDataPreAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perDistrictBL,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedDistrictDataPreAd = value;
                                  model.clearDropDownFieldHierarchyWise(1,false);
                                  //model.getMCUData(model.selectedDistrictDataPreAd.itemCode,value.itemCode,false);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrDistrictBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDistrictDataPreAd,
                                items: model.districtDataPreAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Address Type
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perTypeEn,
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
                                onChanged: model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedMCUDataTypePreAd = value;
                                  model.clearDropDownFieldHierarchyWise(2,false);
                                  if(model.selectedDistrictDataPreAd!=null) {
                                    model.getMCUData(model.selectedDistrictDataPreAd.itemCode??'',value?.itemCode??'',false);
                                  }
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrMCUTypeEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataTypePreAd,
                                items: model.mcuDataType.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perTypeBl,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null: (ItemData? value) {
                                  model.selectedMCUDataTypePreAd = value;
                                  model.clearDropDownFieldHierarchyWise(2,false);
                                  if(model.selectedDistrictDataPreAd!=null) {
                                    model.getMCUData(model.selectedDistrictDataPreAd.itemCode??'',value!.itemCode??"",false);
                                  }
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrMCUTypeBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataTypePreAd,
                                items: model.mcuDataType.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //City
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perCityEn,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedMCUDataPreAd = value;
                                  model.clearDropDownFieldHierarchyWise(3,false);
                                  if(model.selectedMCUDataTypePreAd.itemCode=='CityCorp' || model.selectedMCUDataTypePerAd.itemCode=='Municipality'){
                                    model.getWardData(model.selectedDistrictDataPreAd.itemCode??"",value?.itemCode??"",'0',false);
                                  }else{
                                    model.getUMData(model.selectedDistrictDataPreAd.itemCode??"",value!.itemCode??"",false);
                                  }
                                  //model.getUMData(model.selectedDistrictDataPreAd.itemCode,value.itemCode);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrCityMCUEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataPreAd,
                                items: model.mcuDataPreAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perCityBl,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedMCUDataPreAd = value;
                                  model.clearDropDownFieldHierarchyWise(3,false);
                                  if(model.selectedMCUDataTypePreAd.itemCode=='CityCorp' || model.selectedMCUDataTypePerAd.itemCode=='Municipality'){
                                    model.getWardData(model.selectedDistrictDataPreAd.itemCode??"",value?.itemCode??"",'0',false);
                                  }else{
                                    model.getUMData(model.selectedDistrictDataPreAd.itemCode??"",value?.itemCode??"",false);
                                  }
                                  //model.getUMData(model.selectedDistrictDataPerAd.itemCode,value.itemCode);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrCityMCUBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataPreAd,
                                items: model.mcuDataPreAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Union
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perUnionEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text: model.selectedMCUDataTypePreAd!=null?(model.selectedMCUDataTypePreAd.itemCode=='CityCorp' || model.selectedMCUDataTypePreAd.itemCode=='Municipality')?' ':' *':'*',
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedUMDataPreAd = value;
                                  model.clearDropDownFieldHierarchyWise(4,false);
                                  model.getWardData(model.selectedDistrictDataPreAd.itemCode??'',model.selectedMCUDataPreAd.itemCode??'',value?.itemCode??'',false);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrUMEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedUMDataPreAd,
                                items: model.umDataPreAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perUnionBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text: model.selectedMCUDataTypePreAd!=null?(model.selectedMCUDataTypePreAd.itemCode=='CityCorp' || model.selectedMCUDataTypePreAd.itemCode=='Municipality')?' ':' *':'*',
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedUMDataPreAd = value;
                                  model.clearDropDownFieldHierarchyWise(4,false);
                                  model.getWardData(model.selectedDistrictDataPreAd.itemCode??"",model.selectedMCUDataPreAd.itemCode??'',value?.itemCode??"",false);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.presAddrUMBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedUMDataPreAd,
                                items: model.umDataPreAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Word
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perWardEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text: model.selectedMCUDataTypePreAd !=null?(model.selectedMCUDataTypePreAd.itemCode=='CityCorp' || model.selectedMCUDataTypePreAd.itemCode=='Municipality')?' *':' ':'',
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedWardDataPreAd = value;
                                },
                                hint: Text(
                                    model.apiSaveOfficePwdData.presAddrCityWardEng!=null?'${model.apiSaveOfficePwdData.presAddrCityWardEng}':'',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedWardDataPreAd,
                                items: model.wardDataPreAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perWardBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text: model.selectedMCUDataTypePreAd !=null?(model.selectedMCUDataTypePreAd.itemCode=='CityCorp' || model.selectedMCUDataTypePreAd.itemCode=='Municipality')?' *':' ':'',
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(ItemData? value) {
                                  model.selectedWardDataPreAd = value;
                                },
                                hint: Text(
                                    model.apiSaveOfficePwdData.presAddrCityWardBng!=null?'${model.apiSaveOfficePwdData.presAddrCityWardBng}':'',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedWardDataPreAd,
                                items: model.wardDataPreAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //House
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perHouseEn,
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
                          semanticLabel: S.of(context).perHouseEn,
                          viewModel: model,
                          controller: model.preHouseNoEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perHouseBl,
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
                          semanticLabel: S.of(context).perHouseBl,
                          viewModel: model,
                          controller: model.preHouseNoBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly,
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
                              value: model.isSamePresentAsPermanentAddress,
                              onChanged:model.apiSaveOfficePwdData.viewOnly!?null:(value) {
                                model.unFocus();
                                model.isSamePresentAsPermanentAddress = value!;
                                model.changePermanentPresentAddressCheckBox(value);
                              },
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
                        child: Row(
                          children: [
                            Text(S.of(context).perDivisionEn,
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
                                onChanged: model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedDivisionDataPerAd = value;
                                  model.clearDropDownFieldHierarchyWise(0,true);
                                  model.getDistrictData(value?.itemCode??'',true);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrDivisionEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDivisionDataPerAd,
                                items: model.divisionData.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perDivisionBl,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null: (ItemData? value) {
                                  model.unFocus();
                                  model.selectedDivisionDataPerAd = value;
                                  model.clearDropDownFieldHierarchyWise(0,true);
                                  model.getDistrictData(value?.itemCode??"",true);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrDivisionBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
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
                      //District
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perDistrictEn,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null: (ItemData? value) {
                                  model.unFocus();
                                  model.selectedDistrictDataPerAd = value;
                                  model.clearDropDownFieldHierarchyWise(1,true);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrDistrictEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDistrictDataPerAd,
                                items: model.districtDataPerAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perDistrictBL,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedDistrictDataPerAd = value;
                                  model.clearDropDownFieldHierarchyWise(1,true);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrDistrictBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedDistrictDataPerAd,
                                items: model.districtDataPerAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Address Type
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perTypeEn,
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
                                onChanged: model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedMCUDataTypePerAd = value;
                                  model.clearDropDownFieldHierarchyWise(2,true);
                                  if(model.selectedDistrictDataPerAd!=null) {
                                    model.getMCUData(model.selectedDistrictDataPerAd.itemCode??'',value?.itemCode??'',true);
                                  }
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrMCUTypeEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataTypePerAd,
                                items: model.mcuDataType.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perTypeBl,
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
                                onChanged: model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedMCUDataTypePerAd= value;
                                  model.clearDropDownFieldHierarchyWise(2,true);
                                  if(model.selectedDistrictDataPerAd!=null) {
                                    model.getMCUData(model.selectedDistrictDataPerAd.itemCode??'',value?.itemCode??"",true);
                                  }
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrMCUTypeBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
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
                      //City
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perCityEn,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null: (ItemData? value) {
                                  model.unFocus();
                                  model.selectedMCUDataPerAd = value;
                                  model.clearDropDownFieldHierarchyWise(3,true);
                                  if(model.selectedMCUDataTypePerAd.itemCode=='CityCorp' || model.selectedMCUDataTypePerAd.itemCode=='Municipality'){
                                    model.getWardData(model.selectedDistrictDataPerAd.itemCode??'',value?.itemCode??"",'0',true);
                                  }else{
                                    model.getUMData(model.selectedDistrictDataPerAd.itemCode??'',value?.itemCode??"",true);
                                  }
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrCityMCUEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataPerAd,
                                items: model.mcuDataPerAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perCityBl,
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null: model.isSamePresentAsPermanentAddress?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedMCUDataPerAd = value;
                                  model.clearDropDownFieldHierarchyWise(3,true);
                                  if(model.selectedMCUDataTypePerAd.itemCode=='CityCorp' || model.selectedMCUDataTypePerAd.itemCode=='Municipality'){
                                    model.getWardData(model.selectedDistrictDataPerAd.itemCode??'',value?.itemCode??'','0',true);
                                  }else{
                                    model.getUMData(model.selectedDistrictDataPerAd.itemCode??'',value?.itemCode??'',true);
                                  }
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrCityMCUBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedMCUDataPerAd,
                                items: model.mcuDataPerAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Union
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perUnionEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text: model.selectedMCUDataTypePerAd!=null?(model.selectedMCUDataTypePerAd.itemCode=='CityCorp' || model.selectedMCUDataTypePerAd.itemCode=='Municipality')?' ':' *':'*',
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedUMDataPerAd = value;
                                  model.clearDropDownFieldHierarchyWise(4,true);
                                  model.getWardData(model.selectedDistrictDataPerAd.itemCode??"",model.selectedMCUDataPerAd.itemCode??"",value?.itemCode??"",true);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrUMEng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedUMDataPerAd,
                                items: model.umDataPerAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perUnionBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text: model.selectedMCUDataTypePerAd!=null?(model.selectedMCUDataTypePerAd.itemCode=='CityCorp' || model.selectedMCUDataTypePerAd.itemCode=='Municipality')?' ':' *':'*',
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
                                onChanged: model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null:(ItemData? value) {
                                  model.unFocus();
                                  model.selectedUMDataPerAd = value;
                                  model.clearDropDownFieldHierarchyWise(4,true);
                                  model.getWardData(model.selectedDistrictDataPerAd.itemCode??"",model.selectedMCUDataPerAd.itemCode??"",value?.itemCode??'',true);
                                },
                                hint: Text(
                                    '${model.apiSaveOfficePwdData.permAddrUMBng}',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedUMDataPerAd,
                                items: model.umDataPerAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Word
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perWardEn,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text: model.selectedMCUDataTypePerAd !=null?(model.selectedMCUDataTypePerAd.itemCode=='CityCorp' || model.selectedMCUDataTypePerAd.itemCode=='Municipality')?' *':' ':'',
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null: (ItemData? value) {
                                  model.unFocus();
                                  model.selectedWardDataPerAd = value;
                                },
                                hint: Text(
                                    model.apiSaveOfficePwdData.permAddrCityWardEng!=null?'${model.apiSaveOfficePwdData.permAddrCityWardEng}':'',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedWardDataPerAd,
                                items: model.wardDataPerAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameEng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perWardBl,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14,
                                )
                            ),
                            RichText(
                                text:  TextSpan(
                                  text: model.selectedMCUDataTypePerAd !=null?(model.selectedMCUDataTypePerAd.itemCode=='CityCorp' || model.selectedMCUDataTypePerAd.itemCode=='Municipality')?' *':' ':'',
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
                                onChanged:model.apiSaveOfficePwdData.viewOnly!?null:model.isSamePresentAsPermanentAddress?null: (ItemData? value) {
                                  model.selectedWardDataPerAd = value;
                                },
                                hint: Text(
                                    model.apiSaveOfficePwdData.permAddrCityWardBng!=null?'${model.apiSaveOfficePwdData.permAddrCityWardBng}':'',
                                    style: TextStyle(
                                      fontFamily: 'WorkSans',
                                      color: AppColors.black,
                                      fontSize: AppSizes.form_text_field_font_size,
                                      fontWeight: FontWeight.w300,
                                      fontStyle: FontStyle.normal,
                                    )
                                ),
                                style: TextStyle(
                                  fontFamily: 'WorkSans',
                                  color: AppColors.black,
                                  fontSize: AppSizes.form_text_field_font_size,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.normal,
                                ),
                                value: model.selectedWardDataPerAd,
                                items: model.wardDataPerAd.map((ItemData e) =>
                                    DropdownMenuItem<ItemData>(value: e, child: Text("${e.itemNameBng}"))).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //House
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perHouseEn,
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
                          semanticLabel: S.of(context).perHouseEn,
                          viewModel: model,
                          controller: model.perHouseNoEng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly!||model.isSamePresentAsPermanentAddress,
                          inputType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16,),
                        child: Row(
                          children: [
                            Text(S.of(context).perHouseBl,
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
                          semanticLabel: S.of(context).perHouseBl,
                          viewModel: model,
                          controller: model.perHouseNoBng,
                          labelText: '',
                          hintText: '',
                          width: double.infinity,
                          autofocus: false,
                          readOnly: model.apiSaveOfficePwdData.viewOnly!||model.isSamePresentAsPermanentAddress,
                          inputType: TextInputType.text,
                        ),
                      ),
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

  Future<Null> showPicker(BuildContext context, EditIntroDataVM model) async {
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
