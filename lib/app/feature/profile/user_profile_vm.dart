import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/data/network/request/user_profile_request.dart';
import 'package:dis_mobile/data/state/profile_data_state.dart';
import 'package:dis_mobile/domain/usecase/user_profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'dart:io';
import "package:async/async.dart";
import 'package:path/path.dart';
import 'package:http/http.dart' as http;

import '../../constants/app_theme.dart';

class UserProfileVM extends BaseVM {
  User? _user;
  final UserProfileUseCase? _userProfileUseCase;

  final TextEditingController _nameEnTextCon = TextEditingController();
  final TextEditingController _nameBnTextCon = TextEditingController();
  final TextEditingController _registrationEnTextCon = TextEditingController();
  final TextEditingController _registrationBnTextCon = TextEditingController();
  final TextEditingController _designationTextCon = TextEditingController();
  final TextEditingController _mobileTextCon = TextEditingController();
  final TextEditingController _passwordTextCon = TextEditingController();
  final TextEditingController _emailTextCon = TextEditingController();
  final TextEditingController _addressTextCon = TextEditingController();
  final TextEditingController _websiteTextCon = TextEditingController();

  bool _isEditableNameEn = false;
  bool _isEditableNameBn = false;
  bool _isEditableRegistrationEn = false;
  bool _isEditableRegistrationBn = false;
  bool _isEditableDesignation = false;
  bool _isEditableMobile = false;
  bool _isEditableEmail = false;
  bool _isEditablePassword = false;
  bool _isEditableAddress = false;
  bool _isEditableWebsite = false;

  UserProfileVM(this._user, this._userProfileUseCase, {busy = false})
      : super(busy: busy) {
    _nameEnTextCon.text = _user?.name ?? '';
    _registrationEnTextCon.text = _user?.registrationNumBn ?? '';
    _designationTextCon.text = _user?.designation ?? '';
    _mobileTextCon.text = _user?.phone ?? '';
    _passwordTextCon.text = _user?.password ?? '';
    _emailTextCon.text = _user?.email ?? '';
    _addressTextCon.text = '';
    _websiteTextCon.text = '';
  }

  TextEditingController get nameEnTextCon => _nameEnTextCon;
  TextEditingController get nameBnTextCon => _nameBnTextCon;
  TextEditingController get registrationEnTextCon => _registrationEnTextCon;
  TextEditingController get registrationBnTextCon => _registrationBnTextCon;
  TextEditingController get designationTextCon => _designationTextCon;
  TextEditingController get passwordTextCon => _passwordTextCon;
  TextEditingController get mobileTextCon => _mobileTextCon;
  TextEditingController get emailTextCon => _emailTextCon;
  TextEditingController get addressTextCon => _addressTextCon;
  TextEditingController get websiteTextCon => _websiteTextCon;

  User? get user => _user;

  String? _imagePath;

  String get imagePath => _imagePath ?? '';

  set imagePath(String value) {
    _imagePath = value;
    notifyListeners();
  }

  String? _signatureImagePath;

  String get signatureImagePath => _signatureImagePath ?? '';
  set signatureImagePath(String value) {
    _signatureImagePath = value;
    notifyListeners();
  }

  bool get isEditableNameEn => _isEditableNameEn;
  set isEditableNameEn(bool value) {
    _isEditableNameEn = value;
    notifyListeners();
  }

  bool get isEditableNameBn => _isEditableNameBn;
  set isEditableNameBn(bool value) {
    _isEditableNameBn = value;
    notifyListeners();
  }

  bool get isEditableRegistrationEn => _isEditableRegistrationEn;
  set isEditableRegistrationEn(bool value) {
    _isEditableRegistrationEn = value;
    notifyListeners();
  }

  bool get isEditableRegistrationBn => _isEditableRegistrationBn;
  set isEditableRegistrationBn(bool value) {
    _isEditableRegistrationBn = value;
    notifyListeners();
  }


  bool get isEditableDesignation => _isEditableDesignation;
  set isEditableDesignation(bool value) {
    _isEditableDesignation = value;
    notifyListeners();
  }

  bool get isEditableMobile => _isEditableMobile;
  set isEditableMobile(bool value) {
    _isEditableMobile = value;
    notifyListeners();
  }

  bool get isEditableEmail => _isEditableEmail;
  set isEditableEmail(bool value) {
    _isEditableEmail = value;
    notifyListeners();
  }

  bool get isEditablePassword => _isEditablePassword;
  set isEditablePassword(bool value) {
    _isEditablePassword = value;
    notifyListeners();
  }

  bool get isEditableAddress => _isEditableAddress;
  set isEditableAddress(bool value) {
    _isEditableAddress = value;
    notifyListeners();
  }

  bool get isEditableWebsite => _isEditableWebsite;
  set isEditableWebsite(bool value) {
    _isEditableWebsite = value;
    notifyListeners();
  }

  final PublishSubject<ProfileDataState> _profileDataState =
      PublishSubject<ProfileDataState>();

