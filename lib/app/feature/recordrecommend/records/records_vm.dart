import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/app/helpers/static_fields.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/app/model/pwd_record_item.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/state/recommendation_record_state.dart';
import 'package:dis_mobile/domain/usecase/area_data.dart';
import 'package:dis_mobile/domain/usecase/area_data_transfer.dart';
import 'package:dis_mobile/domain/usecase/get_pwd_data_by_formid.dart';
import 'package:dis_mobile/domain/usecase/get_pwd_recommendation_record.dart';
import 'package:dis_mobile/domain/usecase/save_pwd_recommendation_record.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'dart:developer' as developer;

import '../../../helpers/network_service.dart';


class RRecordsVM extends BaseVM {

  final FetchAreaDataUseCase _fetchAreaDataUseCase;
  final GetPwdRecommendationRecordUseCase _getPwdRecordForRecommendationUseCase;
  final SavePwdRecommendationRecordUseCase _savePwdRecordForRecommendationUseCase;
  final GetPwdDataByFormIdUseCase _pwdDataByFormIdUseCase;
  final TransferAreaDataUseCase _transferAreaDataUseCase;
  final User _user;
  late UserPreferences _preferences;
  int? _startDisplayCount = 1;
  int? _endDisplayCount  = 5;
  int? _totalRecords = 0;

  RRecordsVM(this._fetchAreaDataUseCase,this._pwdDataByFormIdUseCase,this._getPwdRecordForRecommendationUseCase,
      this._savePwdRecordForRecommendationUseCase,
  this._transferAreaDataUseCase,this._user,{busy = false}) : super(busy : busy);

  @override
  void initState() {
    super.initState();
    print('initState');
    _preferences = new UserPreferences();
  }

  FetchAreaDataUseCase get fetchAreaDataUseCase => _fetchAreaDataUseCase;

  GetPwdRecommendationRecordUseCase get getPwdRecordForRecommendationUseCase => _getPwdRecordForRecommendationUseCase;

  UserPreferences get preferences => _preferences;

  //User get user => _user = User();
  User get user => _user;

  final ExpandableController expandableController = ExpandableController(initialExpanded: false);

  final TextEditingController _nameOfPWDEng = TextEditingController();
  final TextEditingController _formID = TextEditingController();
  final TextEditingController _pwdId = TextEditingController();

  TextEditingController get nameOfPWDEng => _nameOfPWDEng;
  TextEditingController get formID => _formID;
  TextEditingController get pwdId => _pwdId;

  int get startDisplayCount => _startDisplayCount??0;
  set startDisplayCount(int value) {
    _startDisplayCount = value;
    notifyListeners();
  }

  int get endDisplayCount => _endDisplayCount??0;
  set endDisplayCount(int value) {
    _endDisplayCount = value;
    notifyListeners();
  }

  int get totalRecords => _totalRecords??0;
  set totalRecords(int value) {
    _totalRecords = value;
    notifyListeners();
  }

  List<PwdRecordItem> _recommendationRecords = [];

  List<PwdRecordItem> get recommendationRecords => _recommendationRecords;
  set recommendationRecords(List<PwdRecordItem> value) {
    _recommendationRecords = value;
    notifyListeners();
  }

  List<ItemData> _pagination = [
    ItemData(itemCode: '10',itemNameBng: '১০',itemNameEng: '10'),
    ItemData(itemCode: '20',itemNameBng: '২০',itemNameEng: '20'),
    ItemData(itemCode: '100',itemNameBng: '১০০',itemNameEng: '100')
  ];

  List<ItemData> get pagination => _pagination;
  set pagination(List<ItemData> value) {
    _pagination = value;
    notifyListeners();
  }

  ItemData? _selectedPagination;  //=  ItemData(itemCode: '10',itemNameBng: '১০',itemNameEng: '10');
  ItemData? get selectedPagination => _selectedPagination ;
  set selectedPagination(ItemData? value) {
    _selectedPagination = value;
    notifyListeners();
  }

  List<ItemData> _divisionData = [];
  List<ItemData> get divisionData => _divisionData;
  set divisionData(List<ItemData> value) {
    _divisionData = value;
    notifyListeners();
  }

  ItemData? _selectedDivisionDataPerAd ;

