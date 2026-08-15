import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/state/doctor_verify_pwd_data_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/generated/l10n.dart';


class DoctorVerifyFormSection1VM extends BaseVM {

  final ApiSaveOfficePwdData _apiSaveOfficePwdData;
  final PwdData _pwdData;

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

  /*int _selectedGenderId = 12;
  int _selectedMaritalStatusId = 15;
  int _selectedReligionId = 22;
  int _selectedLivingArea = 27;
  int _selectedLivingGeo = 30;
  int _selectedEducationalStatus = 37;
  int _selectedDisabilityCause = 47;
   */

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

  DoctorVerifyFormSection1VM(this._apiSaveOfficePwdData, this._pwdData,{busy = false}) : super(busy: busy){

    if(_pwdData.violenceDescriptionIds!=null) {
      _pwdData.violenceDescriptionIds!.split(',').forEach((v) {
        //print(v);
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

    if(_pwdData.serviceBenefitIds!=null) {
      _pwdData.serviceBenefitIds!.split(',').forEach((v) {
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

    print('${_pwdData.religionId}');
    print('${_pwdData.religionEng}');

    _txtReligionBangla.text = _pwdData.religionBng??'';
    _txtReligionEnglish.text = _pwdData.religionEng??'';
    _txtLivingGeoBangla.text = _pwdData.livingGeoBng??'';
    _txtLivingGeoEnglish.text = _pwdData.livingGeoEng??'';
    _txtEducationalStatusBangla.text =_pwdData.educationalStatusBng??'';
    _txtEducationalStatusEnglish.text =_pwdData.educationalStatusEng??'';
    _txtDisabilityCauseBangla.text = _pwdData.disabilityCauseBng??'';
    _txtDisabilityCauseEnglish.text = _pwdData.disabilityCauseEng??'';
    _txtViolenceDescriptionEnglish.text = _pwdData.violenceDescriptionEng??'';
    _txtViolenceDescriptionBangla.text = _pwdData.violenceDescriptionBng??'';
    _txtServiceBenefitBangla.text = _pwdData.serviceBenefitBng??'';
    _txtServiceBenefitEnglish.text = _pwdData.serviceBenefitEng??'';

    _selectedRootless = _pwdData.isRootless??'';
    _selectedHouseOwner = _pwdData.isHouseOwner??'';
    _selectedFamilyDisability = _pwdData.isFamilyDisability??'';
    _selectedClubMember = _pwdData.isClubMemeber??'';
    _selectedDependant = _pwdData.isDependent??'';
    _selectedObtainedCertificate = _pwdData.isObtainedCertificate??'';

  }


  PwdData get pwdData => _pwdData;

  final PublishSubject<DoctorVerifyPWDDataState> _section1DataState =
      PublishSubject<DoctorVerifyPWDDataState>();

  Stream<DoctorVerifyPWDDataState> get section1DataState => _section1DataState.stream;

 /* int get selectedGenderId => _selectedGenderId;
  set selectedGenderId(int value) {
    _selectedGenderId = value;
    notifyListeners();
  }

  int get selectedMaritalStatusId => _selectedMaritalStatusId;
  set selectedMaritalStatusId(int value) {
    _selectedMaritalStatusId = value;
    notifyListeners();
  }

  int get selectedReligionId => _selectedReligionId;
  set selectedReligionId(int value) {
    _selectedReligionId = value;
    notifyListeners();
  }

  int get selectedLivingArea => _selectedLivingArea;
  set selectedLivingArea(int value) {
    _selectedLivingArea = value;
    notifyListeners();
  }

  int get selectedLivingGeo => _selectedLivingGeo;
  set selectedLivingGeo(int value) {
    _selectedLivingGeo = value;
    notifyListeners();
  }

  int get selectedEducationalStatus  => _selectedEducationalStatus;
  set selectedEducationalStatus(int value) {
    _selectedEducationalStatus = value;
    notifyListeners();
  }

  int get selectedDisabilityCause  => _selectedDisabilityCause;
  set selectedDisabilityCause(int value) {
    _selectedDisabilityCause = value;
    notifyListeners();
  }

  */

  bool get selectedViolence1  => _selectedViolence1;
  set selectedViolence1(bool value) {
    _selectedViolence1 = value;
    notifyListeners();
  }

  bool get selectedViolence2 => _selectedViolence2;
  set selectedViolence2(bool value) {
    _selectedViolence2 = value;
    notifyListeners();
  }

  bool get selectedViolence3 => _selectedViolence3;
  set selectedViolence3(bool value) {
    _selectedViolence3 = value;
    notifyListeners();
  }

  bool get selectedViolence4 => _selectedViolence4;
  set selectedViolence4(bool value) {
    _selectedViolence4 = value;
    notifyListeners();
  }

  bool get selectedViolence5 => _selectedViolence5;
  set selectedViolence5(bool value) {
    _selectedViolence5 = value;
    notifyListeners();
  }

  bool get selectedViolence6 => _selectedViolence6;
  set selectedViolence6(bool value) {
    _selectedViolence6 = value;
    notifyListeners();
  }

  bool get selectedViolence9 => _selectedViolence9;
  set selectedViolence9(bool value) {
    _selectedViolence9 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit1 => _selectedServiceBenefit1;
  set selectedServiceBenefit1(bool value) {
    _selectedServiceBenefit1 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit2 => _selectedServiceBenefit2;
  set selectedServiceBenefit2(bool value) {
    _selectedServiceBenefit2 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit3 => _selectedServiceBenefit3;
  set selectedServiceBenefit3(bool value) {
    _selectedServiceBenefit3 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit4 => _selectedServiceBenefit4;
  set selectedServiceBenefit4(bool value) {
    _selectedServiceBenefit4 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit5 => _selectedServiceBenefit5;
  set selectedServiceBenefit5(bool value) {
    _selectedServiceBenefit5 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit6 => _selectedServiceBenefit6;
  set selectedServiceBenefit6(bool value) {
    _selectedServiceBenefit6 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit7 => _selectedServiceBenefit7;
  set selectedServiceBenefit7(bool value) {
    _selectedServiceBenefit7 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit8 => _selectedServiceBenefit8;
  set selectedServiceBenefit8(bool value) {
    _selectedServiceBenefit8 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit10 => _selectedServiceBenefit10;
  set selectedServiceBenefit10(bool value) {
    _selectedServiceBenefit10 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit11 => _selectedServiceBenefit11;
  set selectedServiceBenefit11(bool value) {
    _selectedServiceBenefit11 = value;
    notifyListeners();
  }

  bool get selectedServiceBenefit9 => _selectedServiceBenefit9;
  set selectedServiceBenefit9(bool value) {
    _selectedServiceBenefit9 = value;
    notifyListeners();
  }

  String _selectedRootless = '(2) No';
  String get selectedRootless  => _selectedRootless;
  set selectedRootless(String value) {
    _selectedRootless = value;
    notifyListeners();
  }

  String _selectedHouseOwner = '(1) Yes';
  String get selectedHouseOwner  => _selectedHouseOwner;
  set selectedHouseOwner(String value) {
    _selectedHouseOwner = value;
    notifyListeners();
  }

  String _selectedFamilyDisability = '(2) No';
  String get selectedFamilyDisability  => _selectedFamilyDisability;
  set selectedFamilyDisability(String value) {
    _selectedFamilyDisability = value;
    notifyListeners();
  }

  String _selectedClubMember = '(2) No';
  String get selectedClubMember  => _selectedClubMember;
  set selectedClubMember(String value) {
    _selectedClubMember = value;
    notifyListeners();
  }

  String _selectedDependant = '(2) No';
  String get selectedDependant => _selectedDependant;
  set selectedDependant(String value) {
    _selectedDependant = value;
    notifyListeners();
  }

  String _selectedObtainedCertificate = '(2) No';
  String get selectedObtainedCertificate => _selectedObtainedCertificate;
  set selectedObtainedCertificate(String value) {
    _selectedObtainedCertificate = value;
    notifyListeners();
  }

  bool submit(S localisation) {

    print(' section 1 vm');
    _section1DataState.add(DoctorVerifyPWDDataState(
        isSuccess: true,
        data:pwdData));

    // Add data from the stream to the PublishSubject
   // section1DataState.listen(_section1DataState.sink.add);
    return true;
  }

}
