import 'package:dis_mobile/app/helpers/format_data.dart';
import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/app/model/section1.dart';
import 'package:dis_mobile/data/state/section1data_state.dart';
import 'package:dis_mobile/generated/l10n.dart';

class EditSection1DataVM extends BaseVM {

  final ApiSaveOfficePwdData _apiSaveOfficePwdData;

  final TextEditingController _txtReligionBangla = TextEditingController();
  final TextEditingController _txtReligionEnglish = TextEditingController();
  final TextEditingController _txtLivingGeoBangla = TextEditingController();
  final TextEditingController _txtLivingGeoEnglish = TextEditingController();
  final TextEditingController _txtEducationalStatusBangla = TextEditingController();
  final TextEditingController _txtEducationalStatusEnglish = TextEditingController();
  final TextEditingController _txtDisabilityCauseBangla = TextEditingController();
  final TextEditingController _txtDisabilityCauseEnglish = TextEditingController();
  final TextEditingController _txtViolenceDescriptionEnglish = TextEditingController();
  final TextEditingController _txtViolenceDescriptionBangla = TextEditingController();
  final TextEditingController _txtServiceBenefitBangla = TextEditingController();
  final TextEditingController _txtServiceBenefitEnglish = TextEditingController();


  TextEditingController get txtReligionBangla => _txtReligionBangla;
  TextEditingController get txtReligionEnglish => _txtReligionEnglish;

  TextEditingController get txtLivingGeoBangla => _txtLivingGeoBangla;

  TextEditingController get txtLivingGeoEnglish => _txtLivingGeoEnglish;

  TextEditingController get txtEducationalStatusBangla =>
      _txtEducationalStatusBangla;

  TextEditingController get txtEducationalStatusEnglish =>
      _txtEducationalStatusEnglish;

  TextEditingController get txtDisabilityCauseBangla =>
      _txtDisabilityCauseBangla;

  TextEditingController get txtDisabilityCauseEnglish =>
      _txtDisabilityCauseEnglish;

  TextEditingController get txtViolenceDescriptionEnglish =>
      _txtViolenceDescriptionEnglish;

  TextEditingController get txtViolenceDescriptionBangla =>
      _txtViolenceDescriptionBangla;

  TextEditingController get txtServiceBenefitBangla => _txtServiceBenefitBangla;

  TextEditingController get txtServiceBenefitEnglish =>
      _txtServiceBenefitEnglish;

  int _selectedGenderId = 0; //12
  int _selectedMaritalStatusId = 0;  //15
  int _selectedReligionId = 0; //22
  int _selectedLivingArea = 0; //27
  int _selectedLivingGeo =  0; //30
  int _selectedEducationalStatus = 0; //37
  int _selectedDisabilityCause = 0; //47;

  bool _selectedViolence1 = false; // 52
  bool _selectedViolence2 = false; //53
  bool _selectedViolence3 = false; //54
  bool _selectedViolence4 = false; //55
  bool _selectedViolence5 = false; //56
  bool _selectedViolence6 = false; //57
  bool _selectedViolence9 = false; //58

  bool _selectedServiceBenefit1 = false; //59
  bool _selectedServiceBenefit2 = false; //60
  bool _selectedServiceBenefit3 = false; //61
  bool _selectedServiceBenefit4 = false; //62
  bool _selectedServiceBenefit5 = false; //63
  bool _selectedServiceBenefit6 = false; //64
  bool _selectedServiceBenefit7 = false; //65
  bool _selectedServiceBenefit8 = false; //66
  bool _selectedServiceBenefit10 = false; //67
  bool _selectedServiceBenefit11 = false; //68
  bool _selectedServiceBenefit9 = false; //69

  String _selectedRootless =  ''; //'(2) No';
  String _selectedHouseOwner = ''; //'(1) Yes';
  String _selectedFamilyDisability = ''; //'(2) No';
  String _selectedClubMember = ''; //'(2) No';
  String _selectedDependant = ''; //'(2) No';
  String _selectedObtainedCertificate = ''; //'(2) No';

  EditSection1DataVM(this._apiSaveOfficePwdData,{busy = false}) : super(busy: busy){

    setFormDataFromApiSaveOfficePwdData();

  }