  ItemData? get selectedDivisionDataPerAd => _selectedDivisionDataPerAd ;
  set selectedDivisionDataPerAd(ItemData? value) {
    _selectedDivisionDataPerAd = value;
    notifyListeners();
  }


  List<ItemData> _districtData = [];
  List<ItemData> get districtData => _districtData;
  set districtData(List<ItemData> value) {
    _districtData = value;
    notifyListeners();
  }

  ItemData? _selectedDistrictDataPerAd;
  ItemData? get selectedDistrictDataPerAd => _selectedDistrictDataPerAd;
  set selectedDistrictDataPerAd(ItemData? value) {
    _selectedDistrictDataPerAd = value;
    notifyListeners();
  }


  List<ItemData> _mcuDataType = [ItemData(itemCode: 'CityCorp',itemNameEng: 'CityCorp',itemNameBng: 'সিটি কর্পোরেশন'),
    ItemData(itemCode: 'Upazila',itemNameEng: 'Upazila',itemNameBng: 'উপজেলা'),
    ItemData(itemCode: 'Municipality',itemNameEng: 'Municipality',itemNameBng: 'পৌরসভা')];
  List<ItemData> get mcuDataType => _mcuDataType;
  set mcuDataType(List<ItemData> value) {
    _mcuDataType = value;
    notifyListeners();
  }

  ItemData? _selectedMCUDataTypePerAd;
  ItemData? get selectedMCUDataTypePerAd => _selectedMCUDataTypePerAd ;
  set selectedMCUDataTypePerAd(ItemData? value) {
    _selectedMCUDataTypePerAd = value;
    notifyListeners();
  }


  List<ItemData> _mcuData = [];
  List<ItemData> get mcuData => _mcuData;
  set mcuData(List<ItemData> value) {
    _mcuData = value;
    notifyListeners();
  }

  ItemData? _selectedMCUDataPerAd;
  ItemData? get selectedMCUDataPerAd => _selectedMCUDataPerAd ;
  set selectedMCUDataPerAd(ItemData? value) {
    _selectedMCUDataPerAd = value;
    notifyListeners();
  }


  List<ItemData> _umData = [];
  List<ItemData> get umData => _umData;
  set umData(List<ItemData> value) {
    _umData = value;
    notifyListeners();
  }

  ItemData? _selectedUMDataPerAd;
  ItemData? get selectedUMDataPerAd => _selectedUMDataPerAd ;
  set selectedUMDataPerAd(ItemData? value) {
    _selectedUMDataPerAd = value;
    notifyListeners();
  }


  List<ItemData> _wardData = [];
  List<ItemData> get wardData => _wardData;
  set wardData(List<ItemData> value) {
    _wardData = value;
    notifyListeners();
  }

  ItemData? _selectedWardDataPerAd;
  ItemData? get selectedWardDataPerAd => _selectedWardDataPerAd ;
  set selectedWardDataPerAd(ItemData? value) {
    _selectedWardDataPerAd = value;
    notifyListeners();
  }


  final PublishSubject<RecommendationRecordState> _recommendRecordDataState = PublishSubject<RecommendationRecordState>();

  Stream<RecommendationRecordState> get recommendRecordDataState => _recommendRecordDataState.stream;


  bool search() {

    onGetRecommendationRecordData();

    return true;
  }

  bool nextRecord(){

    startDisplayCount = endDisplayCount;
    endDisplayCount = endDisplayCount + 5;

    onGetRecommendationRecordData();

    return true;
  }

  bool previousRecord(){

    startDisplayCount = startDisplayCount - 5;
    endDisplayCount = endDisplayCount - 5;
    if(startDisplayCount < 1){
      startDisplayCount = 1;
    }

    onGetRecommendationRecordData();

    return true;
  }

