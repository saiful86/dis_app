import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/feature/profile/user_profile_vm.dart';
import 'package:dis_mobile/app/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/app_theme.dart';
import 'dart:io';

class UserProfileMobileView extends BasePageViewWidget<UserProfileVM> {

  @override
  Widget build(BuildContext context, UserProfileVM model) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: ScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.only(left: 20,right: 20,top: 16,bottom: 16),
          child: Column(
            children: [
              InkWell(
              onTap: ()=> model.editPhoto(),
              child: Column(
              children: [
                Container(
                  height: 110,
                  width: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: <BoxShadow>[
                      BoxShadow(color: AppTheme.grey.withOpacity(0.6), offset: const Offset(2.0, 4.0), blurRadius: 8),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(60.0)),
                    child: model.imagePath!=null && model.imagePath.isNotEmpty?Image.file(File(model.imagePath))
                        :Image.network(
                        model.user?.photo??"",
                      errorBuilder: (BuildContext context,Object exception, StackTrace? stackTrace) {
                        return Semantics(image: true, label: 'ছবি পাওয়া যায়নি', child: Image.asset(
                          "assets/images/inviteImage.png",
                          fit: BoxFit.contain,
                          width: 80,
                        )); //Icon(Icons.error);
                      },
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Edit photo'),
                    Icon(Icons.edit,size: 18)
                  ],
                ),]),
            ),
              //Name En
              Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                   // accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.nameEnTextCon,
                  autofocus: false,
                  readOnly: !model.isEditableNameEn,
                  keyboardType: TextInputType.text,
                  decoration: new InputDecoration(
                      hintText: "Enter your name",
                      labelText: 'Name En',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      /*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      ),*/
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.blueAccent
                          )
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'বিস্তারিত দেখুন',
                        icon: model.isEditableNameEn?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18),
                        onPressed: (){
                          model.isEditableNameEn=!model.isEditableNameEn;
                        },
                      )
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
              SizedBox(height: 10,),
              //Name Bn
              Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                    // accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.nameBnTextCon,
                  autofocus: false,
                  readOnly: !model.isEditableNameBn,
                  keyboardType: TextInputType.text,
                  decoration: new InputDecoration(
                      hintText: "Enter your name",
                      labelText: 'Name Bn',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      /*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      ),*/
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.blueAccent
                          )
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'বিস্তারিত দেখুন',
                        icon: model.isEditableNameBn?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18),
                        onPressed: (){
                          model.isEditableNameBn=!model.isEditableNameBn;
                        },
                      )
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
              SizedBox(height: 10,),
              // Registration No En
              Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                    // accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.registrationEnTextCon,
                  autofocus: false,
                  readOnly: !model.isEditableRegistrationEn,
                  keyboardType: TextInputType.text,
                  decoration: new InputDecoration(
                      hintText: "Enter your registration Number",
                      labelText: 'Registration',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      /*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      ),*/
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.blueAccent
                          )
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'বিস্তারিত দেখুন',
                        icon: model.isEditableRegistrationEn?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18),
                        onPressed: (){
                          model.isEditableRegistrationEn=!model.isEditableRegistrationEn;
                        },
                      )
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
              SizedBox(height: 12,),
              // Registration No Bn
              Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                    // accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.registrationBnTextCon,
                  autofocus: false,
                  readOnly: !model.isEditableRegistrationBn,
                  keyboardType: TextInputType.text,
                  decoration: new InputDecoration(
                      hintText: "Enter your registration Number",
                      labelText: 'Registration',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      /*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      ),*/
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.blueAccent
                          )
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'বিস্তারিত দেখুন',
                        icon: model.isEditableRegistrationBn?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18),
                        onPressed: (){
                          model.isEditableRegistrationBn=!model.isEditableRegistrationBn;
                        },
                      )
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
              SizedBox(height: 12,),
              Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                    // accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.designationTextCon,
                  autofocus: false,
                  readOnly: !model.isEditableDesignation,
                  keyboardType: TextInputType.text,
                  decoration: new InputDecoration(
                      hintText: "Enter your designation",
                      labelText: 'Designation',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      /*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      ),*/
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.blueAccent
                          )
                      ),
                     /* suffixIcon: IconButton(
                        tooltip: 'বিস্তারিত দেখুন',
                        icon: model.isEditableDesignation?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18),
                        onPressed: (){
                          //model.isEditableDesignation=!model.isEditableDesignation;
                        },
                      )*/
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
              SizedBox(height: 12,),
              Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                    //accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.mobileTextCon,
                  autofocus: false,
                  readOnly: !model.isEditableMobile,
                  keyboardType: TextInputType.phone,
                  maxLength: 11,
                  decoration: new InputDecoration(
                      hintText: "Enter your Mobile number",
                      labelText: 'Mobile',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.blueAccent
                          )
                      ),
                      /*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      ),*/
                      suffixIcon: IconButton(
                        tooltip: 'বিস্তারিত দেখুন',
                        icon: model.isEditableMobile?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18,),
                        onPressed: (){
                          model.isEditableMobile=!model.isEditableMobile;
                        },
                      )
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
              /*  Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                    //accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.emailTextCon,
                  autofocus: false,
                  readOnly: !model.isEditableEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: new InputDecoration(
                      hintText: "Enter your email",
                      labelText: 'Email',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      /*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      )*/
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.blueAccent
                          )
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'বিস্তারিত দেখুন',
                        icon: model.isEditableEmail?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18,),
                        onPressed: (){
                          model.isEditableEmail=!model.isEditableEmail;
                        },
                      )
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
              SizedBox(height: 12,),
            Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                    //accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.passwordTextCon,
                  autofocus: false,
                  readOnly: !model.isEditablePassword,
                  keyboardType: TextInputType.text,
                  obscureText: !model.isEditablePassword,
                  decoration: new InputDecoration(
                      hintText: "Enter your password",
                      labelText: 'Password',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      *//*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      )*//*
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.blueAccent
                          )
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'বিস্তারিত দেখুন',
                        icon: model.isEditablePassword?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18,),
                        onPressed: (){
                          model.isEditablePassword=!model.isEditablePassword;
                        },
                      )
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),*/
             // SizedBox(height: 12,),
              Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                   // accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.addressTextCon,
                  autofocus: false,
                  readOnly: !model.isEditableAddress,
                  keyboardType: TextInputType.text,
                  decoration: new InputDecoration(
                      hintText: "Enter your address",
                      labelText: 'Workplace',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      /*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      )*/
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(
                            color: Colors.blueAccent
                        )
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'বিস্তারিত দেখুন',
                        icon: model.isEditableAddress?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18,),
                        onPressed: (){
                          model.isEditableAddress=!model.isEditableAddress;
                        },
                      )
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
              SizedBox(height: 12,),
              /*
              Theme(
                data:ThemeData(
                    primaryColor: Colors.blue,
                    //accentColor: Colors.blue,
                    hintColor: AppTheme.lightText
                ),
                child:TextField(
                  controller: model.websiteTextCon,
                  autofocus: false,
                  readOnly: !model.isEditableWebsite,
                  keyboardType: TextInputType.text,
                  decoration: new InputDecoration(
                      hintText: "Enter your website",
                      labelText: 'Website',
                      hintStyle: TextStyle(color:Colors.grey,fontSize: 16),
                      /*border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      )*/
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.blueAccent
                          )
                      ),
                    suffixIcon: IconButton(
                      tooltip: 'বিস্তারিত দেখুন',
                      icon: model.isEditableWebsite?Icon(Icons.visibility,size: 18,):Icon(Icons.edit,size: 18,),
                      onPressed: (){
                        model.isEditableWebsite=!model.isEditableWebsite;
                      },
                    )
                  ),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),*/
              SizedBox(height: 10,),
              InkWell(
                onTap:()=> model.showCameraOptionsForSignature(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Signature'),
                    Container(
                        height: 120,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            border: Border.all()
                        ),
                        //model.pwdData.viewOnly?
                      child:  model.signatureImagePath!=null && model.signatureImagePath.isNotEmpty?Image.file(File(model.signatureImagePath))
                          :Image.network( model.user!.signature!,
                          errorBuilder: (BuildContext context,Object exception, StackTrace? stackTrace) {
                              return Semantics(image: true, label: 'ছবি পাওয়া যায়নি', child: Image.asset(
                              "assets/images/inviteImage.png",
                              fit: BoxFit.contain,
                              width: 80,
                              )); //Icon(Icons.error);
                              },
                         ),
                       // child: model.signatureImagePath == null && model.signatureImagePath.isEmpty? Image.network(model.user?.signature??''):Image.file(File(model.imagePath))
                      //Image.network(model.pwdData.photoUrl),
                    ),
                    SizedBox(height: 06,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text('Edit Signature  '),
                        Icon(Icons.edit,size: 18)
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Container(
                alignment: Alignment.center,
                margin: EdgeInsets.only(
                  top: 20,
                  bottom: 16,
                ),
                child: AppButton(
                  model: model,
                  onPressed: (BaseVM buttonVM) async {
                    // buttonVM.setBusy(true);
                    model.saveProfileData(context);
                    // buttonVM.setBusy(false);
                  },
                  height: 50,
                  width: 130,
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children :[
                        Icon(Icons.save_alt_sharp,color: Colors.white),
                        SizedBox(width: 10,),
                        Text(
                          'Save',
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
    );
  }

}
