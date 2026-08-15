import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/app/model/pwd_record_item.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/state/forward_record_state.dart';
import 'package:dis_mobile/domain/usecase/area_data.dart';
import 'package:dis_mobile/domain/usecase/area_data_transfer.dart';
import 'package:dis_mobile/domain/usecase/get_printed_edit_pwd_record.dart';
import 'package:dis_mobile/domain/usecase/get_pwd_data_by_formid.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';

import '../../../helpers/network_service.dart';


class PrintedEditRecordsVM extends BaseVM {

  final FetchAreaDataUseCase _fetchAreaDataUseCase;
  final GetPrintedEditPwdRecordUseCase _getPwdEditRecordUseCase;
  final GetPwdDataByFormIdUseCase _pwdDataByFormIdUseCase;
  final TransferAreaDataUseCase _transferAreaDataUseCase;
  final User _user;
  final ApiSaveOfficePwdData _apiSaveOfficePwdData;

  late UserPreferences _preferences;

  int _startDisplayCount = 1;
  int _endDisplayCount  = 5;
  int _totalRecords = 0;

  PrintedEditRecordsVM(this._apiSaveOfficePwdData, this._fetchAreaDataUseCase,this._pwdDataByFormIdUseCase,this._getPwdEditRecordUseCase,
  this._transferAreaDataUseCase,this._user,{busy = false}) : super(busy: busy);

  @override
  void initState() {
    super.initState();
    print('initState');
    _preferences = new UserPreferences();
  }

  UserPreferences get preferences => _preferences;

  User get user => _user;

  final ExpandableController expandableController = ExpandableController(initialExpanded: false);

  final TextEditingController _nameOfPWDEng = TextEditingController();
  final TextEditingController _formID = TextEditingController();
  final TextEditingController _pwdId = TextEditingController();

  TextEditingController get nameOfPWDEng => _nameOfPWDEng;
  TextEditingController get formID => _formID;
  TextEditingController get pwdId => _pwdId;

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

  List<PwdRecordItem> _forwardedRecords = [];

