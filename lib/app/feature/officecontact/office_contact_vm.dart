import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/model/office_user_info.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/office_contact_data.dart';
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

import '../../../domain/usecase/office_contact_data.dart';

class OfficeContactVM extends BaseVM {

  final User _user;
  final OfficeUserListUseCase _officeUserListUseCase;
  final FetchAreaDataUseCase _fetchAreaDataUseCase;
  final OfficeContactDataUseCase _officeContactDataUseCase;

  int _startDisplayCount = 1;
  int _endDisplayCount  = 5;
  int _totalRecords = 0;

  bool isClickOnSearchButton = false;

  String initRoleId = 'ডাটা এন্ট্রি অপারেটর';

  final  userNameTextController = TextEditingController();

  List<OfficeUserInfo> _userList = [];

  final ExpandableController expandableController = ExpandableController(initialExpanded: true);


  OfficeContactVM(this._user,this._officeUserListUseCase,this._fetchAreaDataUseCase,this._officeContactDataUseCase,{busy = false}) : super(busy: busy);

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
  OfficeContactData? officeContactData;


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

  ItemData? _selectedMCUDataTypePerAd;
  ItemData? get selectedMCUDataTypePerAd => _selectedMCUDataTypePerAd ;
  set selectedMCUDataTypePerAd(ItemData? value) {
    _selectedMCUDataTypePerAd = value;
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

  ItemData? _selectedUMDataPerAd;
  ItemData? get selectedUMDataPerAd => _selectedUMDataPerAd ;
  set selectedUMDataPerAd(ItemData? value) {
    _selectedUMDataPerAd = value;
    notifyListeners();
  }

  List<ItemData> _umData = [];
  List<ItemData> get umData => _umData;
  set umData(List<ItemData> value) {
    _umData = value;
    notifyListeners();
  }

  bool search() {

    isClickOnSearchButton = true;

    getOfficeContactData();

    return true;
  }


  bool isVisible = false;
  void getOfficeContactData() {

    if(selectedDivisionDataPerAd == null || selectedDivisionDataPerAd?.itemCode ==''){
      showMessage("বিভাগ সিলেক্ট করুন");
    }else if(selectedDistrictDataPerAd == null || selectedDistrictDataPerAd?.itemCode ==''){
      showMessage("জেলা সিলেক্ট করুন");
    }else if(selectedMCUDataPerAd == null || selectedMCUDataPerAd?.itemCode ==''){
      showMessage("ধরন ও সিটি কর্পোরেশন/উপজেলা/পৌরসভা সিলেক্ট করুন");
    }else {

      final Map<String, dynamic> data = new Map<String, dynamic>();
      data['DivisionCode'] = selectedDivisionDataPerAd?.itemCode;
      data['DistrictCode'] = selectedDistrictDataPerAd?.itemCode;
      data['McuCode'] = selectedMCUDataPerAd?.itemCode;

      _officeContactDataUseCase.execute(params: data).then((event) {
        if (event != null && event.data != null) {
          officeContactData = event.data;
          isVisible = true;
          notifyListeners();
        } else {
          notifyListeners();
        }
      });
    }
  }

  void getDivisionData() {
    AreaRequestData requestData = AreaRequestData(requestDataType: 'Division',hasParentCode: false);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      print('getDivisionData ${event.data}');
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

  getUMData(String districtCode, String mcuCode) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'UM',hasParentCode: true,districtCode:districtCode,mCUCode: mcuCode);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? umData = event.data!  : [];
      selectedUMDataPerAd = null;
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  getWardData(String districtCode, String mcuCode, String umCode) {
    print('${districtCode} ${mcuCode} ${umCode}');
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'Ward',hasParentCode: true,districtCode:districtCode,mCUCode: mcuCode, uMCode: umCode);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? wardData = event.data!  : [];
      selectedWardDataPerAd = null;
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

}
