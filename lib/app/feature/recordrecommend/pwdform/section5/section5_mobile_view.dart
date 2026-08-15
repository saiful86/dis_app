import 'package:dis_mobile/app/widgets/app_textfield.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section5data_vm.dart';
//import 'dart:io';

class RecomFormSection5MobileView extends BasePageViewWidget<RecomFormSection5VM> {

  _showDialog2(context) async {
    return showDialog(
        context: context,
        builder: (context) =>
            AlertDialog(
              title: Text('আপনি কি নিশ্চিত?'),
              content: Text('ফরম কি স্থগিত করতে চান?',style: TextStyle(fontSize: 16),),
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

  @override
  Widget build(BuildContext context, RecomFormSection5VM model) {

    _showDialog() async {

      return showDialog(
         context: context,
         builder: (context) =>
            AlertDialog(
              title: Text('আপনি কি নিশ্চিত?'),
              content: Text('ফরম কি দাখিল করতে চান?'),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(false);
                    },
                    child: Text('না')),
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(true);
                    },
                    child: Text('হ্যা')),
              ],
            ));
    }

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
                  child: Text('6 / 6',
                      style: TextStyle(
                        color: AppColors.gray,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center),
                ),
                SizedBox(height: 8,),
                Container(
                  margin: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    /*  Container(
                        margin: EdgeInsets.only(
                          top: 5,
                          bottom: 10
                        ),
                        child: Text('[ সেকশন-৫: ছবিসহ পরিচয়পত্র প্রদানের লক্ষ্যে শনাক্তকারী ডাক্তার/কনসালট্যান্ট কর্তৃক প্রতিবন্ধিতা শনাক্তকরণের পর ছবি তুলতে হবে ]',
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                            )
                        ),
                      ),

                      SizedBox(height: 8,),
                      //is Eye problem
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
                                  text: 'ছবি আপলোড করুন',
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
                            SizedBox(height: 5,),
                            Column(
                              children: [
                                new Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 120,
                                      width: 120,
                                      decoration: BoxDecoration(
                                        border: Border.all()
                                      ),
                                      child:
                                      model.pwdData.viewOnly!?Image.network(model.pwdData.photoUrl??""):
                                      model.imagePath == null ? Semantics(image: true, label: 'ছবি পাওয়া যায়নি', child: Image.asset("assets/images/inviteImage.png")):Image.file(File(model.imagePath)),
                                      //Image.network(model.pwdData.photoUrl),
                                    ),
                                    SizedBox(width: 10,),
                                    model.pwdData.viewOnly!?Container(height: 0,width: 0,):
                                    AppButton(
                                      //model: model,
                                      onPressed:(BaseVM buttonVM) {
                                        FocusScope.of(context).unfocus();
                                        //buttonVM.setBusy(true);
                                        model.showCameraOptions();
                                        //buttonVM.setBusy(false);
                                      },
                                      height: 44,
                                      width: 102,
                                      child: Center(
                                        child: Text(
                                          'আপলোড',
                                          style: TextStyle(
                                            color: AppColors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            fontStyle: FontStyle.normal,
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16,),*/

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
                                  text: 'Name of Data Entry Operator',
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
semanticLabel: 'Data Entry Operator Name, English',
                                  viewModel: model,
                                  controller: model.nameOfDataEntryOperatorEng,
                                  labelText: '',
                                  hintText: '',
                                  maxLength: 16,
                                  width: double.infinity,
                                  autofocus: false,
                                  readOnly: true,
                                  inputType: TextInputType.text,
                                ),
                              ),
                            ),
                            SizedBox(height:20),
                            RichText(
                              text: TextSpan(
                                  text: 'ডাটা এন্ট্রিকারীর নাম ',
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
semanticLabel: 'Data Entry Operator Name, Bengali',
                                  viewModel: model,
                                  controller: model.nameOfDataEntryOperatorBng,
                                  labelText: '',
                                  hintText: '',
                                  maxLength: 16,
                                  width: double.infinity,
                                  autofocus: false,
                                  readOnly: true,
                                  inputType: TextInputType.text,
                                ),
                              ),
                            ),
                            SizedBox(height:20),

                          ],
                        ),
                      ),

                      SizedBox(height: 16,),
                      //---------------------------
                    ],
                  ),
                ),
                SizedBox(height: 8,),
                Container(
                  margin: EdgeInsets.only(
                    top: 10,
                    bottom: 16,
                  ),
                  child:model.pwdData.viewOnly!?Container(height: 0,width: 0,):AppButton(
                    model: model,
                    onPressed: (BaseVM buttonVM) async {
                      FocusScope.of(context).unfocus();
                      bool status = await _showDialog();
                      //buttonVM.setBusy(true);
                      if(status) {
                        model.submit(S.of(context));
                      }
                      //buttonVM.setBusy(false);
                    },
                    height: 44,
                    width: 140,
                    child: Center(
                      child: Text(
                        'দাখিল করুন',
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
                SizedBox(height: 8,),
                !model.pwdData.viewOnly!?Container(height: 0,width: 0,):
                Container(
                  margin: EdgeInsets.only(
                    top: 20,
                    bottom: 16,
                  ),
                  child: AppButton(
                    model: model,
                    //color: Colors.deepOrangeAccent,
                    onPressed: (BaseVM buttonVM) async {
                      bool status = await _showDialog2(context);
                      if(status) {
                        model.close();
                      }
                    },
                    height: 44,
                    width: 140,
                    child: Center(
                      child: Text(
                        'স্থগিত করুন',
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
                /*Container(
                  margin: EdgeInsets.only(
                    top: 20,
                    bottom: 16,
                  ),
                  child: AppButton(
                    model: model,
                    color: Colors.deepOrangeAccent,
                    onPressed: (BaseVM buttonVM) async {
                      model.close();
                    },
                    height: 44,
                    width: 100,
                    child: Center(
                      child: Text(
                        'স্থগিত করুন',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontStyle: FontStyle.normal,
                        ),
                      ),
                    ),
                  ),
                ),*/
              ],
            ),
          ],
        ),
      ),
    );
  }
}
