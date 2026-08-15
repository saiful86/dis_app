import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/helpers/format_data.dart';
import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/disability_data.dart';
import 'package:dis_mobile/data/state/doctor_verify_pwd_data_state.dart';
import 'package:dis_mobile/domain/usecase/disibility_data_usecase.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/domain/usecase/get_doctor_info.dart';
import 'dart:developer' as developer;

import '../../../../../data/model/user.dart';
import '../../../../../data/network/request/doctor_approval_request.dart';
import '../../../../../domain/usecase/save_doctor_verify_pwd_data.dart';
import '../../../../helpers/network_service.dart';

class DoctorVerifyFormSection4VM extends BaseVM {

  final PwdData _pwdData;
  final ApiSaveOfficePwdData _apiSaveOfficePwdData;
  final GetDoctorInfoUseCase _getDoctorInfoUseCase;
  final DisabilityDataUseCase _disabilityDataUseCase;

  final SaveDoctorVerifyPWDDataUseCase _saveDoctorVerifyPWDDataUseCase;

  User? _user;
  List<ItemData>? _disabilityTypes;
  List<ItemData>? _disabilityDegrees;

  String intBloodGroup = '';

  DoctorVerifyFormSection4VM(this._user,this._pwdData,this._apiSaveOfficePwdData,this._saveDoctorVerifyPWDDataUseCase,this._getDoctorInfoUseCase,
      this._disabilityDataUseCase, {busy= false}) : super(busy: busy){

    _selectedNoNeed = _pwdData.viewOnly??true;

    /*developer.log(
        'log me',
        name: 'my.app.category',
        error: _pwdData.toString()
    );*/

    setFormDataFromApiSaveOfficePwdData();

    if(!_pwdData.viewOnly!){
      _disabilityTypes = [];
      getDisabilityTypeData();
      _disabilityDegrees = [];
      getDisabilityDegreeData();
    }
  }

  @override
  void initState() {
    super.initState();
  }

/*
  String get intBloodGroup => _intBloodGroup;
  set intBloodGroup(String value) {
    _intBloodGroup = value;
    notifyListeners();
  }*/

  int _selectedDisabilityTypeId = 0;
  String _selectedDisabilityTypeName = "";
  int _selectedDegreeofDisabilityId = 0;
  String _selectedDegreeofDisabilityName = "";

  bool _selectedNoNeed = false; //109
  bool _selectedHelp2 = false; //110
  bool _selectedHelp3 = false; //111
  bool _selectedHelp4 = false; //112
  bool _selectedHelp5 = false; //113
  bool _selectedHelp6 = false; //114
  bool _selectedHelp7 = false; //115
  bool _selectedHelp8 = false; //116
  bool _selectedHelp10 = false; //117
  bool _selectedHelp11 = false; //118
  bool _selectedHelp12 = false; //119
  bool _selectedHelp13 = false; //120
  bool _selectedHelp14 = false; //121
  bool _selectedHelp15 = false; //122
  bool _selectedHelp9 = false; //123

  final TextEditingController _txtDisabilityTypeEnglish = TextEditingController();
  final TextEditingController _txtDisabilityTypeBangla = TextEditingController();

  final TextEditingController _doctorRegiNoEng = TextEditingController();
  final TextEditingController _doctorRegiNoBng = TextEditingController();
  final TextEditingController _doctorNameEng = TextEditingController();
  final TextEditingController _doctorNameBng = TextEditingController();


  TextEditingController get txtDisabilityTypeEnglish => _txtDisabilityTypeEnglish;
  TextEditingController get txtDisabilityTypeBangla => _txtDisabilityTypeBangla;

  List<ItemData> get disabilityTypes => _disabilityTypes ??[];
  set disabilityTypes(List<ItemData> value) {
    _disabilityTypes = value;
    notifyListeners();
  }

  List<ItemData> get disabilityDegrees => _disabilityDegrees??[];
  set disabilityDegrees(List<ItemData> value) {
    _disabilityDegrees = value;
    notifyListeners();
  }

