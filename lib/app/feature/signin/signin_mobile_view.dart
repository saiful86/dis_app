import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/constants/home_theme.dart';
import 'package:dis_mobile/app/widgets/login_button.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:flutter/services.dart';
import 'signin_vm.dart';

class SignInMobileView extends BasePageViewWidget<SignInVM>{

  @override
  Widget build(BuildContext context, SignInVM model) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final border = OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(90.0)),
        borderSide: BorderSide(
          color: AppColors.background,
        )
    );

    print(height);

    double sizeBetween = height / 20;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.black),
        systemOverlayStyle: SystemUiOverlayStyle.dark,

      ),
      backgroundColor: HomeTheme.background,
      body: SingleChildScrollView(
            child: Container(
             // height: height * 0.9,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    height: sizeBetween,
                  ),
                  Text('Ministry of Social Welfare',

                    style: TextStyle(fontSize: 22,color: Colors.black54,fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 6.0,
                  ),
                  Text('Department of Social Services',
                    style: TextStyle(fontSize: 18,color: Colors.black54,fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 8.0,
                  ),
                  Text('Government of the People\'s Republic of Bangladesh',
                    style: TextStyle(fontSize: 14,color: Colors.black54,fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 26.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                          color: Colors.blue,
                          child: Semantics(image: true, label: 'লোগো - প্রতিবন্ধী শনাক্তকরণ কর্মসূচি', child: Image.asset('assets/images/logo_diss.png',height: 55,width: 55,))),
                      SizedBox(width: 8.0,),
                      Semantics(image: true, label: 'লোগো - বাংলাদেশ সরকার', child: Image.asset('assets/images/ic_gov_cricle.png', height: 55,width: 55,)),
                      SizedBox(width: 8.0,),
                      Semantics(image: true, label: 'লোগো - সমাজ সেবা অধিদপ্তর', child: Image.asset('assets/images/logo_social.png',height: 55,width: 55,)),
                    ],
                  ),
                  SizedBox(
                    height: 12.0,
                  ),
                  SizedBox(
                    child: Text('প্রতিবন্ধিতা তথ্য সিস্টেমে আপনাকে স্বাগতম।',
                      style: Theme.of(context).textTheme.bodyLarge,
                      //style: TextStyle(fontSize: 18,color: Color(0xFF007bff),fontWeight: FontWeight.w700),
                    ),
                  ),
                  SizedBox(
                    height: sizeBetween,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0,right: 16.0),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        //cursorColor: Colors.red,
                        textSelectionTheme: TextSelectionThemeData(
                          cursorColor: Colors.red, //<-- SEE HERE
                        ),
                        hintColor: Colors.transparent,
                      ),
                      child: TextFormField(
                        controller: model.userIdEC,
                        autofocus: false,
                        decoration: InputDecoration(
                            focusedBorder: border,
                            border: border,
                            disabledBorder: border,
                            enabledBorder: border,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 12.0),
                              child: Icon(
                                Icons.person,
                                color: Colors.black45,
                              ),
                            ),
                            labelStyle: TextStyle(
                                color: Colors.black45, fontFamily: "WorkSansLight"),
                            hintStyle: TextStyle(
                                color: Colors.black45, fontFamily: "WorkSansLight"),
                            filled: true,
                            fillColor: AppColors.white,
                            hintText: 'Enter User ID'),
                        keyboardType: TextInputType.text,
                      ),
                    ),
                  ),

                  SizedBox(
                    height: 10.0,
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 16.0,right: 16.0),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        //cursorColor: Colors.red,
                        textSelectionTheme: TextSelectionThemeData(
                          cursorColor: Colors.red, //<-- SEE HERE
                        ),
                        hintColor: Colors.transparent,
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                            focusedBorder: border,
                            border: border,
                            disabledBorder: border,
                            enabledBorder: border,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 12.0),
                              child: Icon(
                                Icons.vpn_key_sharp,
                                color: Colors.black45,
                              ),
                            ),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.only(right: 12.0),
                              child: IconButton(
                                tooltip: 'লুকান',
                                onPressed: ()=> model.visiblePassword = !model.visiblePassword,
                                icon: ExcludeSemantics(child: Icon (model.visiblePassword?Icons.visibility_off_outlined:Icons.remove_red_eye_outlined,color: Colors.black45)),
                              ),
                            ),
                            labelStyle: TextStyle(
                                color: Colors.black45, fontFamily: "WorkSansLight"),
                            hintStyle: TextStyle(
                                color: Colors.black45, fontFamily: "WorkSansLight"),
                            filled: true,
                            fillColor: AppColors.white,
                            hintText: 'Enter Password'),
                        controller: model.userPasswordEC,
                        autofocus: false,
                        keyboardType: TextInputType.text,
                        obscureText: model.visiblePassword?false:true,
                        obscuringCharacter: '*',
                        //maxLength: 10,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Row(mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: model.areYouDoctor,
                            onChanged: (value){ model.areYouDoctor = value??false;},
                            activeColor: Colors.blue,
                            hoverColor: Colors.red,
                            checkColor: Colors.white,
                          ),
                          Text('Are you a doctor?',style: TextStyle(fontSize:16 ),)
                        ],),

                      ),
                      Expanded(
                        child: CheckboxListTile(
                          value: model.checkedRemember,
                          onChanged: (value){
                            model.checkedRemember = value??false;
                            //print(value);
                          },
                          title: Text('Remember',style: TextStyle(fontSize:16 ),),
                          activeColor: Colors.blue,
                          checkColor: Colors.white,
                          controlAffinity: ListTileControlAffinity.leading,
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left:16.0,right: 16.0),
                    child: LoginButton(
                        model:model,
                        hints: 'Login Button',
                        //color: AppColors.primaryColor,
                        onPressed: (BaseVM buttonVM) async {
                          buttonVM.setBusy(true);
                         await model.submit(S.of(context), model.userIdEC.text, model.userPasswordEC.text);
                          buttonVM.setBusy(false);
                        },
                      height: 50,
                      child: Center(
                        child: Text(
                          'Login',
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
                 SizedBox(
                    height: 16.0,
                  ),
                  /*GestureDetector(
                    onTap: (){},
                    child: Text('Forgot password ?',
                      style: TextStyle(fontSize: 16,color: Colors.blue,fontWeight: FontWeight.bold),),
                  ),*/
                  //Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: Container(
                      alignment: Alignment.bottomRight,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('©সমাজসেবা অধিদফতর  | সমাজকল্যাণ মন্ত্রণালয়',
                            style: TextStyle(fontSize: 15,color: Colors.blue,fontWeight: FontWeight.normal,fontStyle: FontStyle.italic),),
                          Text('Developed by 4Beasts Solutions',
                            style: TextStyle(fontSize: 15,color: Colors.blue,fontWeight: FontWeight.normal,fontStyle: FontStyle.italic),)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 16.0,
                  ),
                ],
              ),
            ),
          ),
    );
  }

  void _showForgotPassword() {
   // Navigator.of(context).pushNamed(OpenFlutterEcommerceRoutes.forgotPassword);
  }

  void _validateAndSend() {
  /*  if (emailKey.currentState.validate() != null) {
      return;
    }
    if (passwordKey.currentState.validate() != null) {
      return;
    }*/
   /* BlocProvider.of<SignInBloc>(context).add(
      SignInPressed(
        email: emailController.text,
        password: passwordController.text,
      ),
    );*/
  }

}