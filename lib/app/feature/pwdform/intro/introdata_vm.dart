
import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/helpers/format_data.dart';
import 'package:dis_mobile/app/helpers/validator.dart';
import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/domain/usecase/area_data.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/model/intro.dart';
import 'package:dis_mobile/data/state/introdata_state.dart';
import 'constants/education.dart';
import 'dart:developer' as developer;

class IntroDataVM extends BaseVM {

  final FetchAreaDataUseCase _fetchAreaDataUseCase;
  final ApiSaveOfficePwdData _apiSaveOfficePwdData;

  final TextEditingController _nameOfPWDEng = TextEditingController();
  final TextEditingController _nameOfPWDBng = TextEditingController();
  final TextEditingController _nationalityEng = TextEditingController();
  final TextEditingController _nationalityBng = TextEditingController();
  final TextEditingController _motherNameEng = TextEditingController();
  final TextEditingController _motherNameBng = TextEditingController();
  final TextEditingController _fatherNameEng = TextEditingController();
  final TextEditingController _fatherNameBng = TextEditingController();
  final TextEditingController _spouseNameEng = TextEditingController();
  final TextEditingController _spouseNameBng = TextEditingController();
  final TextEditingController _guardianNameEng = TextEditingController();
  final TextEditingController _guardianNameBng = TextEditingController();
  final TextEditingController _informerNameEng = TextEditingController();
  final TextEditingController _informerNameBng = TextEditingController();
  final TextEditingController _relationEng = TextEditingController();
  final TextEditingController _relationBng = TextEditingController();
  final TextEditingController _mobileNo = TextEditingController();
  final TextEditingController _emailAddress = TextEditingController();
  final TextEditingController _dateOfBirth = TextEditingController();
  final TextEditingController _ageEng = TextEditingController();
  final TextEditingController _ageBng = TextEditingController();
  final TextEditingController _familyMemberMaleEng= TextEditingController();
  final TextEditingController _familyMemberMaleBng= TextEditingController();
  final TextEditingController _familyMemberFemaleEng= TextEditingController();
  final TextEditingController _familyMemberFemaleBng= TextEditingController();
  final TextEditingController _familyMemberThirdGenderEng= TextEditingController();
  final TextEditingController _familyMemberThirdGenderBng= TextEditingController();
  final TextEditingController _familyMemberTotalEng= TextEditingController();
  final TextEditingController _familyMemberTotalBng= TextEditingController();
  final TextEditingController _nationalIdNo= TextEditingController();
  final TextEditingController _birthRegistrationNo= TextEditingController();

  final TextEditingController _perHouseNoEng= TextEditingController();
  final TextEditingController _perHouseNoBng= TextEditingController();
  final TextEditingController _preHouseNoEng= TextEditingController();
  final TextEditingController _preHouseNoBng= TextEditingController();

   /*String nameOfPWDEngLength = '';
   String nameOfPWDBngLength = '';
   String nationalityEngLength = '';
   String nationalityBngLength = '';
   String motherNameEngLength = '';
   String motherNameBngLength = '';
   String fatherNameEngLength = '';
   String fatherNameBngLength = '';
   String spouseNameEngLength = '';
   String spouseNameBngLength = '';
   String guardianNameEngLength = '';
   String guardianNameBngLength = '';
   String informerNameEngLength = '';
   String informerNameBngLength = '';
   String relationEngLength = '';
   String relationBngLength = '';
   String mobileNoLength = '';
   String emailAddressLength = '';
   String dateOfBirthLength = '';
   String ageEngLength = '';
   String ageBngLength = '';
   String familyMemberMaleEngLength = '';
   String familyMemberMaleBngLength = '';
   String familyMemberFemaleEngLength = '';
   String familyMemberFemaleBngLength = '';
   String familyMemberThirdGenderEngLength = '';
   String familyMemberThirdGenderBngLength = '';
   String familyMemberTotalEngLength = '';
   String familyMemberTotalBngLength = '';
   String nationalIdNoLength = '';
   String birthRegistrationNoLength = '';
   String perHouseNoEngLength = '';
   String perHouseNoBngLength = '';
   String preHouseNoEngLength = '';
   String preHouseNoBngLength = '';*/

  User? _user;
  bool _visibleNationalIdField = true;
  bool _visibleBirthRegistrationNoField = true;
  BuildContext? context;

  bool get visibleNationalIdField => _visibleNationalIdField;

  set visibleNationalIdField(bool value) {
    _visibleNationalIdField = value;
    //if(currentFieldTyping == 'nationalIdNo') {
    notifyListeners();
    //}
  }

  bool get visibleBirthRegistrationNoField => _visibleBirthRegistrationNoField;

  set visibleBirthRegistrationNoField(bool value) {
    _visibleBirthRegistrationNoField = value;
    notifyListeners();
  }

  TextEditingController get nameOfPWDEng => _nameOfPWDEng;

  TextEditingController get nameOfPWDBng => _nameOfPWDBng;

  TextEditingController get nationalityEng => _nationalityEng;

  TextEditingController get nationalityBng => _nationalityBng;

  TextEditingController get motherNameEng => _motherNameEng;

  TextEditingController get motherNameBng => _motherNameBng;

  TextEditingController get fatherNameEng => _fatherNameEng;

  TextEditingController get fatherNameBng => _fatherNameBng;

  TextEditingController get spouseNameEng => _spouseNameEng;

  TextEditingController get spouseNameBng => _spouseNameBng;

  TextEditingController get guardianNameEng => _guardianNameEng;

  TextEditingController get guardianNameBng => _guardianNameBng;

  TextEditingController get informerNameEng => _informerNameEng;

  TextEditingController get informerNameBng => _informerNameBng;

  TextEditingController get relationEng => _relationEng;

  TextEditingController get relationBng => _relationBng;

  TextEditingController get mobileNo => _mobileNo;