  Stream<ProfileDataState> get profileDataState => _profileDataState.stream;

  @override
  void initState() {
    super.initState();
    print('initState');
  }

  void editPhoto() {
    showCameraOptions();
  }

  showCameraOptions() {
    _profileDataState.sink.add(ProfileDataState(
        isSuccess: true,
        message: '',
        data: null,
        actionType: ActionType.ShowCameraOption));
  }

  showCameraOptionsForSignature() {
    _profileDataState.sink.add(ProfileDataState(
        isSuccess: true,
        message: '',
        data: null,
        actionType: ActionType.ShowCameraOptionForSignature));
  }

  void getUserProfile() {

    print(' Profile : ${user?.id}, ${user?.roleName}');
    UserProfileRequest? request = null;

    if(user?.roleName=='Doctor'){
      request = UserProfileRequest(actionType: 'd_view', reqBody: {'UserId': user?.id ?? 0});
    }else{
      request = UserProfileRequest(actionType: 'view', reqBody: {'OfficeUserId': user?.id ?? 0});
    }

    _userProfileUseCase?.execute(params: request)?.then((event) {

      if (event.data != null) {

        _user ??= User();

        if(user?.roleName=='Doctor'){
          _nameEnTextCon.text = event.data.doctorNameEn;
          _nameBnTextCon.text = event.data.doctorNameBn;
          _registrationEnTextCon.text = event.data.registrationNumEn;
          _registrationBnTextCon.text = event.data.registrationNumBn;
          _designationTextCon.text = event.data.designation;
          _mobileTextCon.text = event.data.mobile;
          _addressTextCon.text = event.data.workplace;

          _user!.doctorNameBn = event.data.doctorNameBn;
          _user!.registrationNumEn = event.data.registrationNumBn;
          _user!.designation = event.data.designation;
          _user!.name = event.data.designation;
          _user!.phone = event.data.phone;
          _user!.email = event.data.email;
          _user!.address = event.data.address;
          _user!.website = event.data.website;
          _user!.photo = event.data.photo;
          _user!.signature = event.data.signature;

        }else{
          _nameEnTextCon.text = event.data.name;
          _mobileTextCon.text = event.data.phone;

          _user!.name = event.data.name;
          _user!.phone = event.data.phone;
          _user!.email = event.data.email;
          _user!.address = event.data.address;
          _user!.website = event.data.website;
          _user!.photo = event.data.photo;
          _user!.signature = event.data.signature;
          _addressTextCon.text = event.data.address;
          _emailTextCon.text = event.data.email;
          _websiteTextCon.text = event.data.website;
        }

        event.data.password = user!.password;
        event.data.rememberUser = user!.rememberUser;

        notifyListeners();

        //UserPreferences().saveUser(event.data);
        UserPreferences().saveUser(_user!);

        _profileDataState.sink.add(ProfileDataState(
            message: '',
            data: event.data,
            isSuccess: true,
            actionType: ActionType.SaveData));
      }
    }).catchError((e) {
      //
    });
  }


  bool saveProfileData(BuildContext context) {
    unFocus(context);

    if (nameEnTextCon.text.isEmpty) {
      _profileDataState.sink.add(ProfileDataState(message: 'Empty - Name'));
      return false;
    }

    if (mobileTextCon.text.isEmpty) {
      _profileDataState.sink
          .add(ProfileDataState(message: 'Empty - Mobile Number'));
      return false;
    }

    if (mobileTextCon.text.length < 11) {
      _profileDataState.sink
          .add(ProfileDataState(message: 'Enter 11 digit valid mobile number'));
      return false;
    }

    /*if (user!.password == null || user!.password!.isEmpty) {
      UserPreferences().removeUserWithoutRememberUser();

      _profileDataState.sink.add(ProfileDataState(
          message: 'Session out',
          actionType: ActionType.Logout,
          isSuccess: true));

      return false;
    }*/

    var reqBody;
    UserProfileRequest request;

    if(user?.roleName=='Doctor'){
      reqBody = {
        "Password": "",
        "DoctorNameEng": nameEnTextCon.text,
        "DoctorNameBng": nameBnTextCon.text,
        "RegistrationNumberEng": registrationEnTextCon.text,
        "RegistrationNumberBng": registrationBnTextCon.text,
        "DesignationId": "1",
        "Workplace": addressTextCon.text,
        "Mobile": mobileTextCon.text
      };
      request = UserProfileRequest( actionType: 'd_edit', reqBody: reqBody, userId: user?.id ?? 0);

    }else{
      reqBody = {
        "PassWord": passwordTextCon.text,
        "Name": nameEnTextCon.text,
        "Email": emailTextCon.text,
        "Phone": mobileTextCon.text,
        "Address": addressTextCon.text,
        "Website": websiteTextCon.text
      };

       request = UserProfileRequest( actionType: 'edit', reqBody: reqBody, userId: user?.id ?? 0);

    }

    setBusy(true);

    print(request.reqBody.toString());

    _userProfileUseCase?.execute(params: request)?.then((event) {
      setBusy(false);

      if (event.data != null && event.data.status) {
        getUserProfile();

        _profileDataState.sink.add(ProfileDataState(
            message: 'Successfully saved data',
            isSuccess: true,
            actionType: ActionType.ShowSuccessMessage));
      } else {
        _profileDataState.sink.add(ProfileDataState(
            message: 'Fail, please try again', isSuccess: false));
      }
    }).catchError((e) {
      setBusy(false);
      _profileDataState.sink.add(ProfileDataState(
          message: 'Fail, please try again', isSuccess: false));
    });

    return true;
  }

