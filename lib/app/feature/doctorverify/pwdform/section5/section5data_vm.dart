import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/app/helpers/static_fields.dart';
import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/network/request/doctor_approval_request.dart';
import 'package:dis_mobile/data/state/doctor_verify_pwd_data_state.dart';
import 'package:dis_mobile/domain/usecase/save_doctor_verify_pwd_data.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'dart:developer' as developer;
import 'dart:io';
import "package:async/async.dart";
import 'package:path/path.dart';
import 'package:http/http.dart' as http;

import '../../../../constants/app_theme.dart';
import '../../../../helpers/network_service.dart';

class DoctorVerifyFormSection5VM extends BaseVM {

  final PwdData _pwdData;

  final ApiSaveOfficePwdData _apiSaveOfficePwdData;

  final SaveDoctorVerifyPWDDataUseCase _saveDoctorVerifyPWDDataUseCase;

  final TextEditingController _nameOfDataEntryOperatorEng = TextEditingController();
  final TextEditingController _nameOfDataEntryOperatorBng = TextEditingController();
  //final TextEditingController _dateOfDeathOFDisPerson = TextEditingController();

  final UserPreferences _preferences;

  bool isSentPhoto = false;
  User _user;

  String _imagePath = '';

  DoctorVerifyFormSection5VM(this._pwdData, this._apiSaveOfficePwdData,
      this._saveDoctorVerifyPWDDataUseCase, this._preferences,this._user, {busy = false}) : super(busy: busy){

    if(_pwdData.viewOnly!) {
      _nameOfDataEntryOperatorEng.text = _pwdData?.dataEntryNameEnglish??'';
      _nameOfDataEntryOperatorBng.text = _pwdData?.dataEntryNameBangla??'';
    }else{
      //Editable
      if(_user.roleName == UserRole.DEO){
        _nameOfDataEntryOperatorEng.text = _user?.userName??'';
        _nameOfDataEntryOperatorBng.text = _user?.name??'';
      }else{
        _nameOfDataEntryOperatorEng.text = _pwdData?.dataEntryNameEnglish??'';
        _nameOfDataEntryOperatorBng.text = _pwdData?.dataEntryNameBangla??"";
      }
    }

  }

  PwdData get pwdData => _pwdData;

  String get imagePath => _imagePath;

  set imagePath(String value) {
    _imagePath = value;
    notifyListeners();
  }

  final PublishSubject<DoctorVerifyPWDDataState> _section5DataState = PublishSubject<DoctorVerifyPWDDataState>();

  Stream<DoctorVerifyPWDDataState>? get section5DataState => _section5DataState.stream;


  TextEditingController get nameOfDataEntryOperatorEng =>
      _nameOfDataEntryOperatorEng;

  TextEditingController get nameOfDataEntryOperatorBng =>
      _nameOfDataEntryOperatorBng;

  //TextEditingController get dateOfDeathOFDisPerson => _dateOfDeathOFDisPerson;

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;
  set selectedDate(DateTime value) {
    _selectedDate = value;
    notifyListeners();
  }