  TextEditingController get emailAddress => _emailAddress;

  TextEditingController get dateOfBirth => _dateOfBirth;

  TextEditingController get ageEng => _ageEng;

  TextEditingController get ageBng => _ageBng;

  TextEditingController get familyMemberMaleEng => _familyMemberMaleEng;

  TextEditingController get familyMemberMaleBng => _familyMemberMaleBng;

  TextEditingController get familyMemberFemaleEng => _familyMemberFemaleEng;

  TextEditingController get familyMemberFemaleBng => _familyMemberFemaleBng;

  TextEditingController get familyMemberThirdGenderEng =>
      _familyMemberThirdGenderEng;

  TextEditingController get familyMemberThirdGenderBng =>
      _familyMemberThirdGenderBng;

  TextEditingController get familyMemberTotalEng => _familyMemberTotalEng;

  TextEditingController get familyMemberTotalBng => _familyMemberTotalBng;

  TextEditingController get nationalIdNo => _nationalIdNo;

  TextEditingController get birthRegistrationNo => _birthRegistrationNo;

  TextEditingController get perHouseNoEng => _perHouseNoEng;

  TextEditingController get perHouseNoBng => _perHouseNoBng;

  TextEditingController get preHouseNoEng => _preHouseNoEng;

  TextEditingController get preHouseNoBng => _preHouseNoBng;

  FetchAreaDataUseCase get fetchAreaDataUseCase => _fetchAreaDataUseCase;

  bool _isSamePresentAsPermanentAddress = false;
  bool get isSamePresentAsPermanentAddress => _isSamePresentAsPermanentAddress;
  set isSamePresentAsPermanentAddress(bool value){
    _isSamePresentAsPermanentAddress = value;
    notifyListeners();
  }

  List<ItemData> _ethnicity = [];
  List<ItemData> get ethnicity => _ethnicity;
  set ethnicity(List<ItemData> value) {
    _ethnicity = value;
    notifyListeners();
  }

  ItemData? _selectedEthnicity ;
  ItemData? get selectedEthnicity => _selectedEthnicity;
  set selectedEthnicity(ItemData? value) {
    _selectedEthnicity = value!;
    notifyListeners();
  }

  List<ItemData> _birthPlaceData = [];
  List<ItemData> get birthPlaceData => _birthPlaceData;
  set birthPlaceData(List<ItemData> value) {
    _birthPlaceData = value;
    notifyListeners();
  }

  ItemData? _selectedBirthplace;
  ItemData? get selectedBirthplace => _selectedBirthplace;
  set selectedBirthplace(ItemData? value) {
    _selectedBirthplace = value!;
    notifyListeners();
  }

  List<ItemData> _divisionData = [];
  List<ItemData> get divisionData => _divisionData;
  set divisionData(List<ItemData> value) {
    _divisionData = value;
    notifyListeners();
  }

  ItemData? _selectedDivisionDataPerAd ;
  ItemData? get selectedDivisionDataPerAd => _selectedDivisionDataPerAd;
  set selectedDivisionDataPerAd(ItemData? value) {
    _selectedDivisionDataPerAd = value!;
    notifyListeners();
  }

  ItemData? _selectedDivisionDataPreAd ;
  ItemData? get selectedDivisionDataPreAd => _selectedDivisionDataPreAd;
  set selectedDivisionDataPreAd(ItemData? value) {
    _selectedDivisionDataPreAd = value!;
    notifyListeners();
  }

  List<ItemData> _districtDataPerAd = [];
  List<ItemData> get districtDataPerAd => _districtDataPerAd;
  set districtDataPerAd(List<ItemData> value) {
    _districtDataPerAd = value;
    notifyListeners();
  }

  ItemData? _selectedDistrictDataPerAd;
  ItemData? get selectedDistrictDataPerAd => _selectedDistrictDataPerAd;
  set selectedDistrictDataPerAd(ItemData? value) {
    _selectedDistrictDataPerAd = value!;
    notifyListeners();
  }

  List<ItemData> _districtDataPreAd = [];
  List<ItemData> get districtDataPreAd => _districtDataPreAd;
  set districtDataPreAd(List<ItemData> value) {
    _districtDataPreAd = value;
    notifyListeners();
  }

