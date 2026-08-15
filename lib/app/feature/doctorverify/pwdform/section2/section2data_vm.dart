import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/state/doctor_verify_pwd_data_state.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';

class DoctorVerifyFormSection2VM extends BaseVM {

  final ApiSaveOfficePwdData _apiSaveOfficePwdData;
  final PwdData _pwdData;

  final TextEditingController _txtProfessionBangla = TextEditingController();
  final TextEditingController _txtProfessionEnglish = TextEditingController();

  bool _selectedProfessionNoNeed = false; //70
  bool _selectedProfessionAgriculture = false; //71
  bool _selectedProfessionBusiness = false; //72
  bool _selectedProfessionGovernmentJob = false;//73
  bool _selectedProfessionPrivateJob = false;//74
  bool _selectedProfessionTeaching = false;//75
  bool _selectedProfessionTreatment = false;//76
  bool _selectedProfessionEngineering = false; //77
  bool _selectedProfessionLaw = false; //78
  bool _selectedProfessionHousework= false;//79
  bool _selectedProfessionDayLaborer = false;//80
  bool _selectedProfessionBegging = false;//81
  bool _selectedProfessionArtist = false;//82
  bool _selectedProfessionUnemployed = false;//83
  bool _selectedProfessionEducation = false;//84
  bool _selectedProfessionOther = false;//85

  int _selectedAnnualIncome = 86;

  TextEditingController get txtProfessionBangla => _txtProfessionBangla;
  TextEditingController get txtProfessionEnglish => _txtProfessionEnglish;

  DoctorVerifyFormSection2VM(this._apiSaveOfficePwdData,this._pwdData,{busy = false}) : super(busy: busy){

    _pwdData.professionIds!.split(',').forEach((v){
      if(v=='70'){_selectedProfessionNoNeed=true;}
      else if(v=='71'){_selectedProfessionAgriculture=true;}
      else if(v=='72'){_selectedProfessionBusiness=true;}
      else if(v=='73'){_selectedProfessionGovernmentJob=true;}
      else if(v=='74'){_selectedProfessionPrivateJob=true;}
      else if(v=='75'){_selectedProfessionTeaching=true;}
      else if(v=='76'){_selectedProfessionTreatment=true;}
      else if(v=='77'){_selectedProfessionEngineering=true;}
      else if(v=='78'){_selectedProfessionLaw=true;}
      else if(v=='79'){_selectedProfessionHousework=true;}
      else if(v=='80'){_selectedProfessionDayLaborer=true;}
      else if(v=='81'){_selectedProfessionBegging=true;}
      else if(v=='82'){_selectedProfessionArtist=true;}
      else if(v=='83'){_selectedProfessionUnemployed=true;}
      else if(v=='84'){_selectedProfessionEducation=true;}
      else if(v=='85'){_selectedProfessionOther=true;}

    });

    _txtProfessionBangla.text = _pwdData.professionBng??"";
    _txtProfessionEnglish.text = _pwdData.professionEng??"";

    _selectedAnnualIncome = int.parse(_pwdData.yearlyIncomeID??"");

  }

  final PublishSubject<DoctorVerifyPWDDataState> _section2DataState =
      PublishSubject<DoctorVerifyPWDDataState>();

  Stream<DoctorVerifyPWDDataState> get section2DataState => _section2DataState.stream;

  bool get selectedProfessionNoNeed => _selectedProfessionNoNeed;
  set selectedProfessionNoNeed(bool value) {
    _selectedProfessionNoNeed = value;
    notifyListeners();
  }

  bool get selectedProfessionAgriculture => _selectedProfessionAgriculture;
  set selectedProfessionAgriculture(bool value) {
    _selectedProfessionAgriculture = value;
    notifyListeners();
  }

  bool get selectedProfessionBusiness => _selectedProfessionBusiness;
  set selectedProfessionBusiness(bool value) {
    _selectedProfessionBusiness = value;
    notifyListeners();
  }

  bool get selectedProfessionGovernmentJob => _selectedProfessionGovernmentJob;
  set selectedProfessionGovernmentJob(bool value) {
    _selectedProfessionGovernmentJob = value;
    notifyListeners();
  }

  bool get selectedProfessionPrivateJob => _selectedProfessionPrivateJob;
  set selectedProfessionPrivateJob(bool value) {
    _selectedProfessionPrivateJob = value;
    notifyListeners();
  }

  bool get selectedProfessionTeaching  => _selectedProfessionTeaching;
  set selectedProfessionTeaching(bool value) {
    _selectedProfessionTeaching = value;
    notifyListeners();
  }

  bool get selectedProfessionTreatment  => _selectedProfessionTreatment;
  set selectedProfessionTreatment(bool value) {
    _selectedProfessionTreatment = value;
    notifyListeners();
  }

  bool get selectedProfessionEngineering  => _selectedProfessionEngineering;
  set selectedProfessionEngineering(bool value) {
    _selectedProfessionEngineering = value;
    notifyListeners();
  }

  bool get selectedProfessionLaw  => _selectedProfessionLaw;
  set selectedProfessionLaw(bool value) {
    _selectedProfessionLaw = value;
    notifyListeners();
  }

  bool get selectedProfessionHousework  => _selectedProfessionHousework;
  set selectedProfessionHousework(bool value) {
    _selectedProfessionHousework = value;
    notifyListeners();
  }

  bool get selectedProfessionDayLaborer  => _selectedProfessionDayLaborer;
  set selectedProfessionDayLaborer(bool value) {
    _selectedProfessionDayLaborer = value;
    notifyListeners();
  }

  bool get selectedProfessionBegging  => _selectedProfessionBegging;
  set selectedProfessionBegging(bool value) {
    _selectedProfessionBegging = value;
    notifyListeners();
  }

  bool get selectedProfessionArtist  => _selectedProfessionArtist;
  set selectedProfessionArtist(bool value) {
    _selectedProfessionArtist = value;
    notifyListeners();
  }

  bool get selectedProfessionUnemployed  => _selectedProfessionUnemployed;
  set selectedProfessionUnemployed(bool value) {
    _selectedProfessionUnemployed = value;
    notifyListeners();
  }

  bool get selectedProfessionEducation => _selectedProfessionEducation;
  set selectedProfessionEducation(bool value) {
    _selectedProfessionEducation = value;
    notifyListeners();
  }

  bool get selectedProfessionOther => _selectedProfessionOther;
  set selectedProfessionOther(bool value) {
    _selectedProfessionOther = value;
    notifyListeners();
  }

  int get selectedAnnualIncome => _selectedAnnualIncome;
  set selectedAnnualIncome(int value) {
    _selectedAnnualIncome = value;
    notifyListeners();
  }

  bool submit( S localisation) {
    _section2DataState.add(DoctorVerifyPWDDataState(
        isSuccess: true,
        data:_pwdData));
    return true;
  }


}
