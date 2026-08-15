import 'dart:convert';

import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:dis_mobile/data/network/request/edit_record_request.dart';
import 'package:dis_mobile/data/state/doctor_verify_pwd_data_state.dart';
import 'package:dis_mobile/domain/usecase/edit_pwd_form.dart';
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

import '../../../constants/app_theme.dart';
import '../../../helpers/network_service.dart';

class EditFormSection5VM extends BaseVM {

  final ApiSaveOfficePwdData _apiSaveOfficePwdData;

  final EditPwdFormUseCase _editPwdFormUseCase;

  final TextEditingController _nameOfDataEntryOperatorEng = TextEditingController();
  final TextEditingController _nameOfDataEntryOperatorBng = TextEditingController();
  //final TextEditingController _dateOfDeathOFDisPerson = TextEditingController();

  final  UserPreferences _preferences;

  bool isSentPhoto = false;

  String? _imagePath;

  EditFormSection5VM(this._apiSaveOfficePwdData, this._editPwdFormUseCase, this._preferences, {busy = false}) : super(busy: busy){
    setFormDataFromApiSaveOfficePwdData();
  }

  ApiSaveOfficePwdData get apiSaveOfficePwdData => _apiSaveOfficePwdData;

  String get imagePath => _imagePath??"";

  set imagePath(String value) {
    _imagePath = value;
    if(value!=null) {
      _apiSaveOfficePwdData.photoUrl = value;
      _apiSaveOfficePwdData.isReUploadedPhoto = true;
    }
    notifyListeners();
  }

  final PublishSubject<DoctorVerifyPWDDataState> _ktpAddressState =
      PublishSubject<DoctorVerifyPWDDataState>();

  Stream<DoctorVerifyPWDDataState> get ktpAddressState =>
      _ktpAddressState.stream;


  TextEditingController get nameOfDataEntryOperatorEng =>
      _nameOfDataEntryOperatorEng;

  TextEditingController get nameOfDataEntryOperatorBng =>
      _nameOfDataEntryOperatorBng;

