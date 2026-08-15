import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/data/state/signin_data_state.dart';
import 'package:dis_mobile/domain/usecase/generate_otp_for_doctor.dart';
import 'package:dis_mobile/domain/usecase/signin.dart';
import 'package:dis_mobile/domain/usecase/verify_otp.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

import '../../../data/model/user.dart';
import '../../../data/state/introdata_state.dart';

class VerifyOtpVM extends BaseVM {

  final VerifyOtpUseCase _verifyOtpUseCase;
  final User _user;
  VerifyOtpVM(this._user, this._verifyOtpUseCase ,{busy = false}) : super(busy: busy);

  final TextEditingController _optField = TextEditingController();
  TextEditingController get otpField => _optField;

  final PublishSubject<SignInDataState> _signInDataState =
  PublishSubject<SignInDataState>();

  Stream<SignInDataState> get signInDataState => _signInDataState.stream;

  @override
  void initState() {
    super.initState();
    _optField.text = _user?.optCode??'';
  }

  verifyOtp() async {

    print("verifyOtp ${_user.optCode}");

    if(_optField.text.isEmpty){
      _signInDataState.sink.add(SignInDataState(message: 'ওটিপি টাইপ করুন'));
      return;
    }else{

      if(_user!=null && _optField.text == _user.optCode){

        Map<String,dynamic> data = {
          'UserId':"${_user.id}",
          'OtpCode': _user.optCode
        };

        setBusy(true);

        _verifyOtpUseCase.execute(params:data).then((event) {

          setBusy(false);

          if(event.data !=null && event.data!.userName != null) {

            print("event data ${event.status}");
             //print("event data ${event.data.userName}");

            var user = event.data;

            //user!.userName =  "";
           // user!.rememberUser =  true;
            //user!.password = "";

            UserPreferences().saveUser(user!);
            //print("verifyOtp $user");
             _signInDataState.sink.add(SignInDataState(
            isSuccess: true, message: 'Sign In Success', data: user));

          }else{
             _signInDataState.sink.add(SignInDataState(message: 'Invalid OTP'));
          }

        }).catchError((e) {
          //  _signInDataState.sink.add(SignInDataState(message: 'Sign In Fail'));
          //_error = true;
          setBusy(false);
        });

      }else{
        _signInDataState.sink.add(SignInDataState(message: 'ভুল ওটিপি টাইপ করেছেন'));
        return;
      }

    }
  }

}