  ItemData? _disabilityType1;
  ItemData? get disabilityType1 => _disabilityType1;
  set disabilityType1(ItemData? value) {
    _disabilityType1 = value;
    notifyListeners();
  }
  ItemData? _disabilityType2;
  ItemData? get disabilityType2 => _disabilityType2;
  set disabilityType2(ItemData? value) {
    _disabilityType2 = value;
    notifyListeners();
  }
  ItemData? _disabilityType3;
  ItemData? get disabilityType3 => _disabilityType3;
  set disabilityType3(ItemData? value) {
    _disabilityType3 = value;
    notifyListeners();
  }

  ItemData? _disabilityDegree1;
  ItemData? get disabilityDegree1 => _disabilityDegree1;
  set disabilityDegree1(ItemData? value) {
    _disabilityDegree1 = value;
    notifyListeners();
  }
  ItemData? _disabilityDegree2;
  ItemData? get disabilityDegree2 => _disabilityDegree2;
  set disabilityDegree2(ItemData? value) {
    _disabilityDegree2 = value;
    notifyListeners();
  }
  ItemData? _disabilityDegree3;
  ItemData? get disabilityDegree3 => _disabilityDegree3;
  set disabilityDegree3(ItemData? value) {
    _disabilityDegree3 = value;
    notifyListeners();
  }

  List<ItemData> _bloodGroup = [
    ItemData(itemCode:'124', itemNameEng: 'A+' ),
    ItemData(itemCode:'125', itemNameEng: 'B+' ),
    ItemData(itemCode:'126', itemNameEng: 'A-' ),
    ItemData(itemCode:'127', itemNameEng: 'B-' ),
    ItemData(itemCode:'128', itemNameEng: 'O+' ),
    ItemData(itemCode:'129', itemNameEng: 'O-' ),
    ItemData(itemCode:'130', itemNameEng: 'AB+' ),
    ItemData(itemCode:'131', itemNameEng: 'AB-' ),
  ];

  List<ItemData> get bloodGroup => _bloodGroup;

  ItemData? _selectedBloodGroup;
  ItemData? get selectedBloodGroup => _selectedBloodGroup;
  set selectedBloodGroup(ItemData? value) {
    _selectedBloodGroup = value;
    notifyListeners();
  }

  PwdData get pwdData => _pwdData;

  final PublishSubject<DoctorVerifyPWDDataState> _section4DataState =
      PublishSubject<DoctorVerifyPWDDataState>();

  Stream<DoctorVerifyPWDDataState> get section4DataState =>
      _section4DataState.stream;

  TextEditingController get doctorRegiNoEng => _doctorRegiNoEng;

  TextEditingController get doctorRegiNoBng => _doctorRegiNoBng;

  TextEditingController get doctorNameEng => _doctorNameEng;

  TextEditingController get doctorNameBng => _doctorNameBng;

  bool get selectedNoNeed => _selectedNoNeed;

  set selectedNoNeed(bool value) {
    _selectedNoNeed = value;
    notifyListeners();
  }

  int get selectedDisabilityTypeId => _selectedDisabilityTypeId;
  set selectedDisabilityTypeId(int value) {
    _selectedDisabilityTypeId = value;
    notifyListeners();
  }

  String get selectedDisabilityTypeName => _selectedDisabilityTypeName;
  set selectedDisabilityTypeName(String value) {
    _selectedDisabilityTypeName = value;
    notifyListeners();
  }

  int get selectedDegreeofDisabilityId => _selectedDegreeofDisabilityId;

  set selectedDegreeofDisabilityId(int value) {
    _selectedDegreeofDisabilityId = value;
    notifyListeners();
  }
  String get selectedDegreeofDisabilityName => _selectedDegreeofDisabilityName;
  set selectedDegreeofDisabilityName(String value) {
    _selectedDegreeofDisabilityName = value;
    notifyListeners();
  }

  bool get selectedHelp2 => _selectedHelp2;

