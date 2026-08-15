import 'package:dis_mobile/app/feature/pwdverify/pwd_information_vm.dart';
import 'package:dis_mobile/app/feature/pwdverify/widget/DateOfBirthPicker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../base/base_page.dart';
import '../../base/base_vm.dart';
import '../../theme/theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_textfield.dart';
import '../../widgets/dropdown_day_month_year_date_picker.dart';

class PwdInformationMobileView extends BasePageViewWidget<PwdInformationVM> {
  @override
  Widget build(BuildContext context, PwdInformationVM model) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: ScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.orangeAccent,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "প্রতিবন্ধী ব্যক্তির তথ্য যাচাইয়ের জন্য নিম্নের তথ্য পূরণ করে সাবমিট বাটন চাপুন",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: "Roboto",
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 0,
              ),
              Container(
                padding: EdgeInsets.only(left: 8,right: 8),
               /* decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.all(Radius.circular(8))),*/
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Text(
                              'নিবন্ধন নম্বর',
                              style: TextStyle(
                                color: AppColors.black,
                                fontWeight: FontWeight.w400,
                                fontStyle: FontStyle.normal,
                                fontSize: 14,
                              ),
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
                          //controller: model.nameOfPWDEng,
                          labelText: '',
                          hintText: 'নিবন্ধন নম্বর লিখুন',
                          maxLength: 206,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: false,
                          inputType: TextInputType.text,
                          onChanged: (v) {
                            //print('onChanged ${v}');
                            model.FormID = v ?? '';
                          },
                        ),
                      ),

                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Text(
                              'জন্ম তারিখ',
                              style: TextStyle(
                                color: AppColors.black,
                                fontWeight: FontWeight.w400,
                                fontStyle: FontStyle.normal,
                                fontSize: 14,
                              ),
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
                      const SizedBox(height: 8),
                      DropdownDatePicker(
                        onDateChanged: (date) {
                          //print(date);
                          model.dateOfBirth = date.toString();
                        },
                      ),
                     /* DateOfBirthPicker(
                        onDateSelected: (selectedDate) {
                          model.dateOfBirth = selectedDate.toString();
                          //print("Selected Date: $selectedDate");
                        },
                      ),*/
                      Container(
                        alignment: Alignment.bottomRight,
                        margin: EdgeInsets.only(
                          top: 20,
                          bottom: 4,
                        ),
                        child: AppButton(
                          model: model,
                          onPressed: (BaseVM PwdInformationVM) async {
                            FocusScope.of(context).unfocus();
                            FocusScope.of(context).requestFocus(new FocusNode());
                            
                            // buttonVM.setBusy(true);
                              model.onClickOnSearch();
                            // buttonVM.setBusy(false);
                          },
                          height: 50,
                          width: 150,
                          child: Center(
                            child: Row(
                              children: [
                                RotatedBox(
                                    quarterTurns: 1,
                                    child: Icon(Icons.search,
                                        color: Colors.white)),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  'যাচাই করুন',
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
                    ]),
              ),
              SizedBox(
                height: 16,
              ),
              model.isVisible? Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "প্রতিবন্ধী ব্যক্তির তথ্য",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: "Roboto",
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ):model.Msg!=null && model.Msg.isNotEmpty? Container(
                padding: const EdgeInsets.all(8),
                color: Colors.redAccent,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "দুঃখিত, কোন তথ্য খুঁজে পাওয়া যায়নি",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: "Roboto",
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ):SizedBox.shrink(),
              model.isVisible
                  ? Card(
                      //clipBehavior: Clip.antiAlias,
                      //shape: ShapeBorder(),
                      elevation: 4,
                      //color: Colors.grey,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0),
                      ),
                      child: Container(
                        margin: EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /* Form Id */
                            Container(
                              height: 40.0,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'নিবন্ধন নম্বর : ',
                                    style: TextStyle(
                                      color: AppColors.greenDark,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      model.pwdVerifyData?.DisId ?? "",
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 16,
                                      ),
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
                              height: 40.0,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Name : ',
                                    style: TextStyle(
                                      color: AppColors.greenDark,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      model.pwdVerifyData?.NameEnglish ?? "",
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 14,
                                      ),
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'নাম : ',
                                    style: TextStyle(
                                      color: AppColors.greenDark,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      model.pwdVerifyData?.NameBangla ?? "",
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 14,
                                      ),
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
                              height: 40,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'পিতার নাম : ',
                                    style: TextStyle(
                                      color: AppColors.greenDark,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      model.pwdVerifyData?.FatherName ?? "",
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 14,
                                      ),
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'মাতার নাম : ',
                                    style: TextStyle(
                                      color: AppColors.greenDark,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      model.pwdVerifyData?.MotherName ?? "",
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              height: 20,
                              thickness: 2,
                            ),
                            /* DisabilityType &  DegreeofDisability */
                            Container(
                              height: 40.0,
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'প্রতিবন্ধীতার ধরন ও মাত্রা : ',
                                    style: TextStyle(
                                      color: AppColors.greenDark,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      '${model.pwdVerifyData!.DisabilityType! + "," + model.pwdVerifyData!.DegreeofDisability!}',
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              height: 20,
                              thickness: 2,
                            ),
                            /* Mobile */
                            Container(
                              height: 40.0,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'বর্তমান ঠিকানা : ',
                                    style: TextStyle(
                                      color: AppColors.greenDark,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      "${model.pwdVerifyData?.Place ?? ""},${model.pwdVerifyData?.UM ?? ""},${model.pwdVerifyData?.MCU ?? ""},${model.pwdVerifyData?.District ?? ""},,${model.pwdVerifyData?.Divsion ?? ""}",
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              height: 20,
                              thickness: 2,
                            ),
                            /* Phone */
                            Container(
                              height: 40.0,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'স্থায়ী ঠিকানা : ',
                                    style: TextStyle(
                                      color: AppColors.greenDark,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      "${model.pwdVerifyData?.Place ?? ""},${model.pwdVerifyData?.UM ?? ""},${model.pwdVerifyData?.MCU ?? ""},${model.pwdVerifyData?.District ?? ""},,${model.pwdVerifyData?.Divsion ?? ""}",
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Divider(
                              height: 20,
                              thickness: 2,
                            ),
                            /* Download Button */
                            Container(
                              alignment: Alignment.bottomRight,
                              margin: EdgeInsets.only(
                                top: 20,
                                bottom: 4,
                              ),
                              child: AppButton(
                                model: model,
                                onPressed: (BaseVM PwdInformationVM) async {
                                  FocusScope.of(context).unfocus();
                                  FocusScope.of(context).requestFocus(new FocusNode());
                                  // buttonVM.setBusy(true);
                                  model.onClickOnDownloadPDF();
                                  // buttonVM.setBusy(false);
                                },
                                height: 50,
                                width: 250,
                                child: Center(
                                  child: Row(
                                    children: [
                                      RotatedBox(
                                          quarterTurns: 4,
                                          child: Icon(Icons.save_alt_rounded,
                                              color: Colors.white)),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text(
                                        'অনুলিপি ডাউনলোড করুন',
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
                    )
                  : SizedBox.shrink(),
           /*
              Divider(height: 1,color: AppColors.gray,),
              SizedBox(
                height: 16,
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Search By NID",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: "Roboto",
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.all(Radius.circular(8))),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Text(
                              'NID No',
                              style: TextStyle(
                                color: AppColors.black,
                                fontWeight: FontWeight.w400,
                                fontStyle: FontStyle.normal,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          RichText(
                              text: TextSpan(
                                text: ' ',
                                style: TextStyle(color: Colors.red, fontSize: 16.0),
                              )),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 05,
                        ),
                        child: AppTextField(
                          viewModel: model,
                          //controller: model.nameOfPWDEng,
                          labelText: '',
                          hintText: 'NID No',
                          maxLength: 206,
                          width: double.infinity,
                          autofocus: false,
                          readOnly: false,
                          inputType: TextInputType.text,
                          onChanged: (v) {
                            //print('onChanged ${v}');
                            model.NID = v ?? '';
                          },
                        ),
                      ),
                      DateOfBirthPicker(
                        onDateSelected: (selectedDate) {
                          model.dateOfBirthForNid = selectedDate.toString();
                          //print("Selected Date: $selectedDate");
                        },
                      ),
                      Container(
                        alignment: Alignment.bottomRight,
                        margin: EdgeInsets.only(
                          top: 20,
                          bottom: 4,
                        ),
                        child: AppButton(
                          model: model,
                          onPressed: (BaseVM PwdInformationVM) async {
                            // buttonVM.setBusy(true);
                            model.onClickSearchByNID();
                            // buttonVM.setBusy(false);
                          },
                          height: 50,
                          width: 90,
                          child: Center(
                            child: Row(
                              children: [
                                RotatedBox(
                                    quarterTurns: 1,
                                    child: Icon(Icons.search,
                                        color: Colors.white)),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  'সার্চ',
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
                    ]),
              ),*/

              SizedBox(height: 16),
              model.isSearchByNIDSuccess
                  ?Text(model.Msg,style: TextStyle(fontSize: 16,color: Colors.green),)
                  : SizedBox.shrink(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