  final PublishSubject<Section1DataState> _section1DataState =
      PublishSubject<Section1DataState>();

  Stream<Section1DataState> get section1DataState => _section1DataState.stream;

  ApiSaveOfficePwdData get apiSaveOfficePwdData => _apiSaveOfficePwdData;

  int get selectedGenderId => _selectedGenderId;
  set selectedGenderId(int value) {
    _selectedGenderId = value;
    _apiSaveOfficePwdData.genderId = value.toString();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  int get selectedMaritalStatusId => _selectedMaritalStatusId;
  set selectedMaritalStatusId(int value) {
    _selectedMaritalStatusId = value;
    _apiSaveOfficePwdData.maritalId= value.toString();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  int get selectedReligionId => _selectedReligionId;
  set selectedReligionId(int value) {
    _selectedReligionId = value;
    _apiSaveOfficePwdData.religionId= value.toString();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  int get selectedLivingArea => _selectedLivingArea;
  set selectedLivingArea(int value) {
    _selectedLivingArea = value;
    _apiSaveOfficePwdData.livingAreaId= value.toString();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  int get selectedLivingGeo => _selectedLivingGeo;
  set selectedLivingGeo(int value) {
    _selectedLivingGeo = value;
    _apiSaveOfficePwdData.livingGeoId= value.toString();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  int get selectedEducationalStatus  => _selectedEducationalStatus;
  set selectedEducationalStatus(int value) {
    _selectedEducationalStatus = value;
    _apiSaveOfficePwdData.educationalStatusId= value.toString();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  int get selectedDisabilityCause  => _selectedDisabilityCause;
  set selectedDisabilityCause(int value) {
    _selectedDisabilityCause = value;
    _apiSaveOfficePwdData.disabilityCauseId= value.toString();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedViolence1  => _selectedViolence1;
  set selectedViolence1(bool value) {
    _selectedViolence1 = value;
    _apiSaveOfficePwdData.violenceDescriptionIds = getViolenceDescriptionIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedViolence2 => _selectedViolence2;
  set selectedViolence2(bool value) {
    _selectedViolence2 = value;
    _apiSaveOfficePwdData.violenceDescriptionIds = getViolenceDescriptionIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedViolence3 => _selectedViolence3;
  set selectedViolence3(bool value) {
    _selectedViolence3 = value;
    _apiSaveOfficePwdData.violenceDescriptionIds = getViolenceDescriptionIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedViolence4 => _selectedViolence4;
  set selectedViolence4(bool value) {
    _selectedViolence4 = value;
    _apiSaveOfficePwdData.violenceDescriptionIds = getViolenceDescriptionIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedViolence5 => _selectedViolence5;
  set selectedViolence5(bool value) {
    _selectedViolence5 = value;
    _apiSaveOfficePwdData.violenceDescriptionIds = getViolenceDescriptionIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedViolence6 => _selectedViolence6;
  set selectedViolence6(bool value) {
    _selectedViolence6 = value;
    _apiSaveOfficePwdData.violenceDescriptionIds = getViolenceDescriptionIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedViolence9 => _selectedViolence9;
  set selectedViolence9(bool value) {
    _selectedViolence9 = value;
    _apiSaveOfficePwdData.violenceDescriptionIds = getViolenceDescriptionIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit1 => _selectedServiceBenefit1;
  set selectedServiceBenefit1(bool value) {
    _selectedServiceBenefit1 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit2 => _selectedServiceBenefit2;
  set selectedServiceBenefit2(bool value) {
    _selectedServiceBenefit2 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit3 => _selectedServiceBenefit3;
  set selectedServiceBenefit3(bool value) {
    _selectedServiceBenefit3 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit4 => _selectedServiceBenefit4;
  set selectedServiceBenefit4(bool value) {
    _selectedServiceBenefit4 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit5 => _selectedServiceBenefit5;
  set selectedServiceBenefit5(bool value) {
    _selectedServiceBenefit5 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit6 => _selectedServiceBenefit6;
  set selectedServiceBenefit6(bool value) {
    _selectedServiceBenefit6 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit7 => _selectedServiceBenefit7;
  set selectedServiceBenefit7(bool value) {
    _selectedServiceBenefit7 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit8 => _selectedServiceBenefit8;
  set selectedServiceBenefit8(bool value) {
    _selectedServiceBenefit8 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit10 => _selectedServiceBenefit10;
  set selectedServiceBenefit10(bool value) {
    _selectedServiceBenefit10 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit11 => _selectedServiceBenefit11;
  set selectedServiceBenefit11(bool value) {
    _selectedServiceBenefit11 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  bool get selectedServiceBenefit9 => _selectedServiceBenefit9;
  set selectedServiceBenefit9(bool value) {
    _selectedServiceBenefit9 = value;
    _apiSaveOfficePwdData.serviceBenefitIds = getServiceBenefitIds();
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }


  String get selectedRootless  => _selectedRootless;
  set selectedRootless(String value) {
    _selectedRootless = value;
    _apiSaveOfficePwdData.isRootless= value;
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }


  String get selectedHouseOwner  => _selectedHouseOwner;
  set selectedHouseOwner(String value) {
    _selectedHouseOwner = value;
    _apiSaveOfficePwdData.isHouseOwner= value;
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }


  String get selectedFamilyDisability  => _selectedFamilyDisability;
  set selectedFamilyDisability(String value) {
    _selectedFamilyDisability = value;
    _apiSaveOfficePwdData.isFamilyDisability= value;
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }


  String get selectedClubMember  => _selectedClubMember;
  set selectedClubMember(String value) {
    _selectedClubMember = value;
    _apiSaveOfficePwdData.isClubMemeber= value;
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }


  String get selectedDependant => _selectedDependant;
  set selectedDependant(String value) {
    _selectedDependant = value;
    _apiSaveOfficePwdData.isDependent= value;
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }


  String get selectedObtainedCertificate => _selectedObtainedCertificate;
  set selectedObtainedCertificate(String value) {
    _selectedObtainedCertificate = value;
    _apiSaveOfficePwdData.isObtainedCertificate= value;
    _apiSaveOfficePwdData.doneSection1 = true;
    notifyListeners();
  }

  void unFocus(BuildContext context){
    FocusScope.of(context).unfocus();
    FocusScope.of(context).requestFocus(new FocusNode());
  }

  bool submit(S localisation) {

    if(!_apiSaveOfficePwdData.viewOnly!) {

      if (!validate()) {
        return false;
      }

      saveFormDataToApiSaveOfficePwdData();
    }

    _section1DataState.add(Section1DataState(
        isSuccess: true,
        data: Section1()));

    // Add data from the stream to the PublishSubject
    //section1DataState.listen(_section1DataState.sink.add);

    return true;
  }


  void setFormDataFromApiSaveOfficePwdData(){

    //print(_apiSaveOfficePwdData.genderId);

     _selectedGenderId = _apiSaveOfficePwdData.genderId==null?0:int.parse(_apiSaveOfficePwdData.genderId!);
     _selectedMaritalStatusId = _apiSaveOfficePwdData.maritalId==null?0:int.parse(_apiSaveOfficePwdData.maritalId!);
     _selectedReligionId = _apiSaveOfficePwdData.religionId==null?0:int.parse(_apiSaveOfficePwdData.religionId!);
     _selectedLivingArea= _apiSaveOfficePwdData.livingAreaId==null?0:int.parse(_apiSaveOfficePwdData.livingAreaId!);
     _selectedLivingGeo = _apiSaveOfficePwdData.livingGeoId==null?0:int.parse(_apiSaveOfficePwdData.livingGeoId!);
     _selectedEducationalStatus = _apiSaveOfficePwdData.educationalStatusId==null?0:int.parse(_apiSaveOfficePwdData.educationalStatusId!);
     _selectedDisabilityCause = _apiSaveOfficePwdData.disabilityCauseId==null?0:int.parse(_apiSaveOfficePwdData.disabilityCauseId!);

     if(_apiSaveOfficePwdData.violenceDescriptionIds!=null) {
       _apiSaveOfficePwdData.violenceDescriptionIds!.split(',').forEach((v) {
         if (v == '52') {
           _selectedViolence1 = true;
         }
         else if (v == '53') {
           _selectedViolence2 = true;
         }
         else if (v == '54') {
           _selectedViolence3 = true;
         }
         else if (v == '55') {
           _selectedViolence4 = true;
         }
         else if (v == '56') {
           _selectedViolence5 = true;
         }
         else if (v == '57') {
           _selectedViolence6 = true;
         }
         else if (v == '58') {
           _selectedViolence9 = true;
         }
       });
     }

     if(_apiSaveOfficePwdData.serviceBenefitIds!=null) {
       _apiSaveOfficePwdData.serviceBenefitIds!.split(',').forEach((v) {
         print(v);
         if (v == '59') {
           _selectedServiceBenefit1 = true;
         }
         else if (v == '60') {
           _selectedServiceBenefit2 = true;
         }
         else if (v == '61') {
           _selectedServiceBenefit3 = true;
         }
         else if (v == '62') {
           _selectedServiceBenefit4 = true;
         }
         else if (v == '63') {
           _selectedServiceBenefit5 = true;
         }
         else if (v == '64') {
           _selectedServiceBenefit6 = true;
         }
         else if (v == '65') {
           _selectedServiceBenefit7 = true;
         }
         else if (v == '66') {
           _selectedServiceBenefit8 = true;
         }
         else if (v == '67') {
           _selectedServiceBenefit10 = true;
         }
         else if (v == '68') {
           _selectedServiceBenefit11 = true;
         }
         else if (v == '69') {
           _selectedServiceBenefit9 = true;
         }
       });
     }

    _txtReligionBangla.text = _apiSaveOfficePwdData.religionBng??"";
    _txtReligionEnglish.text = _apiSaveOfficePwdData.religionEng??"";
    _txtLivingGeoBangla.text = _apiSaveOfficePwdData.livingGeoBng??"";
    _txtLivingGeoEnglish.text = _apiSaveOfficePwdData.livingGeoEng??"";
    _txtEducationalStatusBangla.text =_apiSaveOfficePwdData.educationalStatusBng??"";
    _txtEducationalStatusEnglish.text =_apiSaveOfficePwdData.educationalStatusEng??"";
    _txtDisabilityCauseBangla.text = _apiSaveOfficePwdData.disabilityCauseBng??"";
    _txtDisabilityCauseEnglish.text = _apiSaveOfficePwdData.disabilityCauseEng??"";
    _txtViolenceDescriptionEnglish.text = _apiSaveOfficePwdData.violenceDescriptionEng??"";
    _txtViolenceDescriptionBangla.text = _apiSaveOfficePwdData.violenceDescriptionBng??"";
    _txtServiceBenefitBangla.text = _apiSaveOfficePwdData.serviceBenefitBng??"";
    _txtServiceBenefitEnglish.text = _apiSaveOfficePwdData.serviceBenefitEng??"";

     _selectedRootless = _apiSaveOfficePwdData.isRootless==null?'':_apiSaveOfficePwdData.isRootless??"";
     _selectedHouseOwner = _apiSaveOfficePwdData.isHouseOwner==null?'':_apiSaveOfficePwdData.isHouseOwner??"";
     _selectedFamilyDisability = _apiSaveOfficePwdData.isFamilyDisability==null?'': _apiSaveOfficePwdData.isFamilyDisability??"";
     _selectedClubMember = _apiSaveOfficePwdData.isClubMemeber==null?'':_apiSaveOfficePwdData.isClubMemeber??"";
     _selectedDependant = _apiSaveOfficePwdData.isDependent==null?'':_apiSaveOfficePwdData.isDependent??"";
     _selectedObtainedCertificate = _apiSaveOfficePwdData.isObtainedCertificate==null?'':_apiSaveOfficePwdData.isObtainedCertificate??"";

  }

  void saveFormDataToApiSaveOfficePwdData() {

    _apiSaveOfficePwdData.genderId = selectedGenderId.toString();
    _apiSaveOfficePwdData.maritalId= selectedMaritalStatusId.toString();
    _apiSaveOfficePwdData.religionId= selectedReligionId.toString();
    _apiSaveOfficePwdData.religionBng= txtReligionBangla.text.toString();
    _apiSaveOfficePwdData.religionEng= txtReligionEnglish.text.toString();
    _apiSaveOfficePwdData.livingAreaId= selectedLivingArea.toString();
    _apiSaveOfficePwdData.livingGeoId= selectedLivingGeo.toString();
    _apiSaveOfficePwdData.livingGeoBng=txtLivingGeoBangla.text.toString();
    _apiSaveOfficePwdData.livingGeoEng= txtLivingGeoEnglish.text.toString();
    _apiSaveOfficePwdData.educationalStatusId= selectedEducationalStatus.toString();
    _apiSaveOfficePwdData.educationalStatusBng=txtEducationalStatusBangla.text.toString();
    _apiSaveOfficePwdData.educationalStatusEng= txtEducationalStatusEnglish.text.toString();
    _apiSaveOfficePwdData.disabilityCauseId= selectedDisabilityCause.toString();
    _apiSaveOfficePwdData.disabilityCauseBng= txtDisabilityCauseBangla.text.toString();
    _apiSaveOfficePwdData.disabilityCauseEng= txtDisabilityCauseEnglish.text.toString();
    _apiSaveOfficePwdData.violenceDescriptionIds= getViolenceDescriptionIds();
    _apiSaveOfficePwdData.violenceDescriptionEng= txtViolenceDescriptionEnglish.text.toString();
    _apiSaveOfficePwdData.violenceDescriptionBng= txtViolenceDescriptionBangla.text.toString();
    _apiSaveOfficePwdData.serviceBenefitIds= getServiceBenefitIds();
    _apiSaveOfficePwdData.serviceBenefitBng= txtServiceBenefitBangla.text.toString();
    _apiSaveOfficePwdData.serviceBenefitEng= txtServiceBenefitEnglish.text.toString();
    _apiSaveOfficePwdData.isRootless= selectedRootless;
    _apiSaveOfficePwdData.isHouseOwner= selectedHouseOwner;
    _apiSaveOfficePwdData.isFamilyDisability= selectedFamilyDisability;
    _apiSaveOfficePwdData.isClubMemeber= selectedClubMember;
    _apiSaveOfficePwdData.isDependent= selectedDependant;
    _apiSaveOfficePwdData.isObtainedCertificate= selectedObtainedCertificate;

    _apiSaveOfficePwdData.doneSection1 = true;

  }

  String getViolenceDescriptionIds(){

    List<String> selectedViolenceIds = [];

    if(selectedViolence1){
      selectedViolenceIds.add('52');
    }else{
      if(selectedViolence2) {
        selectedViolenceIds.add('53');
      }
      if(selectedViolence3) {
        selectedViolenceIds.add('54');
      }
      if(selectedViolence4) {
        selectedViolenceIds.add('55');
      }
      if(selectedViolence5) {
        selectedViolenceIds.add('56');
      }
      if(selectedViolence6) {
        selectedViolenceIds.add('57');
      }
      if(selectedViolence9) {
        selectedViolenceIds.add('58');
      }
    }

    return DataFormat.arrayToString(selectedViolenceIds);

  }

  String getServiceBenefitIds(){
    List<String> selectedServiceBenefitIds = [];
    if(selectedServiceBenefit1){
      selectedServiceBenefitIds.add('59');
    }else{
      if(selectedServiceBenefit2){
        selectedServiceBenefitIds.add('60');
      }
      if(selectedServiceBenefit3){
        selectedServiceBenefitIds.add('61');
      }
      if(selectedServiceBenefit4){
        selectedServiceBenefitIds.add('62');
      }
      if(selectedServiceBenefit5){
        selectedServiceBenefitIds.add('63');
      }
      if(selectedServiceBenefit6){
        selectedServiceBenefitIds.add('64');
      }
      if(selectedServiceBenefit7){
        selectedServiceBenefitIds.add('65');
      }
      if(selectedServiceBenefit8){
        selectedServiceBenefitIds.add('66');
      }
      if(selectedServiceBenefit10){
        selectedServiceBenefitIds.add('67');
      }
      if(selectedServiceBenefit11){
        selectedServiceBenefitIds.add('68');
      }
      if(selectedServiceBenefit9){
        selectedServiceBenefitIds.add('69');
      }
    }

    return DataFormat.arrayToString(selectedServiceBenefitIds);
  }

  bool validate (){

    if (selectedGenderId == 0) {
      _section1DataState.sink
          .add(Section1DataState(message: 'Select - ৩. লিঙ্গ'));
      return false;
    }

    if (selectedMaritalStatusId == 0) {
      _section1DataState.sink
          .add(Section1DataState(message: 'Select - ৪. বৈবাহিক অবস্থা'));
      return false;
    }

    if (selectedReligionId == 0) {
      _section1DataState.sink
          .add(Section1DataState(message: 'Select - ৫. ধর্ম'));
      return false;
    }

    if (selectedLivingArea == 0) {
      _section1DataState.sink
          .add(Section1DataState(message: 'Select - ৬. আবাসস্থলের অবস্থান (এলাকা)'));
      return false;
    }

    if (selectedLivingGeo == 0) {
      _section1DataState.sink
          .add(Section1DataState(message: 'Select - ৭. আবাসস্থলের অবস্থান (ভৌগোলিক)'));
      return false;
    }

    if (selectedEducationalStatus == 0) {
      _section1DataState.sink
          .add(Section1DataState(message: 'Select - ৮. শিক্ষাগত অবস্থা (স্তরভিত্তিক সমমান প্রযোজ্য)'));
      return false;
    }

    if (selectedDisabilityCause == 0) {
      _section1DataState.sink
          .add(Section1DataState(message: 'Select - ৯. প্রতিবন্ধিতার কারণ'));
      return false;
    }

    if (!selectedViolence1 && !selectedViolence2 && !selectedViolence3 && !selectedViolence4 &&!selectedViolence5
        && !selectedViolence6 && !selectedViolence9) {
      _section1DataState.sink
          .add(Section1DataState(message: 'Select - ১০. নির্যাতনের বিবরণ (প্রযোজ্যক্ষেত্রে উত্তর একাধিক হতে পারে) '));
      return false;
    }

    if(!selectedServiceBenefit1 && !selectedServiceBenefit2 && !selectedServiceBenefit3 && !selectedServiceBenefit4
        && !selectedServiceBenefit5 && !selectedServiceBenefit6 && !selectedServiceBenefit7 && !selectedServiceBenefit8
        && !selectedServiceBenefit9 && !selectedServiceBenefit10 && !selectedServiceBenefit11){
      _section1DataState.sink.add(
          Section1DataState(message: 'Select - ১১. সরকারি/বেসরকারি সেবা বা সুবিধাপ্রাপ্তির বিবরণ (প্রযোজ্যক্ষেত্রে উত্তর একাধিক হতে পারে)'));
      return false;
    }

    if(selectedRootless==''){
      _section1DataState.sink.add(
          Section1DataState(message: 'Select - ১২. ছিন্নমূল/ভাসমান কি? (উত্তর ‘হ্যাঁ’ হলে ১৩ নম্বর প্রশ্ন প্রযোজ্য নয়)'));
      return false;
    }

    if(selectedFamilyDisability==''){
      _section1DataState.sink.add(
          Section1DataState(message: 'Select - ১৪. বংশে আর কোনো প্রতিবন্ধীব্যক্তি আছে কি?'));
      return false;
    }

    if(selectedClubMember==''){
      _section1DataState.sink.add(
          Section1DataState(message: 'Select - ১৫. কোনো সমিতি/সামাজিক সংগঠন/ প্রতিবন্ধী সংগঠনের সদস্য কি?'));
      return false;
    }

    if(selectedDependant==''){
      _section1DataState.sink.add(
          Section1DataState(message: 'Select - ১৬. অন্যের ওপর নির্ভরশীল কি?'));
      return false;
    }

    if(selectedObtainedCertificate==''){
      _section1DataState.sink.add(
          Section1DataState(message: 'Select - ১৭. সমাজসেবা অধিদপ্তরের প্রতিবন্ধীসনদ পেয়েছে কি?'));
      return false;
    }

    return true;
  }

  @override
  void dispose() {

    _section1DataState.close();
    super.dispose();
  }

}