  set selectedHelp2(bool value) {
    _selectedHelp2 = value;
    notifyListeners();
  }

  bool get selectedHelp3 => _selectedHelp3;

  set selectedHelp3(bool value) {
    _selectedHelp3 = value;
    notifyListeners();
  }

  bool get selectedHelp4 => _selectedHelp4;

  set selectedHelp4(bool value) {
    _selectedHelp4 = value;
    notifyListeners();
  }

  bool get selectedHelp5 => _selectedHelp5;

  set selectedHelp5(bool value) {
    _selectedHelp5 = value;
    notifyListeners();
  }

  bool get selectedHelp6 => _selectedHelp6;

  set selectedHelp6(bool value) {
    _selectedHelp6 = value;
    notifyListeners();
  }

  bool get selectedHelp7 => _selectedHelp7;

  set selectedHelp7(bool value) {
    _selectedHelp7 = value;
    notifyListeners();
  }

  bool get selectedHelp8 => _selectedHelp8;

  set selectedHelp8(bool value) {
    _selectedHelp8 = value;
    notifyListeners();
  }

  bool get selectedHelp10 => _selectedHelp10;

  set selectedHelp10(bool value) {
    _selectedHelp10 = value;
    notifyListeners();
  }

  bool get selectedHelp11 => _selectedHelp11;

  set selectedHelp11(bool value) {
    _selectedHelp11 = value;
    notifyListeners();
  }

  bool get selectedHelp12 => _selectedHelp12;

  set selectedHelp12(bool value) {
    _selectedHelp12 = value;
    notifyListeners();
  }

  bool get selectedHelp13 => _selectedHelp13;

  set selectedHelp13(bool value) {
    _selectedHelp13 = value;
    notifyListeners();
  }

  bool get selectedHelp14 => _selectedHelp14;

  set selectedHelp14(bool value) {
    _selectedHelp14 = value;
    notifyListeners();
  }

  bool get selectedHelp15 => _selectedHelp15;

  set selectedHelp15(bool value) {
    _selectedHelp15 = value;
    notifyListeners();
  }

  bool get selectedHelp9 => _selectedHelp9;

  set selectedHelp9(bool value) {
    _selectedHelp9 = value;
    notifyListeners();
  }

  void setDoctorData(){
    _doctorRegiNoEng.text = _user?.registrationNumEn??'';
    _doctorRegiNoBng.text = _user?.registrationNumBn??'';
    _doctorNameEng.text = _user?.doctorNameEn??'';
    _doctorNameBng.text = _user?.doctorNameBn??'';
  }

  void getDisabilityTypeData(){

    _disabilityDataUseCase.execute(params:DisabilityDataRequest(requestDataType: 'DisabilityType')).then((event){
      if(event.data!=null){
        disabilityTypes = event.data!;
      }
    }).catchError((e) {});

  }

  void getDisabilityDegreeData(){

    _disabilityDataUseCase.execute(params:DisabilityDataRequest(requestDataType: 'DisabilityDegree')).then((event){
      if(event.data!=null){
        disabilityDegrees = event.data!;
      }
    }).catchError((e) {});

  }