  Future uploadPhoto(String imagePath) async {
    this.imagePath = imagePath;

    File imageFile = File(imagePath);
    var stream =
        new http.ByteStream(DelegatingStream.typed(imageFile.openRead()));
    var length = await imageFile.length();
    Map<String, String> headers = {
      "X-ApiKey": "ZGlzIzEyMw==",
      "Authorization": "Basic ZGlzYXBpdXNlcjpkaXMjMTIz"
    };

    var uri;
    if(user?.roleName=='Doctor'){
      uri = Uri.parse(
          '${Constants.BASE_URL}/doctor/profile/digitaldata/update?UserId=${user?.id ?? 0}');
    }else{
      uri = Uri.parse(
          '${Constants.BASE_URL}/ApiUpdateOfficeUserProfilePicSign?OfficeUserId=${user?.id ?? 0}');
    }

    var request = new http.MultipartRequest("PUT", uri);
    var multipartFileSign = new http.MultipartFile('PhotoFile', stream, length,
        filename: basename(imageFile.path));
    request.files.add(multipartFileSign);

    var oldUrls;
    if(user?.roleName=='Doctor'){
      oldUrls = user!.photo!.split('Photo');
      if(oldUrls.length >1) {
        request.fields.addAll({'OldPhotoFile': '${oldUrls[1]}'});
      }
    }else{
      oldUrls = user!.photo!.split('Documents');
      if(oldUrls.length >1) {
        request.fields.addAll({'OldPhotoFile': '/Documents${oldUrls[1]}'});
      }
    }

    request.headers.addAll(headers);

    var response = await request.send();

    if (response.statusCode == 200) {
      getUserProfile();

      _profileDataState.sink.add(ProfileDataState(
          isSuccess: true,
          message: 'Successfully, Uploaded your photo',
          actionType: ActionType.ShowSuccessMessage));
    } else {
      _profileDataState.add(ProfileDataState(
        isSuccess: false,
        message: 'Fail, Please try again',
      ));
    }
  }

  Future uploadSignature(String imagePath) async {
    this.signatureImagePath = imagePath;

    File imageFile = File(imagePath);
    var stream =
        new http.ByteStream(DelegatingStream.typed(imageFile.openRead()));
    var length = await imageFile.length();
    Map<String, String> headers = {
      "X-ApiKey": "ZGlzIzEyMw==",
      "Authorization": "Basic ZGlzYXBpdXNlcjpkaXMjMTIz"
    };

    var uri;
    if(user?.roleName=='Doctor'){
      uri = Uri.parse(
          '${Constants.BASE_URL}/doctor/profile/digitaldata/update?UserId=${user?.id ?? 0}');
    }else{
      uri = Uri.parse(
          '${Constants.BASE_URL}/ApiUpdateOfficeUserProfilePicSign?OfficeUserId=${user?.id ?? 0}');
    }

    var request = new http.MultipartRequest("PUT", uri);
    var multipartFileSign = new http.MultipartFile(
        'SignatureFile', stream, length,
        filename: basename(imageFile.path));
    request.files.add(multipartFileSign);

    var oldUrls;
    if(user?.roleName=='Doctor'){
      oldUrls = user!.photo!.split('Photo');
      if(oldUrls.length >1) {
        request.fields.addAll({'OldPhotoFile': '${oldUrls[1]}'});
      }
    }else{
      oldUrls = user!.photo!.split('Documents');
      if(oldUrls.length >1) {
        request.fields.addAll({'OldPhotoFile': '/Documents${oldUrls[1]}'});
      }
    }

    request.headers.addAll(headers);

    var response = await request.send();

    if (response.statusCode == 200) {
      getUserProfile();

      _profileDataState.sink.add(ProfileDataState(
          isSuccess: true,
          message: 'Successfully, Uploaded your signature',
          actionType: ActionType.ShowSuccessMessage));
    } else {
      _profileDataState.add(ProfileDataState(
        isSuccess: false,
        message: 'Fail, Please try again',
      ));
    }
  }

  void unFocus(BuildContext context) {
    FocusScope.of(context).unfocus();
    FocusScope.of(context).requestFocus(new FocusNode());
  }

  @override
  void dispose() {
    print(' Records vm dispose');
    _profileDataState.close();
    super.dispose();
  }
}