  ItemData? _selectedDistrictDataPreAd;
  ItemData? get selectedDistrictDataPreAd => _selectedDistrictDataPreAd;
  set selectedDistrictDataPreAd(ItemData? value) {
    _selectedDistrictDataPreAd = value!;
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
  ItemData? get selectedMCUDataTypePerAd => _selectedMCUDataTypePerAd;
  set selectedMCUDataTypePerAd(ItemData? value) {
    _selectedMCUDataTypePerAd = value!;
    notifyListeners();
  }

  ItemData? _selectedMCUDataTypePreAd;
  ItemData? get selectedMCUDataTypePreAd => _selectedMCUDataTypePreAd;
  set selectedMCUDataTypePreAd(ItemData? value) {
    _selectedMCUDataTypePreAd = value;
    notifyListeners();
  }

  List<ItemData> _mcuDataPerAd = [];
  List<ItemData> get mcuDataPerAd => _mcuDataPerAd;
  set mcuDataPerAd(List<ItemData> value) {
    _mcuDataPerAd = value;
    notifyListeners();
  }

  ItemData? _selectedMCUDataPerAd;
  ItemData? get selectedMCUDataPerAd => _selectedMCUDataPerAd;
  set selectedMCUDataPerAd(ItemData? value) {
    _selectedMCUDataPerAd = value!;
    notifyListeners();
  }

  List<ItemData> _mcuDataPreAd = [];
  List<ItemData> get mcuDataPreAd => _mcuDataPreAd;
  set mcuDataPreAd(List<ItemData> value) {
    _mcuDataPreAd = value;
    notifyListeners();
  }

  ItemData? _selectedMCUDataPreAd;
  ItemData? get selectedMCUDataPreAd => _selectedMCUDataPreAd;
  set selectedMCUDataPreAd(ItemData? value) {
    _selectedMCUDataPreAd = value!;
    notifyListeners();
  }

  List<ItemData> _umDataPerAd = [];
  List<ItemData> get umDataPerAd => _umDataPerAd;
  set umDataPerAd(List<ItemData> value) {
    _umDataPerAd = value;
    notifyListeners();
  }

  ItemData? _selectedUMDataPerAd;
  ItemData? get selectedUMDataPerAd => _selectedUMDataPerAd;
  set selectedUMDataPerAd(ItemData? value) {
    _selectedUMDataPerAd = value!;
    notifyListeners();
  }

  List<ItemData> _umDataPreAd = [];
  List<ItemData> get umDataPreAd => _umDataPreAd;
  set umDataPreAd(List<ItemData> value) {
    _umDataPreAd = value;
    notifyListeners();
  }

  ItemData? _selectedUMDataPreAd;
  ItemData? get selectedUMDataPreAd => _selectedUMDataPreAd;
  set selectedUMDataPreAd(ItemData? value) {
    _selectedUMDataPreAd = value!;
    notifyListeners();
  }

  List<ItemData> _wardDataPerAd = [];
  List<ItemData> get wardDataPerAd => _wardDataPerAd;
  set wardDataPerAd(List<ItemData> value) {
    _wardDataPerAd = value;
    notifyListeners();
  }

  ItemData? _selectedWardDataPerAd;
  ItemData? get selectedWardDataPerAd => _selectedWardDataPerAd;
  set selectedWardDataPerAd(ItemData? value) {
    _selectedWardDataPerAd = value!;
    notifyListeners();
  }

  List<ItemData> _wardDataPreAd = [];
  List<ItemData> get wardDataPreAd => _wardDataPreAd;
  set wardDataPreAd(List<ItemData> value) {
    _wardDataPreAd = value;
    notifyListeners();
  }

  ItemData? _selectedWardDataPreAd;
  ItemData? get selectedWardDataPreAd => _selectedWardDataPreAd;
  set selectedWardDataPreAd(ItemData? value) {
    _selectedWardDataPreAd = value!;
    notifyListeners();
  }

  EducationLevel _selectedEducationLevel = EducationLevel.Select;
  EducationLevel get selectedEducationLevel => _selectedEducationLevel;
  set selectedEducationLevel(EducationLevel value) {
    _selectedEducationLevel = value;
    notifyListeners();
  }

  IntroDataVM(this._fetchAreaDataUseCase, this._apiSaveOfficePwdData,{busy = false}) : super(busy: busy){
    _apiSaveOfficePwdData.doneIntro = false;
    _apiSaveOfficePwdData.doneSection1 = false;
    _apiSaveOfficePwdData.doneSection2 = false;
    _apiSaveOfficePwdData.doneSection3 = false;
  }

  User get user => _user!;

  set user(User value) {
    _user = value;
  }

  @override
  void initState() {

    nationalityEng.text = 'Bangladeshi';
    nationalityBng.text = 'বাংলাদেশী';

    if(_user!=null && _user!.token!=null){
      print('Is Login user true');
      _user!.isLoggedInUser = true;
      _selectedMCUDataTypePreAd = _mcuDataType.singleWhere((element) => element.itemNameEng == _user!.mcuType);
    }else{
      _user = User();
      print('Is Login user false ');
    }

    _nationalIdNo.addListener((){
      if(_nationalIdNo.text.length > 0){
        visibleNationalIdField = true;
        visibleBirthRegistrationNoField = false;
      }else{
        visibleNationalIdField = true;
        visibleBirthRegistrationNoField = true;
      }
    });

    birthRegistrationNo.addListener((){
      if(birthRegistrationNo.text.length > 0){
        visibleBirthRegistrationNoField = true;
        visibleNationalIdField = false;

      }else{
       visibleBirthRegistrationNoField = true;
       visibleNationalIdField = true;
      }
    });

   /* _perHouseNoEng.addListener(() {
      currentFieldTyping = 'perHouseNoEng';
      print('nationalIdNo $currentFieldTyping');
      //FocusScope.of(context).unfocus();
     // visibleNationalIdField = true;
      //_nationalIdNo.clear();
    });*/

    dateOfBirth.addListener(() {
      DateTime currentDate = DateTime.now();
      int age = currentDate.year - _selectedDate.year;
      ageEng.text = '$age';
      ageBng.text = '${DataFormat.convertEngToBngDigit(age.toString())}';
    });

    familyMemberMaleEng.addListener(() {
      familyMemberMaleBng.text = '${DataFormat.convertEngToBngDigit(familyMemberMaleEng.text)}';
      calculateTotalFamilyMember();
    });

    familyMemberFemaleEng.addListener(() {
      familyMemberFemaleBng.text = '${DataFormat.convertEngToBngDigit(familyMemberFemaleEng.text)}';
      calculateTotalFamilyMember();
    });

    familyMemberThirdGenderEng.addListener(() {
      familyMemberThirdGenderBng.text = '${DataFormat.convertEngToBngDigit(familyMemberThirdGenderEng.text)}';
      calculateTotalFamilyMember();
    });

    super.initState();
  }

  void unFocus(){
    FocusScope.of(context!).unfocus();
    FocusScope.of(context!).requestFocus(new FocusNode());
  }

  void showBngKeyboardErrorMessage(){
    _personalDataState.sink
        .add(IntroDataState(actionType: ActionType.ShowDialog, message: 'কীবোর্ড পরিবর্তন করুন, আপনি বাংলা এর ঘরে ইংলিশ টাইপ করতেছেন ! \n\nকীবোর্ড না থাকলে ইনস্টল করে নিন |'));
  }

  void showEngKeyboardErrorMessage(){
    _personalDataState.sink
        .add(IntroDataState(actionType: ActionType.ShowDialog, message: 'কীবোর্ড পরিবর্তন করুন, আপনি ইংলিশ এর ঘরে বাংলা টাইপ করতেছেন !'));
  }

  void calculateTotalFamilyMember(){
    int count = 0;
    if(familyMemberMaleEng.text.isNotEmpty){
      count = count + int.parse(familyMemberMaleEng.text.toString());
    }
    if(familyMemberFemaleEng.text.isNotEmpty){
      count = count + int.parse(familyMemberFemaleEng.text.toString());
    }
    if(familyMemberThirdGenderEng.text.isNotEmpty){
      count = count + int.parse(familyMemberThirdGenderEng.text.toString());
    }

    familyMemberTotalEng.text = '$count';
    familyMemberTotalBng.text = '${DataFormat.convertEngToBngDigit(count.toString())}';
  }

  @override
  void dispose() {

    _nationalIdNo.dispose();
    _birthRegistrationNo.dispose();

    super.dispose();
  }

  /*
   Present Address, Permanent Address Check box
   */
  changePermanentPresentAddressCheckBox(bool value){

    if(value){

      //if(!user.isLoggedInUser){
        _districtDataPerAd = _districtDataPreAd;
        _mcuDataPerAd = _mcuDataPreAd;
        _wardDataPerAd = _wardDataPreAd;

        _selectedDivisionDataPerAd = _selectedDivisionDataPreAd;
        _selectedDistrictDataPerAd = _selectedDistrictDataPreAd;
        _selectedMCUDataPerAd = _selectedMCUDataPreAd;
        _selectedUMDataPerAd = _selectedUMDataPreAd;
        _selectedWardDataPerAd = _selectedWardDataPreAd;
        _selectedMCUDataTypePerAd = _selectedMCUDataTypePreAd;
      //}

      _perHouseNoBng.text = _preHouseNoBng.text??"";
      _perHouseNoEng.text = _preHouseNoEng.text??"";

      notifyListeners();

    }else{
      //if(!user.isLoggedInUser){
        _selectedDivisionDataPerAd = null;
        _selectedDistrictDataPerAd = null;
        _selectedMCUDataPerAd = null;
        _selectedUMDataPerAd = null;
        _selectedWardDataPerAd = null;
        _selectedMCUDataTypePerAd = null;
      //}

      _perHouseNoBng.text = '';
      _perHouseNoEng.text = '';
      notifyListeners();
    }
  }

  Future<void> selectDate(BuildContext context) async {

    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(1900),
        lastDate: DateTime(DateTime.now().year+1));

    if (picked != null){
      selectedDate = picked; //yyyy-MM-dd hh:mm
      final f = new DateFormat('dd-MM-yyyy');
      dateOfBirth.text =  f.format(picked);
    }

  }


  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;
  set selectedDate(DateTime value) {
    _selectedDate = value;
    notifyListeners();
  }