  Future<void> selectDateOfDeath(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));

    if (picked != null){
      final f = new DateFormat('yyyy-MM-dd');
     // dateOfDeathOFDisPerson.text =  f.format(picked);
    }
  }


  showCameraOptions(){
    _section5DataState.add(DoctorVerifyPWDDataState(
        isSuccess: true,
        message: '',
        data: null,
        actionType: ActionType.ShowCameraOption
    ));
  }

  close(){
    _section5DataState.add(DoctorVerifyPWDDataState(
        isSuccess: true,
        message: '',
        data:null,
        actionType:ActionType.Close ));
  }

  Future<bool> submit( S localisation ) async {

   // bool value = await Connectivity.internetConnectivity();
    bool connectivity = await NetworkService.hasInternetConnection();
    if(!connectivity) {
      _section5DataState.sink.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: 'দুঃখিত, ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return false;
    }

    if (imagePath==null || imagePath.isEmpty) {
      _section5DataState.sink
          .add(DoctorVerifyPWDDataState(
          message: 'ছবি আপলোড করুন'));
      return false;
    }

    saveFormDataToApiSaveOfficePwdData();

     /*developer.log(
        'log me',
        name: 'my.app.category',
        error: _apiSaveOfficePwdData.toJsonForDoctorApprove().toString()
    );*/

    submitFormData();

    return false;
  }

  saveFormDataToApiSaveOfficePwdData() {

    _apiSaveOfficePwdData.formNoEnglish = '';
    _apiSaveOfficePwdData.formNoBangla = '';
    _apiSaveOfficePwdData.photoNoEnglish = '';
    _apiSaveOfficePwdData.photoNoBangla = '';
    _apiSaveOfficePwdData.photoCentreNoEnglish = '';
    _apiSaveOfficePwdData.photoCentreNoBangla = '';
    _apiSaveOfficePwdData.photoDate ='';
    _apiSaveOfficePwdData.photoTime = '';
    _apiSaveOfficePwdData.photographerNameEnglish = '';
    _apiSaveOfficePwdData.photographerNameBangla = '';
    _apiSaveOfficePwdData.dataEntryNameEnglish = _nameOfDataEntryOperatorEng.text;
    _apiSaveOfficePwdData.dataEntryNameBangla = _nameOfDataEntryOperatorBng.text;
    _apiSaveOfficePwdData.officeUser = pwdData.userName;

  }

  submitFormData(){

    setBusy(true);

   /* developer.log(
        'log me',
        name: 'my.app.category',
        error: _apiSaveOfficePwdData.toJsonForDoctorApprove().toString()
    );*/

    _saveDoctorVerifyPWDDataUseCase.execute(params: DoctorApprovalRequest(_pwdData.formId??'',_apiSaveOfficePwdData.toJsonForDoctorApprove())).then((event) {

      if(event.data != null){

        uploadPhoto();

      }else{
        setBusy(false);
        _section5DataState.add(DoctorVerifyPWDDataState(
            isSuccess: false,
            message: 'দুঃখিত, আপনার আবেদনটি গ্রহন করা যাছেনা, আবার চেষ্টা করুন',
            data:null));
      }

    }).catchError((e) {
      _section5DataState.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: e.toString(),
          data: null));
      print('Section 3 savePWDData $e');
      setBusy(false);
    });

  }

  Future uploadPhoto() async {

    File imageFile = File(imagePath);
    var stream =
    new http.ByteStream(DelegatingStream.typed(imageFile.openRead()));

    var length = await imageFile.length();
    Map<String, String> headers = {
    "X-ApiKey": "ZGlzIzEyMw==",
    "Authorization": "Basic ZGlzYXBpdXNlcjpkaXMjMTIz"
    };

    print('form id ${pwdData.formId}');

    var uri = Uri.parse('${Constants.BASE_URL}/ApiSavePwdPhotoData?FormId=${pwdData.formId}');

    var request = new http.MultipartRequest("PUT", uri);

    var multipartFileSign = new http.MultipartFile('PhotoFile', stream, length,
    filename: basename(imageFile.path));

    request.files.add(multipartFileSign);

    request.headers.addAll(headers);

    var response = await request.send();

  /*  print(response.statusCode);
    response.stream.transform(utf8.decoder).listen((value) {
       print(value);
    });*/

    setBusy(false);

    if(response.statusCode == 200){

      isSentPhoto = true;

      _preferences.decreaseWaitingForDoctorVerification();

      _section5DataState.add(DoctorVerifyPWDDataState(
          isSuccess: true,
          message: 'ধন্যবাদ, আপনার আবেদনটি সফলভাবে অনুমোদন করা হলো',
          data: null));

    }else{

      _section5DataState.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: 'দুঃখিত, আপনার আবেদনটি গ্রহন করা যাছেনা, আবার চেষ্টা করুন',
          data: null));
    }
  }

}