  List<PwdRecordItem> get forwardedRecords => _forwardedRecords;
  set forwardedRecords(List<PwdRecordItem> value) {
    _forwardedRecords = value;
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
  ItemData get selectedPagination => _selectedPagination??ItemData();
  set selectedPagination(ItemData? value) {
    _selectedPagination = value;
    notifyListeners();
  }

  List<ItemData> _umData = [];
  List<ItemData> get umData => _umData;
  set umData(List<ItemData> value) {
    _umData = value;
    notifyListeners();
  }

  ItemData? _selectedUMDataPerAd;
  ItemData? get selectedUMDataPerAd => _selectedUMDataPerAd;
  set selectedUMDataPerAd(ItemData? value) {
    _selectedUMDataPerAd = value;
    notifyListeners();
  }

  ItemData? _selectedUMDataPreAd;
  ItemData? get selectedUMDataPreAd => _selectedUMDataPreAd;
  set selectedUMDataPreAd(ItemData? value) {
    _selectedUMDataPreAd = value;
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

  ItemData? _selectedWardDataPreAd;
  ItemData? get selectedWardDataPreAd => _selectedWardDataPreAd ;
  set selectedWardDataPreAd(ItemData? value) {
    _selectedWardDataPreAd = value;
    notifyListeners();
  }

  final PublishSubject<ForwardedRecordState> _forwardedRecordDataState = PublishSubject<ForwardedRecordState>();

  Stream<ForwardedRecordState> get forwardedRecordDataState => _forwardedRecordDataState.stream;


  bool search() {

    onGetForwardedRecordData();

    return true;
  }

  bool nextRecord(){

    startDisplayCount = endDisplayCount;
    endDisplayCount = endDisplayCount + 5;

    onGetForwardedRecordData();

    return true;
  }

  bool previousRecord(){

    startDisplayCount = startDisplayCount - 5;
    endDisplayCount = endDisplayCount - 5;
    if(startDisplayCount < 1){
      startDisplayCount = 1;
    }

    onGetForwardedRecordData();

    return true;
  }

  Future<bool> viewRecord(String formID) async {

    //bool value = await Connectivity.internetConnectivity();
    bool connectivity = await NetworkService.hasInternetConnection();
    if(!connectivity) {
      _forwardedRecordDataState.sink.add(ForwardedRecordState(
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

   // bool value = await Connectivity.internetConnectivity();
    bool connectivity = await NetworkService.hasInternetConnection();

    if(!connectivity) {
      _forwardedRecordDataState.sink.add(ForwardedRecordState(
          isSuccess: false,
          message: 'দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return true;
    }

    await getPWDDataByFormIdForEdit(formId);

    return true;
  }

  Future<bool> getPWDDataByFormIdForView(String formId) async {

    //setBusy(true);

    await _pwdDataByFormIdUseCase.execute(params:{"FormId":formId}).then((event) {

      PwdData pwdData = event.data!;
      pwdData.viewOnly = true;
      pwdData.userName = user.userName;
      pwdData.formId = formId;

      transferPwdData(pwdData);

    }).catchError((e) {
      _forwardedRecordDataState.sink.add(ForwardedRecordState(message: e.toString()));
      //setBusy(false);
    });

    return true;
  }

  Future<bool> getPWDDataByFormIdForEdit(String formId) async {

    //setBusy(true);

    await _pwdDataByFormIdUseCase.execute(params:{"FormId":formId}).then((event) {

      PwdData pwdData = event.data!;
      pwdData.viewOnly = false;
      pwdData.userName = user.userName;
      pwdData.formId = formId;

      transferPwdData(pwdData);

    }).catchError((e) {
      _forwardedRecordDataState.sink.add(ForwardedRecordState(message: e.toString()));
      //setBusy(false);
    });

    return true;
  }

  transferPwdData(PwdData pwdData) async {

    await _transferAreaDataUseCase.execute(params:pwdData).then((event) {

      PwdData pwdData = event.data!;

      transfer(pwdData);

      _forwardedRecordDataState.add(ForwardedRecordState(
          isSuccess: true,
          message: '',
          data:null));

      //setBusy(false);

    }).catchError((e) {
      _forwardedRecordDataState.sink.add(ForwardedRecordState(message: e.toString()));
      //setBusy(false);
    });
  }

  void transfer(PwdData pwdData){

    print(' records 290: ${pwdData.formId}');

    _apiSaveOfficePwdData.isPrintedEditRecord = true;
    _apiSaveOfficePwdData.formId = pwdData.formId;
    _apiSaveOfficePwdData.officeUser = user.userName;
    _apiSaveOfficePwdData.userUcdNo = user.ucdNo;
    _apiSaveOfficePwdData.userRoleId = user.roleId.toString();

    _apiSaveOfficePwdData.viewOnly = pwdData.viewOnly;

    _apiSaveOfficePwdData.nameBng = pwdData.nameBng;
    _apiSaveOfficePwdData.nameEng = pwdData.nameEng;
    _apiSaveOfficePwdData.nationalityBng = pwdData.nationalityBng ;
    _apiSaveOfficePwdData.nationalityEng = pwdData.nationalityEng ;
    _apiSaveOfficePwdData.ethnicityCode= pwdData. ethnicityCode;
    _apiSaveOfficePwdData.ethnicityBng= pwdData.ethnicityBng ;
    _apiSaveOfficePwdData.ethnicityEng= pwdData.ethnicityEng ;
    _apiSaveOfficePwdData.mothersNameBng= pwdData.mothersNameBng ;
    _apiSaveOfficePwdData.mothersNameEng= pwdData.mothersNameEng ;
    _apiSaveOfficePwdData.fathersNameBng= pwdData.fathersNameBng ;
    _apiSaveOfficePwdData.fathersNameEng= pwdData.fathersNameEng ;
    _apiSaveOfficePwdData.spouseNameBng= pwdData.spouseNameBng ;
    _apiSaveOfficePwdData.spouseNameEng= pwdData. spouseNameEng;
    _apiSaveOfficePwdData.guardianNameBng= pwdData.guardianNameBng ;
    _apiSaveOfficePwdData.guardianNameEng= pwdData.guardianNameEng ;
    _apiSaveOfficePwdData.providerNameBng= pwdData.providerNameBng ;
    _apiSaveOfficePwdData.providerNameEng= pwdData.providerNameEng ;
    _apiSaveOfficePwdData.providerRelationBng= pwdData.providerRelationBng ;
    _apiSaveOfficePwdData.providerRelationEng= pwdData.providerRelationEng ;
    _apiSaveOfficePwdData.guardianInfoMobile= pwdData.guardianInfoMobile ;
    _apiSaveOfficePwdData.guardianinfoemail= pwdData.guardianinfoemail ;
    _apiSaveOfficePwdData.dateOfBirth= pwdData.dateOfBirth ;
    _apiSaveOfficePwdData.ageBng= pwdData.ageBng ;
    _apiSaveOfficePwdData.ageEng= pwdData.ageEng ;
    _apiSaveOfficePwdData.birthplaceCode= pwdData.birthplaceCode;
    _apiSaveOfficePwdData.birthplaceBng= pwdData.birthplaceBng ;
    _apiSaveOfficePwdData.birthplaceEng= pwdData.birthplaceEng ;
    _apiSaveOfficePwdData.familyMemberMaleBng= pwdData.familyMemberMaleBng ;
    _apiSaveOfficePwdData.familyMemberMaleEng= pwdData.familyMemberMaleEng ;
    _apiSaveOfficePwdData.familyMemberFemaleBng= pwdData. familyMemberFemaleBng;
    _apiSaveOfficePwdData.familyMemberFemaleEng= pwdData.familyMemberFemaleEng ;
    _apiSaveOfficePwdData.familyMemberThirdGenderBng= pwdData. familyMemberThirdGenderBng;
    _apiSaveOfficePwdData.familyMemberThirdGenderEng= pwdData.familyMemberThirdGenderEng ;
    _apiSaveOfficePwdData.totalFamilyMemberBng= pwdData.totalFamilyMemberBng ;
    _apiSaveOfficePwdData.totalFamilyMemberEng= pwdData.totalFamilyMemberEng ;
    _apiSaveOfficePwdData.nID= pwdData.nID ;
    _apiSaveOfficePwdData.bRIS= pwdData.bRIS ;

    _apiSaveOfficePwdData.permAddrDivisionCode= pwdData.permAddrDivisionCode ;
    _apiSaveOfficePwdData.permAddrDivisionEng= pwdData.permAddrDivisionEng ;
    _apiSaveOfficePwdData.permAddrDivisionBng= pwdData.permAddrDivisionBng ;
    _apiSaveOfficePwdData.permAddrDistrictCode= pwdData.permAddrDistrictCode ;
    _apiSaveOfficePwdData.permAddrDistrictEng= pwdData.permAddrDistrictEng ;
    _apiSaveOfficePwdData.permAddrDistrictBng= pwdData.permAddrDistrictBng ;
    _apiSaveOfficePwdData.permAddrMCUTypeEng= pwdData.permAddrMCUTypeEng ;
    _apiSaveOfficePwdData.permAddrMCUTypeBng= pwdData.permAddrMCUTypeBng ;
    _apiSaveOfficePwdData.permAddrCityMCUCode= pwdData.permAddrCityMCUCode;
    _apiSaveOfficePwdData.permAddrCityMCUEng= pwdData.permAddrCityMCUEng ;
    _apiSaveOfficePwdData.permAddrCityMCUBng= pwdData.permAddrCityMCUBng ;
    _apiSaveOfficePwdData.permAddrUMCode= pwdData.permAddrUMCode ;
    _apiSaveOfficePwdData.permAddrUMEng= pwdData.permAddrUMEng ;
    _apiSaveOfficePwdData.permAddrUMBng= pwdData.permAddrUMBng ;
    _apiSaveOfficePwdData.permAddrCityWardCode= pwdData.permAddrCityWardCode ;
    _apiSaveOfficePwdData.permAddrCityWardEng= pwdData.permAddrCityWardEng ;
    _apiSaveOfficePwdData.permAddrCityWardBng= pwdData.permAddrCityWardBng;
    _apiSaveOfficePwdData.permAddrHouseBng= pwdData.permAddrHouseBng ;
    _apiSaveOfficePwdData.permAddrHouseEng= pwdData.permAddrHouseEng ;
    _apiSaveOfficePwdData.addressCheckBox= pwdData.addressCheckBox.toString();


    _apiSaveOfficePwdData.presAddrDivisionCode= pwdData.presAddrDivisionCode ;
    _apiSaveOfficePwdData.presAddrDivisionEng= pwdData.presAddrDivisionEng ;
    _apiSaveOfficePwdData.presAddrDivisionBng= pwdData.presAddrDivisionBng ;
    _apiSaveOfficePwdData.presAddrDistrictCode= pwdData.presAddrDistrictCode ;
    _apiSaveOfficePwdData.presAddrDistrictEng= pwdData.presAddrDistrictEng ;
    _apiSaveOfficePwdData.presAddrDistrictBng= pwdData.presAddrDistrictBng ;
    _apiSaveOfficePwdData.presAddrMCUTypeEng= pwdData.presAddrMCUTypeEng ;
    _apiSaveOfficePwdData.presAddrMCUTypeBng= pwdData.presAddrMCUTypeBng ;
    _apiSaveOfficePwdData.presAddrCityMCUCode= pwdData.presAddrCityMCUCode;
    _apiSaveOfficePwdData.presAddrCityMCUEng= pwdData.presAddrCityMCUEng ;
    _apiSaveOfficePwdData.presAddrCityMCUBng= pwdData.presAddrCityMCUBng ;
    _apiSaveOfficePwdData.presAddrUMCode= pwdData.presAddrUMCode ;
    _apiSaveOfficePwdData.presAddrUMEng= pwdData.presAddrUMEng ;
    _apiSaveOfficePwdData.presAddrUMBng= pwdData.presAddrUMBng ;
    _apiSaveOfficePwdData.presAddrCityWardCode= pwdData.presAddrCityWardCode ;
    _apiSaveOfficePwdData.presAddrCityWardEng= pwdData.presAddrCityWardEng ;
    _apiSaveOfficePwdData.presAddrCityWardBng= pwdData.presAddrCityWardBng ;

    _apiSaveOfficePwdData.presAddrHouseBng= pwdData.presAddrHouseBng ;
    _apiSaveOfficePwdData.presAddrHouseEng= pwdData.presAddrHouseEng ;
   // _apiSaveOfficePwdData.neIntro = false;
    //_apiSaveOfficePwdData.//section -1
    _apiSaveOfficePwdData.genderId= pwdData.genderId ;
    _apiSaveOfficePwdData.maritalId= pwdData.maritalId ;
    _apiSaveOfficePwdData.religionId= pwdData.religionId ;
    _apiSaveOfficePwdData.religionBng= pwdData.religionBng ;
    _apiSaveOfficePwdData.religionEng= pwdData.religionEng ;
    _apiSaveOfficePwdData.livingAreaId= pwdData.livingAreaId ;
    _apiSaveOfficePwdData.livingGeoId= pwdData.livingGeoId ;
    _apiSaveOfficePwdData.livingGeoBng= pwdData.livingGeoBng ;
    _apiSaveOfficePwdData.livingGeoEng= pwdData.livingGeoEng ;
    _apiSaveOfficePwdData.educationalStatusId= pwdData.educationalStatusId ;
    _apiSaveOfficePwdData.educationalStatusBng= pwdData. educationalStatusBng;
    _apiSaveOfficePwdData.educationalStatusEng= pwdData.educationalStatusEng ;
    _apiSaveOfficePwdData.disabilityCauseId= pwdData.disabilityCauseId ;
    _apiSaveOfficePwdData.disabilityCauseBng= pwdData.disabilityCauseBng ;
    _apiSaveOfficePwdData.disabilityCauseEng= pwdData.disabilityCauseEng ;
    _apiSaveOfficePwdData.violenceDescriptionIds= pwdData.violenceDescriptionIds ;
    _apiSaveOfficePwdData.violenceDescriptionEng= pwdData.violenceDescriptionEng ;
    _apiSaveOfficePwdData.violenceDescriptionBng= pwdData.violenceDescriptionBng ;
    _apiSaveOfficePwdData.serviceBenefitIds= pwdData.serviceBenefitIds ;
    _apiSaveOfficePwdData.serviceBenefitBng= pwdData.serviceBenefitBng ;
    _apiSaveOfficePwdData.serviceBenefitEng= pwdData.serviceBenefitEng ;
    _apiSaveOfficePwdData.isRootless= pwdData.isRootless ;
    _apiSaveOfficePwdData.isHouseOwner= pwdData.isHouseOwner ;
    _apiSaveOfficePwdData.isFamilyDisability= pwdData.isFamilyDisability ;
    _apiSaveOfficePwdData.isClubMemeber= pwdData.isClubMemeber ;
    _apiSaveOfficePwdData.isDependent= pwdData. isDependent;
    _apiSaveOfficePwdData.isObtainedCertificate= pwdData.isObtainedCertificate ;
    //_apiSaveOfficePwdData.neSection1 = false;
    //_apiSaveOfficePwdData.//section 2
    _apiSaveOfficePwdData.professionIds= pwdData.professionIds ;
    _apiSaveOfficePwdData.professionBng= pwdData.professionBng ;
    _apiSaveOfficePwdData.professionEng= pwdData.professionEng ;
    _apiSaveOfficePwdData.yearlyIncomeID= pwdData.yearlyIncomeID ;
    //_apiSaveOfficePwdData.neSection2 = false;
   // _apiSaveOfficePwdData.//section 3
    _apiSaveOfficePwdData.isdifficultToSee = pwdData.isdifficultToSee ;
    _apiSaveOfficePwdData.isWearingSpectacles= pwdData.isWearingSpectacles ;
    _apiSaveOfficePwdData.isdifficultToSeeDayorNight= pwdData.isdifficultToSeeDayorNight ;
    _apiSaveOfficePwdData.isdifficultToHear= pwdData.isdifficultToHear ;
    _apiSaveOfficePwdData.isHearingAid= pwdData.isHearingAid ;
    _apiSaveOfficePwdData.isdifficultToWalk= pwdData.isdifficultToWalk ;
    _apiSaveOfficePwdData.isdifficultTowearDress= pwdData.isdifficultTowearDress ;
    _apiSaveOfficePwdData.isdifficultToMovingHands= pwdData. isdifficultToMovingHands;
    _apiSaveOfficePwdData.isdifficultToUndersatnd= pwdData.isdifficultToUndersatnd ;
    _apiSaveOfficePwdData.isdifficultToSeatStnad= pwdData.isdifficultToSeatStnad ;
    _apiSaveOfficePwdData.isSeeHearAnyExistance= pwdData.isSeeHearAnyExistance ;
    _apiSaveOfficePwdData.isangryORbaseless= pwdData.isangryORbaseless ;
    _apiSaveOfficePwdData.isdelayToUnderstandSpeech= pwdData.isdelayToUnderstandSpeech ;
    _apiSaveOfficePwdData.isDifferentphysicalappearance= pwdData.isDifferentphysicalappearance ;
    _apiSaveOfficePwdData.isDifficultToExpressmindState= pwdData.isDifficultToExpressmindState ;
    _apiSaveOfficePwdData.isAnyEyecontact= pwdData.isAnyEyecontact ;
    _apiSaveOfficePwdData.isBeingAlone= pwdData.isBeingAlone ;
    _apiSaveOfficePwdData.isDifficultToPlayImaginaryGame= pwdData.isDifficultToPlayImaginaryGame ;
    _apiSaveOfficePwdData.isExpressAnger= pwdData.isExpressAnger ;
    _apiSaveOfficePwdData.urineorstool= pwdData.urineorstool ;
    _apiSaveOfficePwdData.isProblemSpeaking= pwdData. isProblemSpeaking;
    _apiSaveOfficePwdData.isSleepingProblem= pwdData.isSleepingProblem ;
    _apiSaveOfficePwdData.isProblemHitting= pwdData.isProblemHitting ;
    _apiSaveOfficePwdData.isCryAlone= pwdData.isCryAlone ;
    _apiSaveOfficePwdData.isRepeatedbehaviour= pwdData.isRepeatedbehaviour ;
    _apiSaveOfficePwdData.isEpilepsy= pwdData.isEpilepsy ;
    _apiSaveOfficePwdData.signatureFilePath= pwdData.signatureUrl ;
    //neSection3 = false;
    //officeUser;

  _apiSaveOfficePwdData.disabilityTypeId = pwdData.disabilityTypeId ;
  _apiSaveOfficePwdData.txtDisabilityTypeBangla= pwdData.disabilityTypeBng;
  _apiSaveOfficePwdData.txtDisabilityTypeEnglish= pwdData.disabilityTypeEng;
  _apiSaveOfficePwdData.degreeofDisabilityId= pwdData.degreeofDisabilityId ;
  _apiSaveOfficePwdData.assistanceforPWDIds= pwdData. assistanceforPWDIds;
  _apiSaveOfficePwdData.bloodGroupID= pwdData.bloodGroupID ;
  _apiSaveOfficePwdData.doctorRegistrationNoEnglish= pwdData.doctorRegistrationNoEnglish ;
  _apiSaveOfficePwdData.doctorRegistrationNoBangla= pwdData.doctorRegistrationNoBangla ;
  _apiSaveOfficePwdData.doctorNameBangla= pwdData. doctorNameBangla;
  _apiSaveOfficePwdData.doctorNameEnglish= pwdData.doctorNameEnglish ;
  _apiSaveOfficePwdData.multipleDisabilityType_One_en= pwdData.multipleDisabilityType_One_en ;
  _apiSaveOfficePwdData.multipleDisabilityDegree_One_en= pwdData.multipleDisabilityDegree_One_en ;
  _apiSaveOfficePwdData.multipleDisabilityType_Two_en= pwdData. multipleDisabilityType_Two_en;
  _apiSaveOfficePwdData.multipleDisabilityDegree_Two_en= pwdData.multipleDisabilityDegree_Two_en ;
  _apiSaveOfficePwdData.multipleDisabilityType_Three_en= pwdData.multipleDisabilityType_Three_en ;
  _apiSaveOfficePwdData.multipleDisabilityDegree_Three_en= pwdData. multipleDisabilityDegree_Three_en;
  _apiSaveOfficePwdData.photoUrl= pwdData. photoUrl;

  }

  void onGetForwardedRecordData() async {

    bool value = await Connectivity.internetConnectivity();

    if(!value) {
      _forwardedRecordDataState.sink.add(ForwardedRecordState(
          isSuccess: false,
          message: 'দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',
          data:null
      ));

      return;
    }

    Map<String, dynamic> requestBody = getRequestDataToJson(startDisplayCount);

    getForwardedRecords(requestBody);

  }

 void getForwardedRecords(Map<String,dynamic> requestBody) async {

    setBusy(true);

    _getPwdEditRecordUseCase.execute(params: requestBody).then((event) {

      setBusy(false);

      if(event.data != null){
        forwardedRecords = event.data!.items!;
        totalRecords = event.data!.recordsTotal??0;
        preferences.setOnlineApplications(event.data!.recordsTotal??0);
      }

      if(_forwardedRecords.isEmpty) {
        expandableController.expanded = true;
      }else{
        expandableController.expanded = false;
      }

      return;

    }).catchError((e) {
      setBusy(false);
    });
  }


  Map<String, dynamic> getRequestDataToJson(int start) {

    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserName'] = user.userName;
    data['Id'] = user.id;
    data['RoleId'] = user.roleId;
    data['Start'] = '${start-1}';
    data['Length'] = '5';
    data['Language'] = 'bn';
    data['UcdNo'] = user.ucdNo; // not clear, have to understand

    void writeNotNull(String key, dynamic value) {
      if (value != null) {
        data[key] = value;
      }else{
        data[key] = '';
      }
    }

    writeNotNull('DivisionCode', user.divisionCode);
    writeNotNull('DistrictCode',user.districtCode);
    writeNotNull('McuCode', user.mcuCode);
    writeNotNull('McuType', user.mcuType);
    writeNotNull('UmCode', (selectedUMDataPerAd!=null)?selectedUMDataPerAd?.itemCode:null);
    writeNotNull('WardCode', (selectedWardDataPerAd!=null)?selectedWardDataPerAd?.itemCode:null);

    return data;

  }

  getUMData(String districtCode, String mcuCode) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'UM',hasParentCode: true,districtCode:districtCode,mCUCode: mcuCode);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? umData = event.data! : [];
      selectedUMDataPerAd = null;
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  getWardData(String districtCode, String mcuCode, String umCode) {
    //print('${districtCode} ${mcuCode} ${umCode}');
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'Ward',hasParentCode: true,districtCode:districtCode,mCUCode: mcuCode, uMCode: umCode);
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
   // print(' Records vm dispose');
    _forwardedRecordDataState.close();
    super.dispose();
  }

}
