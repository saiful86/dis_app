import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/model/office_user_info.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/data/state/office_user_data_state.dart';
import 'package:dis_mobile/domain/usecase/area_data.dart';
import 'package:dis_mobile/domain/usecase/office_user_usecase.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'dart:developer' as developer;

import 'package:url_launcher/url_launcher.dart';

import '../../helpers/network_service.dart';

class OfficeUserVM extends BaseVM {

  final User _user;
  final OfficeUserListUseCase _officeUserListUseCase;
  final FetchAreaDataUseCase _fetchAreaDataUseCase;

  int _startDisplayCount = 1;
  int _endDisplayCount  = 5;
  int _totalRecords = 0;

  bool isClickOnSearchButton = false;

  String initRoleId = 'ডাটা এন্ট্রি অপারেটর';

  final  userNameTextController = TextEditingController();

  List<OfficeUserInfo> _userList = [];

  final ExpandableController expandableController = ExpandableController(initialExpanded: true);


  OfficeUserVM(this._user,this._officeUserListUseCase,this._fetchAreaDataUseCase,{busy = false}) : super(busy: busy);

  final PublishSubject<OfficeUserDataState> _officeUserDataState =
  PublishSubject<OfficeUserDataState>();

  Stream<OfficeUserDataState> get officeUserDataState => _officeUserDataState.stream;


  @override
  void initState() {
    super.initState();
    print('initState');
  }

  @override
  void dispose() {
    print(' Records vm dispose');
    super.dispose();
    _officeUserDataState.close();
  }

  void showMessage(String message){
    _officeUserDataState.sink.add(OfficeUserDataState(
        isSuccess: false,
        message: message,
        data:null
    ));
  }

  void onClickCallButton(String mobileNumber){
    print(mobileNumber);
    launch("tel://$mobileNumber");
  }

  User get user => _user;

  int get startDisplayCount => _startDisplayCount;
  set startDisplayCount(int value) {
    _startDisplayCount = value;
    notifyListeners();
  }

  int get endDisplayCount => _endDisplayCount;
  set endDisplayCount(int value) {
    _endDisplayCount = value;
    notifyListeners();
  }

  int get totalRecords => _totalRecords;
  set totalRecords(int value) {
    _totalRecords = value;
    notifyListeners();
  }

  List<OfficeUserInfo> get userList => _userList;
  set userList(List<OfficeUserInfo> value) {
    _userList = value;
    notifyListeners();
  }

  ItemData? _selectedDivisionDataPerAd ;
  ItemData? get selectedDivisionDataPerAd => _selectedDivisionDataPerAd ;
  set selectedDivisionDataPerAd(ItemData? value) {
    _selectedDivisionDataPerAd = value;
    notifyListeners();
  }

  List<ItemData> _divisionData = [];
  List<ItemData> get divisionData => _divisionData;
  set divisionData(List<ItemData> value) {
    _divisionData = value;
    notifyListeners();
  }

  ItemData? _selectedDistrictDataPerAd;
  ItemData? get selectedDistrictDataPerAd => _selectedDistrictDataPerAd;
  set selectedDistrictDataPerAd(ItemData? value) {
    _selectedDistrictDataPerAd = value;
    notifyListeners();
  }

  List<ItemData> _districtData = [];
  List<ItemData> get districtData => _districtData;
  set districtData(List<ItemData> value) {
    _districtData = value;
    notifyListeners();
  }