  Future<bool> searchDoctor() async {

    //bool value = await Connectivity.internetConnectivity();
    bool connectivity = await NetworkService.hasInternetConnection();
    if(!connectivity) {
      _section4DataState.sink.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: 'দুঃখিত, ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return false;
    }

    if(doctorRegiNoEng.text.isEmpty) {
      _section4DataState.sink.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: 'Enter Doctor\'s Registration No',
          data:null
      ));
      return false;
    }

    var reqBody = {
      "RegistrationCodeEn": doctorRegiNoEng.text,
      "DivisionCode": "",
      "DistrictCode": "",
      "McuCode": "",
      "McuType": ""
    };

    await _getDoctorInfoUseCase.execute(params:reqBody).then((event){

     if(event.data!=null && event.data!.doctorNameEn!=null){
       _doctorRegiNoEng.text = '${event.data!.registrationCodeEn}';
       _doctorRegiNoBng.text = '${event.data!.registrationCodeBn}';
       _doctorNameEng.text = '${event.data!.doctorNameEn}';
       _doctorNameBng.text = '${event.data!.doctorNameBn}';
     }else{

       _doctorRegiNoBng.text = '';
       _doctorNameEng.text = '';
       _doctorNameBng.text = '';

       _section4DataState.sink.add(DoctorVerifyPWDDataState(
           isSuccess: false,
           message: 'No Records found!',
           data:null
       ));
     }

    }).catchError((e) {
      _section4DataState.sink.add(DoctorVerifyPWDDataState(message: e.toString()));
      //setBusy(false);
    });

    return false;

  }

  void unFocus(BuildContext context){
    FocusScope.of(context).unfocus();
    FocusScope.of(context).requestFocus(new FocusNode());
  }

  Future<bool> submit(BuildContext context, S localisation ) async {

    if(!_pwdData.viewOnly!) {

      if (selectedDisabilityTypeId==0) {
        _section4DataState.sink
            .add(DoctorVerifyPWDDataState(
            message: 'নির্বাচন করুন :  ৪৬. প্রতিবন্ধিতার ধরন'));
        return false;
      }

      if (selectedDegreeofDisabilityId==0) {
        _section4DataState.sink
            .add(DoctorVerifyPWDDataState(
            message: 'নির্বাচন করুন :  ৪৭. প্রতিবন্ধিতার মাত্রা'));
        return false;
      }

      if (getAssistanceforPWDIds().isEmpty) {
        _section4DataState.sink
            .add(DoctorVerifyPWDDataState(
            message: 'নির্বাচন করুন :  ৪৯. প্রতিবন্ধীব্যক্তির জন্য কোন ধরনের সহায়তা প্রয়োজন'));
        return false;
      }

      if (_selectedBloodGroup == null) {
        _section4DataState.sink
            .add(DoctorVerifyPWDDataState(
            message: 'নির্বাচন করুন :  রক্তের গ্রূপ'));
        return false;
      }

      if (doctorRegiNoEng.text.isEmpty) {
        _section4DataState.sink
            .add(DoctorVerifyPWDDataState(
            message: 'Empty Doctor\'s Registration No (English)'));
        return false;
      }

      if (doctorRegiNoBng.text.isEmpty) {
        _section4DataState.sink
            .add(DoctorVerifyPWDDataState(
            message: 'খালি ডাক্তারের রেজিস্ট্রেশন নম্বর (বাংলা)'));
        return false;
      }

      if (doctorNameEng.text.isEmpty) {
        _section4DataState.sink
            .add(DoctorVerifyPWDDataState(
            message: 'Empty Doctor\'s Name (English)'));
        return false;
      }

      if (doctorNameBng.text.isEmpty) {
        _section4DataState.sink
            .add(
            DoctorVerifyPWDDataState(message: 'খালি ডাক্তারের নাম (বাংলা)*'));
        return false;
      }

      bool status = await _showDialog(context);
      if (status) {
        saveFormDataToApiSaveOfficePwdData();
      }

    }

   /* _section4DataState.add(DoctorVerifyPWDDataState(
        isSuccess: true,
        message: '',
        data: _pwdData));*/

    return true;
  }

  setFormDataFromApiSaveOfficePwdData() {

    if(_pwdData.assistanceforPWDIds!=null) {

      var data = _pwdData.assistanceforPWDIds!.split(',');

      if(data.length > 1) {
        data.forEach((v) => setAssistanceForPwdIds(v));
      }else{
        setAssistanceForPwdIds(_pwdData.assistanceforPWDIds!);
      }

    }

    /*print('assistance ${_pwdData.assistanceforPWDIds}');
    print(_pwdData.disabilityTypeId);
    print(_pwdData.degreeofDisabilityId);
    print(_pwdData.disabilityTypeEng);
    print(_pwdData.bloodGroupID);
    print(_pwdData.bloodGroupID);*/

    //print(' Blood Group : ${_pwdData.bloodGroupID}');
    //print(getBloodGroup(_pwdData.bloodGroupID));

    intBloodGroup = getBloodGroup(_pwdData.bloodGroupID??'');

    _txtDisabilityTypeEnglish.text = _pwdData.disabilityTypeEng??"";
    _txtDisabilityTypeBangla.text = _pwdData.disabilityTypeBng??"";

    _doctorRegiNoEng.text = _pwdData.doctorRegistrationNoEnglish??"";
    _doctorRegiNoBng.text = _pwdData.doctorRegistrationNoBangla??'';
    _doctorNameEng.text = _pwdData.doctorNameBangla??"";
    _doctorNameBng.text = _pwdData.doctorNameBangla??"";

    _selectedDisabilityTypeId = int.parse(_pwdData.disabilityTypeId!.isNotEmpty?_pwdData.disabilityTypeId!:'0');
    _selectedDegreeofDisabilityId = int.parse(_pwdData.degreeofDisabilityId!.isNotEmpty!?_pwdData.degreeofDisabilityId!:'0');

  }

  String getBloodGroup(String bloodGroupId){

    if(bloodGroupId=='124'){
      return 'A+';
    }else if(bloodGroupId=='125'){
      return 'B+';
    }else if(bloodGroupId=='126'){
      return 'A-';
    }else if(bloodGroupId=='127'){
      return 'B-';
    }else if(bloodGroupId=='128'){
      return 'O+';
    }else if(bloodGroupId=='129'){
      return  'O-';
    }else if(bloodGroupId=='130'){
      return 'AB+';
    }else if(bloodGroupId=='131'){
      return 'AB-';
    }else{
      return '';
    }
  }

  List<String> getAssistanceforPWDIds() {

    List<String> assistanceforPWDIds = [];

    if(_selectedNoNeed){
      assistanceforPWDIds.add('109');
    }else{
      if(_selectedHelp2) {
        assistanceforPWDIds.add('110');
      }
      if(_selectedHelp3) {
        assistanceforPWDIds.add('111');
      }
      if(_selectedHelp4) {
        assistanceforPWDIds.add('112');
      }
      if(_selectedHelp5) {
        assistanceforPWDIds.add('113');
      }
      if(_selectedHelp6) {
        assistanceforPWDIds.add('114');
      }
      if(_selectedHelp7) {
        assistanceforPWDIds.add('115');
      }
      if(_selectedHelp8) {
        assistanceforPWDIds.add('116');
      }
      if(_selectedHelp10) {
        assistanceforPWDIds.add('117');
      }
      if(_selectedHelp11) {
        assistanceforPWDIds.add('118');
      }
      if(_selectedHelp12) {
        assistanceforPWDIds.add('119');
      }
      if(_selectedHelp13) {
        assistanceforPWDIds.add('120');
      }
      if(_selectedHelp14) {
        assistanceforPWDIds.add('121');
      }
      if(_selectedHelp15) {
        assistanceforPWDIds.add('122');
      }
      if(_selectedHelp9) {
        assistanceforPWDIds.add('123');
      }
    }

    return assistanceforPWDIds;
  }

  void saveFormDataToApiSaveOfficePwdData() {

    List<String> assistanceforPWDIds = getAssistanceforPWDIds();

    _apiSaveOfficePwdData.disabilityTypeId = '$selectedDisabilityTypeId';
    _apiSaveOfficePwdData.txtDisabilityTypeBangla = txtDisabilityTypeEnglish.text.toString();
    _apiSaveOfficePwdData.txtDisabilityTypeEnglish = txtDisabilityTypeBangla.text.toString();
    _apiSaveOfficePwdData.degreeofDisabilityId = '$selectedDegreeofDisabilityId';
    _apiSaveOfficePwdData.multipleDisabilityType_One_en = _disabilityType1==null?'':_disabilityType1!.itemCode;
    _apiSaveOfficePwdData.multipleDisabilityDegree_One_en = _disabilityDegree1==null?'':_disabilityDegree1!.itemCode;
    _apiSaveOfficePwdData.multipleDisabilityType_Two_en = _disabilityType2==null?'':_disabilityType2!.itemCode;
    _apiSaveOfficePwdData.multipleDisabilityDegree_Two_en = _disabilityDegree2==null?'':_disabilityDegree2!.itemCode;
    _apiSaveOfficePwdData.multipleDisabilityType_Three_en = _disabilityType3==null?'':_disabilityType3!.itemCode;
    _apiSaveOfficePwdData.multipleDisabilityDegree_Three_en = _disabilityDegree3==null?'':_disabilityDegree3!.itemCode;
    _apiSaveOfficePwdData.bloodGroupID = _selectedBloodGroup!=null && _selectedBloodGroup!.itemCode !=null ?_selectedBloodGroup!.itemCode:'';
    _apiSaveOfficePwdData.doctorRegistrationNoEnglish = doctorRegiNoEng.text;
    _apiSaveOfficePwdData.doctorRegistrationNoBangla = doctorRegiNoBng.text;
    _apiSaveOfficePwdData.doctorNameBangla = doctorNameEng.text;
    _apiSaveOfficePwdData.doctorNameBangla = doctorNameBng.text;
    _apiSaveOfficePwdData.assistanceforPWDIds = DataFormat.arrayToString(assistanceforPWDIds);

    submitFormData();
  }

  void submitFormData(){

    setBusy(true);

   /* developer.log(
        'log me',
        name: 'my.app.category',
        error: _apiSaveOfficePwdData.toJsonForDoctorApprove().toString()
    );*/

    _saveDoctorVerifyPWDDataUseCase.execute(params: DoctorApprovalRequest(_pwdData.formId??'',_apiSaveOfficePwdData.toJsonForDoctorApprove())).then((event) {

      if(event.data != null){
        setBusy(false);
        _section4DataState.add(DoctorVerifyPWDDataState(
            isSuccess: true,
            message: 'ধন্যবাদ, আপনার আবেদনটি সফলভাবে অনুমোদন করা হলো',
            data: null));

      }else{
        setBusy(false);
        _section4DataState.add(DoctorVerifyPWDDataState(
            isSuccess: false,
            message: 'দুঃখিত, আপনার আবেদনটি গ্রহন করা যাছেনা, আবার চেষ্টা করুন',
            data:null));
      }

    }).catchError((e) {
      setBusy(false);
      _section4DataState.add(DoctorVerifyPWDDataState(
          isSuccess: false,
          message: e.toString(),
          data: null));
      print('Section 4 savePWDData $e');

    });

  }


  void setAssistanceForPwdIds(String v) {

    if (v == '109') {
      _selectedNoNeed = true;
    }
    else if (v == '110') {
      _selectedHelp2 = true;
    }
    else if (v == '111') {
      _selectedHelp3 = true;
    }
    else if (v == '112') {
      _selectedHelp4 = true;
    }
    else if (v == '113') {
      _selectedHelp5 = true;
    }
    else if (v == '114') {
      _selectedHelp6 = true;
    }
    else if (v == '115') {
      _selectedHelp7 = true;
    }
    else if (v == '116') {
      _selectedHelp8 = true;
    }
    else if (v == '117') {
      _selectedHelp10 = true;
    }
    else if (v == '118') {
      _selectedHelp11 = true;
    }
    else if (v == '119') {
      _selectedHelp12 = true;
    }
    else if (v == '120') {
      _selectedHelp13 = true;
    }
    else if (v == '121') {
      _selectedHelp14 = true;
    }
    else if (v == '122') {
      _selectedHelp15 = true;
    }
    else if (v == '123') {
      _selectedHelp9 = true;
    }
  }

  _showDialog(context) async {
    return showDialog(
        context: context,
        builder: (context) =>
            AlertDialog(
              title: Text('আপনি কি নিশ্চিত?'),
              content: Text('ফরম কি দাখিল করতে চান?',style: TextStyle(fontSize: 16),),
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

}
