import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/data/state/signin_data_state.dart';
import 'package:dis_mobile/domain/usecase/generate_otp_for_doctor.dart';
import 'package:dis_mobile/domain/usecase/signin.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

import '../../../data/model/user.dart';
import '../../helpers/network_service.dart';

class SignInVM extends BaseVM {

  final SignInUseCase _signInUseCase;
  final GenerateOtpUseCase _generateOtpUseCase;

  final TextEditingController userIdEC = TextEditingController();
  final TextEditingController userPasswordEC = TextEditingController();

  SignInVM(this._signInUseCase,this._generateOtpUseCase, {busy = false}) : super(busy: busy);

  @override
  void initState() {
    super.initState();
    UserPreferences preferences = new UserPreferences();
    preferences.getUser().then((user){
      userIdEC.text = user?.userName??'';
      checkedRemember = user?.rememberUser??false;
    });
  }

  bool  _visiblePassword = false;

  bool _checkedRemember = false;
  bool get checkedRemember => _checkedRemember;
  set checkedRemember(bool value) {
    _checkedRemember = value;
    notifyListeners();
  }

  bool _areYouDoctor = false;
  bool get areYouDoctor => _areYouDoctor;
  set areYouDoctor(bool value) {
    _areYouDoctor = value;
    notifyListeners();
  }

  bool get visiblePassword => _visiblePassword;

  set visiblePassword(bool value) {
    _visiblePassword = value;
    notifyListeners();
  }

  final PublishSubject<SignInDataState> _signInDataState =
  PublishSubject<SignInDataState>();

  Stream<SignInDataState> get signInDataState => _signInDataState.stream;

  Future<bool> submit (S localisation, String userName, String userPassword) async {

   // bool connectivity = await Connectivity.internetConnectivity();
    bool connectivity = await NetworkService.hasInternetConnection();
    if(!connectivity){
      _signInDataState.sink.add(SignInDataState(
          isSuccess: false,
          message: 'দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return false;
    }

    if(userName.isEmpty){
      _signInDataState.sink.add(SignInDataState(message: 'Please Enter User Name'));
      return false;
    }

    if(userPassword.isEmpty){
      _signInDataState.sink.add(SignInDataState(message: 'Please Enter User Password'));
      return false;
    }

    areYouDoctor?generateOtp(userName,userPassword): getSingIn(userName,userPassword);

    return true;

  }

  getSingIn(String userName, String password) async {

    //print("getSingIn ");

    Map<String,dynamic> data = {
      'UserName':userName,
      'Password':password
    };

    setBusy(true);

    _signInUseCase.execute(params:data).then((event) {

      setBusy(false);

      if(event.data !=null && event.data!.userName != null) {

        var user = event.data;
        user!.rememberUser =  checkedRemember;
        user!.password = userPasswordEC.text.toString();

        UserPreferences().saveUser(user);

        _signInDataState.sink.add(SignInDataState(
            isSuccess: true, message: 'Sign In Success', data: user));

      }else{
        _signInDataState.sink.add(SignInDataState(message: 'Invalid User Password'));
      }

    }).catchError((e) {
      _signInDataState.sink.add(SignInDataState(message: 'Sign In Fail'));
      //_error = true;
      setBusy(false);
    });

  }

  generateOtp(String userName, String password) async {

    //print("generateOtp $userName $password");

    Map<String,dynamic> data = {
      'RegistrationNo':userName,
      'Password':password
    };

    setBusy(true);

    _generateOtpUseCase.execute(params:data).then((event) {

      setBusy(false);

      if(event.data !=null && event.data!.UserId != null  && event.data!.UserId! > 0) {

        User user = User(id: event.data!.UserId, optCode: event.data!.OtpCode);

        _signInDataState.sink.add(SignInDataState(isSuccess: true, message: 'Sign In Success', data: user));

      }else{
        _signInDataState.sink.add(SignInDataState(message: 'Invalid User Password'));
      }

    }).catchError((e) {
      _signInDataState.sink.add(SignInDataState(message: 'Sign In Fail'));
      setBusy(false);
    });

  }

  @override
  void dispose() {
    _signInDataState.close();
    super.dispose();
  }

}