  List<ItemData> _roleId = [
    ItemData(itemCode: '5',itemNameEng: 'Role Id - 5',itemNameBng: 'ডাটা এন্ট্রি অপারেটর'),
    ItemData(itemCode: '1',itemNameEng: 'Role Id - 1',itemNameBng: 'সমাজসেবা অফিসার'),
   ];
  List<ItemData> get roleId => _roleId;
  set roleId(List<ItemData> value) {
    _roleId = value;
    notifyListeners();
  }
  ItemData? _selectedRoleId;
  ItemData? get selectedRoleId => _selectedRoleId;
  set selectedRoleId(ItemData? value) {
    _selectedRoleId = value;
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

  ItemData? _selectedMcuDataType;
  ItemData? get selectedMcuDataType => _selectedMcuDataType;
  set selectedMcuDataType(ItemData? value) {
    _selectedMcuDataType = value;
    notifyListeners();
  }

  List<ItemData> _mcuData = [];
  List<ItemData> get mcuData => _mcuData;
  set mcuData(List<ItemData> value) {
    _mcuData = value;
    notifyListeners();
  }

  ItemData? _selectedMCUDataPerAd;
  ItemData? get selectedMCUDataPerAd => _selectedMCUDataPerAd;
  set selectedMCUDataPerAd(ItemData? value) {
    _selectedMCUDataPerAd = value;
    notifyListeners();
  }

  bool nextRecord(){
    startDisplayCount = endDisplayCount;
    endDisplayCount = endDisplayCount + 5;
    getOfficeUserData();
    return true;
  }

  bool previousRecord(){
    startDisplayCount = startDisplayCount - 5;
    endDisplayCount = endDisplayCount - 5;
    if(startDisplayCount < 1){
      startDisplayCount = 1;
    }

    getOfficeUserData();

    return true;
  }

  bool search() {

    isClickOnSearchButton = true;

    getOfficeUserData();

    return true;
  }

  getOfficeUserData() async {

    //bool value = await Connectivity.internetConnectivity();
    bool connectivity = await NetworkService.hasInternetConnection();

    if(!connectivity) {
      showMessage('দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই');
      return true;
    }

    Map<String, dynamic> requestBody = getRequestDataToJson(startDisplayCount);

    setBusy(true);

    _officeUserListUseCase.execute(params: requestBody).then((event) {

      setBusy(false);

      if(_userList.isEmpty || isClickOnSearchButton) {
        if(event.data!=null && event.data!.item!=null && event.data!.item!.isNotEmpty) {
          expandableController.toggle();
        }else{
          showMessage('দুঃখিত, কোন রেকর্ড পাওয়া যায় নি');
        }
      }


      if(event.data != null){
        userList = event.data!.item!;
        totalRecords = event.data?.recordsTotal??0;
      }

      isClickOnSearchButton = false;

    }).catchError((e) {
      print("Office User error $e");
      setBusy(false);
    });

  }

  Map<String, dynamic> getRequestDataToJson(int start) {

    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['Start'] = '${start-1}';
    data['Length'] = '5';
    data['Language'] = 'bn';

    void writeNotNull(String key, dynamic value) {
      if (value != null) {
        data[key] = value;
      }else{
        data[key] = '';
      }
    }

    writeNotNull('DivisionCode', selectedDivisionDataPerAd!=null?selectedDivisionDataPerAd?.itemCode:'');
    writeNotNull('DistrictCode',selectedDistrictDataPerAd!=null?selectedDistrictDataPerAd?.itemCode:'');
    writeNotNull('McuType', selectedMcuDataType!=null?selectedMcuDataType?.itemCode:'');
    writeNotNull('McuCode', selectedMCUDataPerAd!=null?selectedMCUDataPerAd?.itemCode:'');
    writeNotNull('UserName', userNameTextController.text);
    writeNotNull('RoleId', selectedRoleId!=null?selectedRoleId?.itemCode:'5');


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
      //print('getDivisionData ${event.data.length}');
      event.data != null ? divisionData = event.data! : [];
      selectedDivisionDataPerAd = null;
    }).catchError((e) {
    });
  }

  void getDistrictData(String divisionCode) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'District',hasParentCode: true,divisionCode: divisionCode);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? districtData = event.data! : [];
      selectedDistrictDataPerAd = null;
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  void getMCUData(String districtCode, String mcuType) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'MCU',hasParentCode: true,districtCode:districtCode,mCUType: mcuType);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? mcuData = event.data! : [];
      selectedMCUDataPerAd = null;
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }


}