  final PublishSubject<IntroDataState> _personalDataState =
      PublishSubject<IntroDataState>();

  Stream<IntroDataState> get personalDataState => _personalDataState.stream;

  bool submit() {

    unFocus();

     if(!validate ()){
       return false;
     }

     saveFormDataToApiSaveOfficePwdData();

    _personalDataState.add(IntroDataState(
        isSuccess: true,
        data: Intro()));

    return true;
  }

  void setFormData() {

    //_nameOfPWDBng.text = _apiSaveOfficePwdData.nameBng??'';
    _nameOfPWDEng.text = _apiSaveOfficePwdData.nameEng??'';
    _nationalityBng.text = _apiSaveOfficePwdData.nationalityBng??'' ;
    _nationalityEng.text = _apiSaveOfficePwdData.nationalityEng??'';
    _selectedEthnicity?.itemCode = _apiSaveOfficePwdData.ethnicityCode;
    _selectedEthnicity?.itemNameBng = _apiSaveOfficePwdData.ethnicityBng;
    _selectedEthnicity?.itemNameEng = _apiSaveOfficePwdData.ethnicityEng;
    _motherNameBng.text = _apiSaveOfficePwdData.mothersNameBng??'';
    _motherNameEng.text = _apiSaveOfficePwdData.mothersNameEng??'';
    _fatherNameBng.text=_apiSaveOfficePwdData.fathersNameBng??'';
    _fatherNameEng.text=_apiSaveOfficePwdData.fathersNameEng??'';
    _spouseNameBng.text=_apiSaveOfficePwdData.spouseNameBng??'';
    _spouseNameEng.text=_apiSaveOfficePwdData.spouseNameEng??'';
    _guardianNameBng.text=_apiSaveOfficePwdData.guardianNameBng??'';
    _guardianNameEng.text=_apiSaveOfficePwdData.guardianNameEng??'';
    _informerNameBng.text= _apiSaveOfficePwdData.providerNameBng??'';
    _informerNameEng.text=_apiSaveOfficePwdData.providerNameEng??'';
    _relationBng.text=_apiSaveOfficePwdData.providerRelationBng??'';
    _relationEng.text= _apiSaveOfficePwdData.providerRelationEng??'';
    _mobileNo.text=_apiSaveOfficePwdData.guardianInfoMobile??'';
    _emailAddress.text=_apiSaveOfficePwdData.guardianinfoemail??'';
    _dateOfBirth.text= _apiSaveOfficePwdData.dateOfBirth??'';
    _ageBng.text= _apiSaveOfficePwdData.ageBng??'';
    _ageEng.text= _apiSaveOfficePwdData.ageEng??'';
    //selectedBirthplaceEn =_apiSaveOfficePwdData.birthplaceEng;
    _familyMemberMaleBng.text= _apiSaveOfficePwdData.familyMemberMaleBng??'';
    _familyMemberMaleEng.text=_apiSaveOfficePwdData.familyMemberMaleEng??'';
    _familyMemberFemaleBng.text=_apiSaveOfficePwdData.familyMemberFemaleBng??'';
    _familyMemberFemaleEng.text=_apiSaveOfficePwdData.familyMemberFemaleEng??'';
    _familyMemberThirdGenderBng.text=_apiSaveOfficePwdData.familyMemberThirdGenderBng??'';
    _familyMemberThirdGenderEng.text=_apiSaveOfficePwdData.familyMemberThirdGenderEng??'';
    _familyMemberTotalBng.text= _apiSaveOfficePwdData.totalFamilyMemberBng??'';
    _familyMemberTotalEng.text= _apiSaveOfficePwdData.totalFamilyMemberEng??'';
    _nationalIdNo.text=_apiSaveOfficePwdData.nID??'';
    _birthRegistrationNo.text=_apiSaveOfficePwdData.bRIS??'';
    _selectedDivisionDataPerAd?.itemCode=_apiSaveOfficePwdData.permAddrDivisionEng;
    _selectedDistrictDataPerAd?.itemCode= _apiSaveOfficePwdData.permAddrDistrictEng;
    _selectedMCUDataTypePreAd?.itemCode= _apiSaveOfficePwdData.permAddrMCUTypeEng;
    _selectedMCUDataPerAd?.itemCode=_apiSaveOfficePwdData.permAddrCityMCUEng;
    _selectedUMDataPerAd?.itemCode= _apiSaveOfficePwdData.permAddrUMEng;
    _selectedWardDataPerAd?.itemCode=_apiSaveOfficePwdData.permAddrCityWardEng;
    _perHouseNoBng.text= _apiSaveOfficePwdData.permAddrHouseBng??'';
    _perHouseNoEng.text=_apiSaveOfficePwdData.permAddrHouseEng??'';
    _isSamePresentAsPermanentAddress=_apiSaveOfficePwdData.addressCheckBox as bool;
    _selectedDivisionDataPreAd?.itemCode=_apiSaveOfficePwdData.presAddrDivisionEng;
    _selectedDistrictDataPreAd?.itemCode=_apiSaveOfficePwdData.presAddrDistrictEng;
    _selectedMCUDataTypePerAd?.itemCode=_apiSaveOfficePwdData.presAddrMCUTypeEng;
    _selectedMCUDataPreAd?.itemCode= _apiSaveOfficePwdData.presAddrCityMCUEng;
    _selectedUMDataPreAd?.itemCode=_apiSaveOfficePwdData.presAddrUMEng;
    _selectedWardDataPreAd?.itemCode=_apiSaveOfficePwdData.presAddrCityWardEng;
    _preHouseNoBng.text= _apiSaveOfficePwdData.presAddrHouseBng??'';
    _preHouseNoEng.text= _apiSaveOfficePwdData.presAddrHouseEng??'';

  }