 // TextEditingController get dateOfDeathOFDisPerson => _dateOfDeathOFDisPerson;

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
      //dateOfDeathOFDisPerson.text =  f.format(picked);
    }
  }


  showCameraOptions(){
    _ktpAddressState.add(DoctorVerifyPWDDataState(
        isSuccess: true,
        message: '',
        data: null,
        actionType: ActionType.ShowCameraOption
    ));
  }

  close(){
    _ktpAddressState.add(DoctorVerifyPWDDataState(
        isSuccess: true,
        message: '',
        data:null,
        actionType:ActionType.Close ));
  }

  Future<bool> submit( S localisation ) async {

    //bool value = await Connectivity.internetConnectivity();
    bool connectivity = await NetworkService.hasInternetConnection();
    if(!connectivity) {
      _ktpAddressState.sink.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: 'দুঃখিত, ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return false;
    }

    /*if (imagePath==null || imagePath.isEmpty) {
      _ktpAddressState.sink
          .add(DoctorVerifyPWDDataState(
          message: 'ছবি আপলোড করুন'));
      return false;
    }*/

    saveFormDataToApiSaveOfficePwdData();

    /*developer.log(
        'log me',
        name: 'my.app.category',
        error: _apiSaveOfficePwdData.toJsonForEditForm().toString()
    );
   */
    submitFormData();

    return false;
  }

  void setFormDataFromApiSaveOfficePwdData(){
   // print(_apiSaveOfficePwdData.dataEntryNameEnglish);
    _nameOfDataEntryOperatorEng.text = _apiSaveOfficePwdData.dataEntryNameEnglish??"";
    _nameOfDataEntryOperatorBng.text = _apiSaveOfficePwdData.dataEntryNameBangla??"";
    if(_apiSaveOfficePwdData.photoUrl!.contains('https') || _apiSaveOfficePwdData.photoUrl!.contains('http')){
      _imagePath = null;
    }else{
      _imagePath = _apiSaveOfficePwdData.photoUrl;
    }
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
    _apiSaveOfficePwdData.dateOfBirth = '';
    //_apiSaveOfficePwdData.dateOfBirth = DateTimeHelper.convertDate(_apiSaveOfficePwdData.dateOfBirth, "dd-MM-yyyy", "yyyy-MM-dd");
  }

  submitFormData(){

    setBusy(true);

    developer.log(
        'log me',
        name: 'my.app.category',
        error: _apiSaveOfficePwdData.toJsonForEditForm().toString()
    );

    //print('sec-5 ${_apiSaveOfficePwdData.formId}');

    _editPwdFormUseCase.execute(params: EditRecordRequest(formId:_apiSaveOfficePwdData.formId, reqBody:_apiSaveOfficePwdData.toJsonForEditForm())).then((event) {

      print('response ${event.data}');

      if(event.data != null){

        if(_apiSaveOfficePwdData.isReUploadedPhoto!) {
          print('response uploadPhoto');
          uploadPhoto();

        }else if(_apiSaveOfficePwdData.isReUploadedSignature!) {
          print('response uploadSignature');
          uploadSignature(_apiSaveOfficePwdData.formId!);

        }else{
          setBusy(false);
          _ktpAddressState.add(DoctorVerifyPWDDataState(
              isSuccess: true,
              message: 'ধন্যবাদ, আপনার আবেদনটি সফলভাবে অনুমোদন করা হলো',
              data: null));
        }

      }else{
        print('response  null ');
        setBusy(false);
        _ktpAddressState.add(DoctorVerifyPWDDataState(
            isSuccess: false,
            message: 'দুঃখিত, আপনার আবেদনটি গ্রহন করা যাছেনা, আবার চেষ্টা করুন',
            data:null));
      }

    }).catchError((e) {
      setBusy(false);
      _ktpAddressState.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: e.toString(),
          data: null));
      print('Section 3 savePWDData $e');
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

    print('form id for upload photo ${_apiSaveOfficePwdData.formId}');

    var uri = Uri.parse('${Constants.BASE_URL}/ApiSavePwdPhotoData?FormId=${_apiSaveOfficePwdData.formId}');

    var request = new http.MultipartRequest("PUT", uri);

    var multipartFileSign = new http.MultipartFile('PhotoFile', stream, length,
    filename: basename(imageFile.path));

    request.files.add(multipartFileSign);

    request.headers.addAll(headers);

    var response = await request.send();

    print(response.statusCode);
    response.stream.transform(utf8.decoder).listen((value) {
       print(value);
    });

    if(response.statusCode == 200){

      isSentPhoto = true;

      if(_apiSaveOfficePwdData.isReUploadedSignature!) {

        uploadSignature(_apiSaveOfficePwdData.formId!);

      }else{
        setBusy(false);
        _ktpAddressState.add(DoctorVerifyPWDDataState(
            isSuccess: true,
            message: 'ধন্যবাদ, আপনার আবেদনটি সফলভাবে অনুমোদন করা হলো',
            data: null));
      }

    }else{
      setBusy(false);
      _ktpAddressState.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: 'দুঃখিত, আপনার আবেদনটি গ্রহন করা যাছেনা, আবার চেষ্টা করুন',
          data: null));
    }
  }

  Future uploadSignature(String formId) async {

    File imageFile = File(_apiSaveOfficePwdData.signatureFilePath!);
    var stream =
    new http.ByteStream(DelegatingStream.typed(imageFile.openRead()));
    var length = await imageFile.length(); //imageFile is your image file
    Map<String, String> headers = {
      "X-ApiKey": "ZGlzIzEyMw==",
      "Authorization": "Basic ZGlzYXBpdXNlcjpkaXMjMTIz"
    };

    print('form id upload photo $formId');

    var uri = Uri.parse('${Constants.BASE_URL}/ApiSavePwdSignatureData?FormId=$formId');
    var request = new http.MultipartRequest("PUT", uri);
    var multipartFileSign = new http.MultipartFile('SignatureFile', stream, length,
        filename: basename(imageFile.path));

    request.files.add(multipartFileSign);

    request.headers.addAll(headers);

    var response = await request.send();

    print(response.statusCode);
    response.stream.transform(utf8.decoder).listen((value) {
      print(value);
    });

    setBusy(false);

    if(response.statusCode == 200){

      _ktpAddressState.add(DoctorVerifyPWDDataState(
          isSuccess: true,
          message: 'ধন্যবাদ, আপনার আবেদনটি সফলভাবে অনুমোদন করা হলো',
          data: null));

    }else{

      _ktpAddressState.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: 'দুঃখিত, আপনার আবেদনটি গ্রহন করা যাছেনা, আবার চেষ্টা করুন',
          data: null));
    }

  }

}