  Future<bool> viewRecord(String formID) async {

    //bool value = await Connectivity.internetConnectivity();
    bool connectivity = await NetworkService.hasInternetConnection();

    if(!connectivity) {
      _recommendRecordDataState.sink.add(RecommendationRecordState(
          isSuccess: false,
          message: 'দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return true;
    }

    await getPWDDataByFormIdForView(formID);

    return true;
  }

  Future<bool> approveRecord(String formId) async {
    bool value = await Connectivity.internetConnectivity();

    if(!value) {
      _recommendRecordDataState.sink.add(RecommendationRecordState(
          isSuccess: false,
          message: 'দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return true;
    }

    final Map<String, dynamic> reqBody = new Map<String, dynamic>();
    reqBody['OfficeUser'] = user.userName;
    reqBody['RoleId'] = user.roleId;
    reqBody['UcdNo'] = user.ucdNo;
    reqBody['FormIds'] = '$formId';

    //setBusy(true);

    await _savePwdRecordForRecommendationUseCase.execute(params: reqBody).then((event) {

      //setBusy(false);

      if(event.data != null && event.data!.status){


        _preferences.decreasePendingRecommendRecords();

        onGetRecommendationRecordData();

        _recommendRecordDataState.sink.add(RecommendationRecordState(message: 'ধন্যবাদ, আপনার আবেদনটি সফলভাবে অনুমোদন করা হলো', isSuccess: true, actionType: ActionType.ShowSuccessMessage));

      }else{

        _recommendRecordDataState.sink.add(RecommendationRecordState(message: 'দুঃখিত,  আপনার আবেদনটি গ্রহন করা যাছেনা, আবার চেষ্টা করুন', isSuccess: false));

      }

    }).catchError((e) {
      //setBusy(false);
    });

    return true;
  }

  getPWDDataByFormIdForApprove(String formId){

    setBusy(true);

  /*  _pwdDataByFormIdUseCase.execute(params:{"FormId":formId}).then((event) {

      PwdData pwdData = event.data;
      pwdData.viewOnly = false;
      pwdData.formId = formId;
      pwdData.userName = user.userName;

      transferPwdData(pwdData);


    }).catchError((e) {
      _doctorVerifyDataState.sink.add(DoctorVerifyPWDDataState(message: e.toString()));
      setBusy(false);
    });*/

  }

  Future<bool> getPWDDataByFormIdForView(String formId) async {

    //setBusy(true);

    await _pwdDataByFormIdUseCase.execute(params:{"FormId":formId}).then((event) {

      PwdData? pwdData = event.data;
      pwdData?.viewOnly = true;
      pwdData?.userName = user.userName;
      pwdData?.routePath = RoutePaths.RecommendationRecords;

      transferPwdData(pwdData!);

    }).catchError((e) {
      _recommendRecordDataState.sink.add(RecommendationRecordState(message: e.toString()));
      //setBusy(false);
    });

    return true;

  }

  transferPwdData(PwdData pwdData){

    _transferAreaDataUseCase.execute(params:pwdData).then((event) {

      PwdData? pwdData = event.data;

      print(' Blood Group ${pwdData?.bloodGroupID}');

      _recommendRecordDataState.add(RecommendationRecordState(
          isSuccess: true,
          message: '',
          data:pwdData));

      //setBusy(false);

    }).catchError((e) {
      _recommendRecordDataState.sink.add(RecommendationRecordState(message: e.toString()));
      //setBusy(false);
    });

  }

  onGetRecommendationRecordData() async {

    bool value = await Connectivity.internetConnectivity();

    if(!value) {
      _recommendRecordDataState.sink.add(RecommendationRecordState(
          isSuccess: false,
          message: 'দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return true;
    }

    Map<String, dynamic> requestBody = getRequestDataToJson(startDisplayCount);

  /*  developer.log(
        'log me 384',
        name: 'my.app.category',
        error: requestBody.toString()
    );*/

    getRecommendationRecords(requestBody);

  }

  getRecommendationRecords(Map<String,dynamic> requestBody) async {

    setBusy(true);

    _getPwdRecordForRecommendationUseCase.execute(params: requestBody).then((event) {

     setBusy(false);

      if(event.data != null){
        recommendationRecords = event.data!.item!;
        totalRecords = event.data?.recordsTotal??0;
        preferences.setWaitingForApproval(event.data?.recordsTotal??0);
      }

     if(_recommendationRecords.isEmpty) {
       expandableController.expanded = true;
     }else{
       expandableController.expanded = false;
     }

    }).catchError((e) {
      setBusy(false);
    });
  }


  Map<String, dynamic> getRequestDataToJson(int start) {

    /*final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserName'] = user.userName;
    data['Id'] = user.id;
    data['RoleId'] = user.roleId;
    data['Start'] = '${start-1}';
    data['Length'] = '5';
    data['Language'] = 'bn';
    data['UcdNo'] = user.ucdNo;
    data['UmCode'] = '';
    data['WardCode'] = '';

    void writeNotNull(String key, dynamic value) {
      if (value != null) {
        data[key] = value;
      }else{
        data[key] = '';
      }
    }

    if(user.roleName==UserRole.SuperAdmin){

      if(_selectedDivisionDataPerAd!=null){

        writeNotNull('DivisionCode', (_selectedDivisionDataPerAd != null) ? _selectedDivisionDataPerAd?.itemCode : "");
        writeNotNull('DistrictCode', (_selectedDistrictDataPerAd != null) ? _selectedDistrictDataPerAd?.itemCode : "");
        writeNotNull('McuCode', (_selectedMCUDataPerAd != null) ? _selectedMCUDataPerAd?.itemCode : "");
        writeNotNull('McuType', (_selectedMCUDataTypePerAd != null) ? _selectedMCUDataTypePerAd?.itemCode : "");

      }else{
        writeNotNull('DivisionCode', user.divisionCode);
        writeNotNull('DistrictCode', user.districtCode);
        writeNotNull('McuCode', user.mcuCode);
        writeNotNull('McuType', user.mcuType);
      }

    }else {
      writeNotNull('DivisionCode', user.divisionCode);
      writeNotNull('DistrictCode', user.districtCode);
      writeNotNull('McuCode', user.mcuCode);
      writeNotNull('McuType', user.mcuType);
    }*/

   /* writeNotNull('UmCode', (selectedUMDataPerAd != null) ? selectedUMDataPerAd?.itemCode : "");
    writeNotNull('WardCode', (selectedWardDataPerAd != null) ? selectedWardDataPerAd?.itemCode : "");*/


    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserName'] = user.userName;
    data['Id'] = user.id;
    data['RoleId'] = user.roleId;
    data['Start'] = '${start-1}';
    data['Length'] = '5';
    data['Language'] = 'bn';
    data['UcdNo'] = user.ucdNo??''; // not clear, have to understand

    data['DivisionCode'] = user.divisionCode??'';
    data['DistrictCode'] = user.districtCode??'';
    data['McuCode'] = user.mcuCode??'';
    data['UmCode'] = "";
    data['WardCode'] = "";

    data['FormId'] = _formID.text??"";
    data['NIDBRIS'] = "";
    data['NameEnglish'] = _nameOfPWDEng.text??'';

    developer.log(
        'log me',
        name: 'my.app.category',
        error: data.toString()
    );

    return data;

  }

  void getDivisionData() {
    AreaRequestData requestData = AreaRequestData(requestDataType: 'Division',hasParentCode: false);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      print('getDivisionData ${event.data?.length}');
      event.data != null ? divisionData = event.data! : [];
      selectedDivisionDataPerAd = null;
    }).catchError((e) {
    });
  }

  void getDistrictData(String divisionCode) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'District',hasParentCode: true,divisionCode: divisionCode);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? districtData = event.data!  : [];
      selectedDistrictDataPerAd = null;
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  void getMCUData(String? districtCode, String? mcuType) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'MCU',hasParentCode: true,districtCode:districtCode??'',mCUType: mcuType??'');
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? mcuData = event.data!  : [];
      selectedMCUDataPerAd = null;
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  getUMData(String? districtCode, String? mcuCode) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'UM',hasParentCode: true,districtCode:districtCode??'',mCUCode: mcuCode??'');
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? umData = event.data!  : [];
      selectedUMDataPerAd = null;
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  getWardData(String? districtCode, String? mcuCode, String? umCode) {
    print('${districtCode} ${mcuCode} ${umCode}');
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'Ward',hasParentCode: true,districtCode:districtCode??'',mCUCode: mcuCode??'', uMCode: umCode??'');
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? wardData = event.data! : [];
      selectedWardDataPerAd = null;
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  @override
  void dispose() {
    print(' Records vm dispose');
    _recommendRecordDataState.close();
    super.dispose();
  }

}