  void saveFormDataToApiSaveOfficePwdData() {

    _apiSaveOfficePwdData.nameBng = nameOfPWDBng.text;
    _apiSaveOfficePwdData.nameEng= nameOfPWDEng.text.toUpperCase();
    _apiSaveOfficePwdData.nationalityBng= nationalityBng.text;
    _apiSaveOfficePwdData.nationalityEng= nationalityEng.text;
    _apiSaveOfficePwdData.ethnicityCode= selectedEthnicity?.itemCode??"";
    _apiSaveOfficePwdData.ethnicityBng= selectedEthnicity?.itemNameBng??'';
    _apiSaveOfficePwdData.ethnicityEng= selectedEthnicity?.itemNameEng??"";
    _apiSaveOfficePwdData.mothersNameBng= motherNameBng.text;
    _apiSaveOfficePwdData.mothersNameEng= motherNameEng.text;
    _apiSaveOfficePwdData.fathersNameBng= fatherNameBng.text;
    _apiSaveOfficePwdData.fathersNameEng= fatherNameEng.text;
    _apiSaveOfficePwdData.spouseNameBng= spouseNameBng.text;
    _apiSaveOfficePwdData.spouseNameEng= spouseNameEng.text;
    _apiSaveOfficePwdData.guardianNameBng= guardianNameBng.text;
    _apiSaveOfficePwdData.guardianNameEng= guardianNameEng.text;
    _apiSaveOfficePwdData.providerNameBng= informerNameBng.text;
    _apiSaveOfficePwdData.providerNameEng= informerNameEng.text;
    _apiSaveOfficePwdData.providerRelationBng= relationBng.text;
    _apiSaveOfficePwdData.providerRelationEng= relationEng.text;
    _apiSaveOfficePwdData.guardianInfoMobile= mobileNo.text;
    _apiSaveOfficePwdData.guardianinfoemail= emailAddress.text;
    _apiSaveOfficePwdData.dateOfBirth= dateOfBirth.text;
    _apiSaveOfficePwdData.ageBng= ageBng.text;
    _apiSaveOfficePwdData.ageEng= ageEng.text;
    /*_apiSaveOfficePwdData.birthplaceCode= selectedBirthplace!=null?selectedBirthplace.itemCode:_apiSaveOfficePwdData.birthplaceCode;*/
    _apiSaveOfficePwdData.birthplaceBng= selectedBirthplace!=null?selectedBirthplace?.itemCode:_apiSaveOfficePwdData.birthplaceCode;
    _apiSaveOfficePwdData.birthplaceEng=selectedBirthplace!=null?selectedBirthplace?.itemNameEng:_apiSaveOfficePwdData.birthplaceEng;

    _apiSaveOfficePwdData.familyMemberMaleBng= familyMemberMaleBng.text;
    _apiSaveOfficePwdData.familyMemberMaleEng= familyMemberMaleEng.text;
    _apiSaveOfficePwdData.familyMemberFemaleBng= familyMemberFemaleBng.text;
    _apiSaveOfficePwdData.familyMemberFemaleEng= familyMemberFemaleEng.text;
    _apiSaveOfficePwdData.familyMemberThirdGenderBng= familyMemberThirdGenderBng.text;
    _apiSaveOfficePwdData.familyMemberThirdGenderEng= familyMemberThirdGenderEng.text;
    _apiSaveOfficePwdData.totalFamilyMemberBng= familyMemberTotalBng.text;
    _apiSaveOfficePwdData.totalFamilyMemberEng= familyMemberTotalEng.text;
    _apiSaveOfficePwdData.nID= nationalIdNo.text;
    _apiSaveOfficePwdData.bRIS= birthRegistrationNo.text;
    _apiSaveOfficePwdData.permAddrDivisionEng= selectedDivisionDataPerAd!=null?selectedDivisionDataPerAd?.itemCode:'';
    _apiSaveOfficePwdData.permAddrDistrictEng= selectedDistrictDataPerAd!=null?selectedDistrictDataPerAd?.itemCode:'';
    _apiSaveOfficePwdData.permAddrMCUTypeEng= selectedMCUDataTypePreAd!=null?selectedMCUDataTypePreAd?.itemCode:'';
    _apiSaveOfficePwdData.permAddrCityMCUEng= selectedMCUDataPerAd!=null?selectedMCUDataPerAd?.itemCode:'';
    _apiSaveOfficePwdData.permAddrUMEng= selectedUMDataPerAd!=null?selectedUMDataPerAd?.itemCode:'';
    _apiSaveOfficePwdData.permAddrCityWardEng= selectedWardDataPerAd!=null?selectedWardDataPerAd?.itemCode:'';
    _apiSaveOfficePwdData.permAddrHouseBng= perHouseNoBng.text;
    _apiSaveOfficePwdData.permAddrHouseEng= perHouseNoEng.text;
    _apiSaveOfficePwdData.addressCheckBox= '$isSamePresentAsPermanentAddress';
    _apiSaveOfficePwdData.presAddrDivisionEng= selectedDivisionDataPreAd!=null?selectedDivisionDataPreAd?.itemCode:'';
    _apiSaveOfficePwdData.presAddrDistrictEng= selectedDistrictDataPreAd!=null?selectedDistrictDataPreAd?.itemCode:'';
    _apiSaveOfficePwdData.presAddrMCUTypeEng= selectedMCUDataTypePerAd!=null?selectedMCUDataTypePerAd?.itemCode:'';
    _apiSaveOfficePwdData.presAddrCityMCUEng= selectedMCUDataPreAd!=null?selectedMCUDataPreAd?.itemCode:'';
    _apiSaveOfficePwdData.presAddrUMEng= selectedUMDataPreAd!=null?selectedUMDataPreAd?.itemCode:'';
    _apiSaveOfficePwdData.presAddrCityWardEng= selectedWardDataPreAd!=null?selectedWardDataPreAd?.itemCode:'';
    _apiSaveOfficePwdData.presAddrHouseBng= preHouseNoBng.text;
    _apiSaveOfficePwdData.presAddrHouseEng= preHouseNoEng.text;

    _apiSaveOfficePwdData.doneIntro = true;

    /*developer.log(
        'log me',
        name: 'my.app.category',
        error: _apiSaveOfficePwdData.toJson().toString()
    );*/
  }

  bool validate () {

    //print('submit $selectedDistrictDataPerAd');

    if (nameOfPWDEng.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty A.1. Name of the PWD : In English'));
      return false;
    }

    if (nameOfPWDBng.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'খালি অ.১. প্রতিবন্ধী ব্যক্তির নাম : বাংলায়'));
      return false;
    }

    if (nationalityEng.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'A.2. Nationality'));
      return false;
    }

    if (nationalityBng.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'খালি অ.২. জাতীয়তা '));
      return false;
    }

    if (selectedEthnicity==null || selectedEthnicity!.itemNameEng!.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty  A.3. Ethnicity / অ.৩. জাতিসত্তা '));
      return false;
    }

    if (motherNameEng.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'A.4. Mother’s Name '));
      return false;
    }

    if (motherNameBng .text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'খালি অ.৪. মাতার নাম '));
      return false;
    }

    if (fatherNameEng .text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'A.5. Father’s Name '));
      return false;
    }

    if (fatherNameBng .text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'খালি অ.৫. পিতার নাম '));
      return false;
    }

    if (mobileNo.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty - Mobile No . of the PWD/Guardian:'));
      return false;
    }

    if (mobileNo.text.length < 11) {
      _personalDataState.sink
          .add(IntroDataState(message: 'সঠিক মোবাইল নম্বর বসান'));
      return false;
    }

    if (emailAddress.text.isNotEmpty) {
      if(Validator.validateEmail(emailAddress.text.toString()) !=null) {
        _personalDataState.sink
            .add(IntroDataState(message: 'সঠিক ইমেইল বসান'));
        return false;
      }
    }

    if (dateOfBirth.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty - Date Of Birth'));
      return false;
    }

    if (familyMemberTotalEng.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'খালি ২. পরিবারের সদস্য সংখ্যা '));
      return false;
    }

    if (visibleNationalIdField&&nationalIdNo.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty National ID No of PWD'));
      return false;
    }

    if (visibleNationalIdField&&nationalIdNo.text.length < 10) {
      _personalDataState.sink
          .add(IntroDataState(message: 'সঠিক National ID No নম্বার বসান'));
      return false;
    }

    if (visibleBirthRegistrationNoField&&birthRegistrationNo .text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty Birth Registration No of PWD'));
      return false;
    }

    if (selectedDivisionDataPerAd==null || selectedDivisionDataPerAd!.itemNameEng!.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty Division / বিভাগ'));
      return false;
    }

    if (selectedDistrictDataPerAd==null || selectedDistrictDataPerAd!.itemNameEng!.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty District / জেলা'));
      return false;
    }

    if (selectedMCUDataPerAd==null || selectedMCUDataPerAd!.itemNameEng!.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty City corp/Upazila/Municipality / সিটি কর্পোরেশন/উপজেলা/পৌরসভা'));
      return false;
    }

    /* if (selectedUMDataPerAd==null || selectedUMDataPerAd.itemNameEng.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty Union/Municipality / ইউনিয়ন/পৌরসভা'));
      return false;
    }*/

    /*if (selectedWardDataPerAd==null || selectedWardDataPerAd.itemNameEng.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty Ward / ওয়ার্ড'));
      return false;
    }
   */
    if (perHouseNoEng.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty House/Road No. & Name/Village'));
      return false;
    }

    if (preHouseNoBng .text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'খালি  বাড়ি/সড়ক নম্বর ও নাম/গ্রাম'));
      return false;
    }


    if (selectedDivisionDataPreAd==null || selectedDivisionDataPreAd!.itemNameEng!.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty Division / বিভাগ'));
      return false;
    }

    if (selectedDistrictDataPreAd==null || selectedDistrictDataPreAd!.itemNameEng!.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty District / জেলা'));
      return false;
    }

    if (selectedMCUDataPreAd==null || selectedMCUDataPreAd!.itemNameEng!.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty City corp/Upazila/Municipality / সিটি কর্পোরেশন/উপজেলা/পৌরসভা'));
      return false;
    }

    /*if (selectedUMDataPreAd==null || selectedUMDataPreAd.itemNameEng.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty Union/Municipality / ইউনিয়ন/পৌরসভা'));
      return false;
    }*/

    /*if (selectedWardDataPreAd==null || selectedWardDataPreAd.itemNameEng.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty Ward / ওয়ার্ড'));
      return false;
    }*/

    if (preHouseNoEng.text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty House/Road No. & Name/Village'));
      return false;
    }

    if (preHouseNoBng .text.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'খালি  বাড়ি/সড়ক নম্বর ও নাম/গ্রাম'));
      return false;
    }

    return true;
  }

  void getEthnicityData() {
    AreaRequestData requestData = AreaRequestData(requestDataType: 'Ethnicity',hasParentCode: false);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? ethnicity = event.data!  : [];
      selectedEthnicity = null;
    }).catchError((e) {
    });
  }

  void getBirthplace() {
    AreaRequestData requestData = AreaRequestData(requestDataType: 'District',hasParentCode: true,divisionCode: '');
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? birthPlaceData = event.data!  : [];
      selectedBirthplace = null;
    }).catchError((e) {
    });
  }

  void getDivisionData() {
    AreaRequestData requestData = AreaRequestData(requestDataType: 'Division',hasParentCode: false);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      event.data != null ? divisionData = event.data!  : [];
      if(_user!=null && _user!.isLoggedInUser){
        selectedDivisionDataPreAd = divisionData.singleWhere((element) => element.itemCode == _user!.divisionCode! );
      }else{
        selectedDivisionDataPreAd = null;
      }

      selectedDivisionDataPerAd = null;

    }).catchError((e) {
    });
  }

  void getDistrictData(String divisionCode,bool isPermanent) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'District',hasParentCode: true,divisionCode: divisionCode);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      if(isPermanent) {
        event.data != null ? districtDataPerAd = event.data! : [];
        selectedDistrictDataPerAd = null;
      }else{
        event.data != null ? districtDataPreAd = event.data! : [];
        if(_user!=null && _user!.isLoggedInUser!){
          selectedDistrictDataPreAd = districtDataPreAd.singleWhere((element) => element.itemCode == _user!.districtCode! );
        }else{
          selectedDistrictDataPreAd = null;
        }
      }
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  void getMCUData(String districtCode, String mcuType,bool isPermanent) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'MCU',hasParentCode: true,districtCode:districtCode,mCUType: mcuType);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      if(isPermanent) {
        event.data != null ? mcuDataPerAd = event.data! : [];
        selectedMCUDataPerAd = null;
      }else{
        event.data != null ? mcuDataPreAd = event.data! : [];
        if(_user!=null && _user!.isLoggedInUser!){
          selectedMCUDataPreAd = mcuDataPreAd.singleWhere((element) => element.itemCode == _user!.mcuCode! );
        }else{
          selectedMCUDataPreAd = null;
        }
      }
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  void getUMData(String districtCode, String mcuCode,bool isPermanent) {
    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'UM',hasParentCode: true,districtCode:districtCode,mCUCode: mcuCode);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      if(isPermanent) {
        event.data != null ? umDataPerAd = event.data! : [];
        selectedUMDataPerAd = null;
      }else{
        event.data != null ? umDataPreAd = event.data! : [];
        if(_user!=null && _user!.isLoggedInUser!){
          selectedUMDataPreAd = umDataPreAd.singleWhere((element) => element.itemCode == _user!.umCode );
        }else{
          selectedUMDataPreAd = null;
        }
      }
      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }

  void getWardData(String districtCode, String mcuCode, String umCode,bool isPermanent) {

   // print("getWardData $districtCode $mcuCode $umCode $isPermanent");

    setBusy(true);
    AreaRequestData requestData = AreaRequestData(requestDataType: 'Ward',hasParentCode: true,districtCode:districtCode,mCUCode: mcuCode, uMCode: umCode);
    _fetchAreaDataUseCase.execute(params: requestData).then((event) {
      if(isPermanent) {
        event.data != null ? wardDataPerAd = event.data! : [];
        selectedWardDataPerAd = null;
      }else{
        event.data != null ? wardDataPreAd = event.data! : [];
        selectedWardDataPreAd = null;
      }

      setBusy(false);
    }).catchError((e) {
      setBusy(false);
    });
  }


  void clearDropDownFieldHierarchyWise(int hierarchyLabel, bool isPermanentData){
    // 0 = division, 1= district, 2= mcuType, 3= mcu, 4=um

    if(hierarchyLabel==0){

      if(isPermanentData) {
        _selectedDistrictDataPerAd = null;
        _apiSaveOfficePwdData.permAddrDistrictEng = '';
        _apiSaveOfficePwdData.permAddrDistrictBng = '';

        _selectedMCUDataTypePerAd = null;
        _apiSaveOfficePwdData.permAddrMCUTypeEng = '';
        _apiSaveOfficePwdData.permAddrMCUTypeBng = '';

        _selectedMCUDataPerAd = null;
        _apiSaveOfficePwdData.permAddrCityMCUEng = '';
        _apiSaveOfficePwdData.permAddrCityMCUBng = '';

        _selectedUMDataPerAd = null;
        _apiSaveOfficePwdData.permAddrUMEng = '';
        _apiSaveOfficePwdData.permAddrUMBng = '';

        _selectedWardDataPerAd = null;

        _perHouseNoEng.text = '';
        _perHouseNoBng.text = '';


      }else{

        _selectedDistrictDataPreAd = null;
        _apiSaveOfficePwdData.presAddrDistrictEng = '';
        _apiSaveOfficePwdData.presAddrDistrictBng = '';

        _selectedMCUDataTypePreAd = null;
        _apiSaveOfficePwdData.presAddrMCUTypeEng = '';
        _apiSaveOfficePwdData.presAddrMCUTypeBng = '';

        _selectedMCUDataPreAd = null;
        _apiSaveOfficePwdData.presAddrCityMCUEng = '';
        _apiSaveOfficePwdData.presAddrCityMCUBng = '';

        _selectedUMDataPreAd = null;
        _apiSaveOfficePwdData.presAddrUMEng = '';
        _apiSaveOfficePwdData.presAddrUMBng = '';

        _selectedWardDataPreAd = null;

        _preHouseNoEng.text = '';
        _preHouseNoBng.text = '';

      }
    }
    else if(hierarchyLabel==1){
      if(isPermanentData) {

        _selectedMCUDataTypePerAd = null;
        _apiSaveOfficePwdData.permAddrMCUTypeEng = '';
        _apiSaveOfficePwdData.permAddrMCUTypeBng = '';

        _selectedMCUDataPerAd = null;
        _apiSaveOfficePwdData.permAddrCityMCUEng = '';
        _apiSaveOfficePwdData.permAddrCityMCUBng = '';

        _selectedUMDataPerAd = null;
        _apiSaveOfficePwdData.permAddrUMEng = '';
        _apiSaveOfficePwdData.permAddrUMBng = '';

        _selectedWardDataPerAd = null;
        _perHouseNoEng.text = '';
        _perHouseNoBng.text = '';



      }else{

        _selectedMCUDataTypePreAd = null;
        _apiSaveOfficePwdData.presAddrMCUTypeEng = '';
        _apiSaveOfficePwdData.presAddrMCUTypeBng = '';

        _selectedMCUDataPreAd = null;
        _apiSaveOfficePwdData.presAddrCityMCUEng = '';
        _apiSaveOfficePwdData.presAddrCityMCUBng = '';

        _selectedUMDataPreAd = null;
        _apiSaveOfficePwdData.presAddrUMEng = '';
        _apiSaveOfficePwdData.presAddrUMBng = '';

        _selectedWardDataPreAd = null;

        _preHouseNoEng.text = '';
        _preHouseNoBng.text = '';

      }
    }
    else if(hierarchyLabel==2){
      if(isPermanentData) {

        _selectedMCUDataPerAd = null;
        _apiSaveOfficePwdData.permAddrCityMCUEng = '';
        _apiSaveOfficePwdData.permAddrCityMCUBng = '';

        _selectedUMDataPerAd = null;
        _apiSaveOfficePwdData.permAddrUMEng = '';
        _apiSaveOfficePwdData.permAddrUMBng = '';

        _selectedWardDataPerAd = null;
        _perHouseNoEng.text = '';
        _perHouseNoBng.text = '';


      }else{

        _selectedMCUDataPreAd = null;
        _apiSaveOfficePwdData.presAddrCityMCUEng = '';
        _apiSaveOfficePwdData.presAddrCityMCUBng = '';

        _selectedUMDataPreAd = null;
        _apiSaveOfficePwdData.presAddrUMEng = '';
        _apiSaveOfficePwdData.presAddrUMBng = '';

        _selectedWardDataPreAd = null;

        _preHouseNoEng.text = '';
        _preHouseNoBng.text = '';

      }
    }
    else if(hierarchyLabel==3){
      if(isPermanentData) {

        _selectedUMDataPerAd = null;
        _apiSaveOfficePwdData.permAddrUMEng = '';
        _apiSaveOfficePwdData.permAddrUMBng = '';

        _selectedWardDataPerAd = null;
        _perHouseNoEng.text = '';
        _perHouseNoBng.text = '';

      }else{

        _selectedUMDataPreAd = null;
        _apiSaveOfficePwdData.presAddrUMEng = '';
        _apiSaveOfficePwdData.presAddrUMBng = '';

        _selectedWardDataPreAd = null;

        _preHouseNoEng.text = '';
        _preHouseNoBng.text = '';

      }
    }
    else if(hierarchyLabel==4){
      if(isPermanentData) {

        _selectedWardDataPerAd = null;
        _perHouseNoEng.text = '';
        _perHouseNoBng.text = '';


      }else{

        _selectedWardDataPreAd = null;
        _preHouseNoEng.text = '';
        _preHouseNoBng.text = '';

      }
    }

    notifyListeners();

  }

}
