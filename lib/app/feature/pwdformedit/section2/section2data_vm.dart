import 'package:dis_mobile/app/helpers/format_data.dart';
import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:dis_mobile/app/model/section2.dart';
import 'package:dis_mobile/data/state/section2data_state.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';

class EditSection2DataVM extends BaseVM {

  final ApiSaveOfficePwdData _apiSaveOfficePwdData;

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

  int _selectedAnnualIncome = 0; //86;

  TextEditingController get txtProfessionBangla => _txtProfessionBangla; //86;
  TextEditingController get txtProfessionEnglish => _txtProfessionEnglish;

  EditSection2DataVM(this._apiSaveOfficePwdData,{busy = false}) : super(busy: busy){

    setFormDataFromApiSaveOfficePwdData();

  }

  final PublishSubject<Section2DataState> _ktpAddressState =
      PublishSubject<Section2DataState>();

  Stream<Section2DataState> get ktpAddressState => _ktpAddressState.stream;


  ApiSaveOfficePwdData get apiSaveOfficePwdData => _apiSaveOfficePwdData;

  bool get selectedProfessionNoNeed => _selectedProfessionNoNeed;
  set selectedProfessionNoNeed(bool value) {
    _selectedProfessionNoNeed = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionAgriculture => _selectedProfessionAgriculture;
  set selectedProfessionAgriculture(bool value) {
    _selectedProfessionAgriculture = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionBusiness => _selectedProfessionBusiness;
  set selectedProfessionBusiness(bool value) {
    _selectedProfessionBusiness = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionGovernmentJob => _selectedProfessionGovernmentJob;
  set selectedProfessionGovernmentJob(bool value) {
    _selectedProfessionGovernmentJob = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionPrivateJob => _selectedProfessionPrivateJob;
  set selectedProfessionPrivateJob(bool value) {
    _selectedProfessionPrivateJob = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionTeaching  => _selectedProfessionTeaching;
  set selectedProfessionTeaching(bool value) {
    _selectedProfessionTeaching = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionTreatment  => _selectedProfessionTreatment;
  set selectedProfessionTreatment(bool value) {
    _selectedProfessionTreatment = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionEngineering  => _selectedProfessionEngineering;
  set selectedProfessionEngineering(bool value) {
    _selectedProfessionEngineering = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionLaw  => _selectedProfessionLaw;
  set selectedProfessionLaw(bool value) {
    _selectedProfessionLaw = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionHousework  => _selectedProfessionHousework;
  set selectedProfessionHousework(bool value) {
    _selectedProfessionHousework = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionDayLaborer  => _selectedProfessionDayLaborer;
  set selectedProfessionDayLaborer(bool value) {
    _selectedProfessionDayLaborer = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionBegging  => _selectedProfessionBegging;
  set selectedProfessionBegging(bool value) {
    _selectedProfessionBegging = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionArtist  => _selectedProfessionArtist;
  set selectedProfessionArtist(bool value) {
    _selectedProfessionArtist = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionUnemployed  => _selectedProfessionUnemployed;
  set selectedProfessionUnemployed(bool value) {
    _selectedProfessionUnemployed = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionEducation => _selectedProfessionEducation;
  set selectedProfessionEducation(bool value) {
    _selectedProfessionEducation = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  bool get selectedProfessionOther => _selectedProfessionOther;
  set selectedProfessionOther(bool value) {
    _selectedProfessionOther = value;
    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  int get selectedAnnualIncome => _selectedAnnualIncome;
  set selectedAnnualIncome(int value) {
    _selectedAnnualIncome = value;
    _apiSaveOfficePwdData.yearlyIncomeID = '$value';
    _apiSaveOfficePwdData.doneSection2 = true;
    notifyListeners();
  }

  void unFocus(BuildContext context){
    FocusScope.of(context).unfocus();
    FocusScope.of(context).requestFocus(new FocusNode());
  }

  bool submit( S localisation) {

    if(!_apiSaveOfficePwdData.viewOnly!) {

      if (!validate()) {
        return false;
      }

      saveFormDataToApiSaveOfficePwdData();
    }

    _ktpAddressState.add(Section2DataState(
        isSuccess: true,
        data: Section2(
           )));

    return true;
  }


  void setProfessionIds(String v){

    if (v == '70') {
      _selectedProfessionNoNeed = true;
    }
    else if (v == '71') {
      _selectedProfessionAgriculture = true;
    }
    else if (v == '72') {
      _selectedProfessionBusiness = true;
    }
    else if (v == '73') {
      _selectedProfessionGovernmentJob = true;
    }
    else if (v == '74') {
      _selectedProfessionPrivateJob = true;
    }
    else if (v == '75') {
      _selectedProfessionTeaching = true;
    }
    else if (v == '76') {
      _selectedProfessionTreatment = true;
    }
    else if (v == '77') {
      _selectedProfessionEngineering = true;
    }
    else if (v == '78') {
      _selectedProfessionLaw = true;
    }
    else if (v == '79') {
      _selectedProfessionHousework = true;
    }
    else if (v == '80') {
      _selectedProfessionDayLaborer = true;
    }
    else if (v == '81') {
      _selectedProfessionBegging = true;
    }
    else if (v == '82') {
      _selectedProfessionArtist = true;
    }
    else if (v == '83') {
      _selectedProfessionUnemployed = true;
    }
    else if (v == '84') {
      _selectedProfessionEducation = true;
    }
    else if (v == '85') {
      _selectedProfessionOther = true;
    }
  }

  String getProfessionIds(){

    List<String> selectedProfessionIds = [];

    if(selectedProfessionNoNeed){
      selectedProfessionIds.add('70');
    }else{
      if(selectedProfessionAgriculture) {
        selectedProfessionIds.add('71');
      }
      if(selectedProfessionBusiness) {
        selectedProfessionIds.add('72');
      }
      if(selectedProfessionGovernmentJob) {
        selectedProfessionIds.add('73');
      }
      if(selectedProfessionPrivateJob) {
        selectedProfessionIds.add('74');
      }
      if(selectedProfessionTeaching) {
        selectedProfessionIds.add('75');
      }
      if(selectedProfessionTreatment) {
        selectedProfessionIds.add('76');
      }
      if(selectedProfessionEngineering) {
        selectedProfessionIds.add('77');
      }
      if(selectedProfessionLaw) {
        selectedProfessionIds.add('78');
      }
      if(selectedProfessionHousework) {
        selectedProfessionIds.add('79');
      }
      if(selectedProfessionDayLaborer) {
        selectedProfessionIds.add('80');
      }
      if(selectedProfessionBegging) {
        selectedProfessionIds.add('81');
      }
      if(_selectedProfessionArtist) {
        selectedProfessionIds.add('82');
      }
      if(selectedProfessionUnemployed) {
        selectedProfessionIds.add('83');
      }
      if(selectedProfessionEducation) {
        selectedProfessionIds.add('84');
      }
      if(selectedProfessionOther) {
        selectedProfessionIds.add('85');
      }
    }

    return DataFormat.arrayToString(selectedProfessionIds);
  }

  void setFormDataFromApiSaveOfficePwdData() {

    if(_apiSaveOfficePwdData.professionIds!=null) {

      var data = _apiSaveOfficePwdData.professionIds!.split(',');

      if(data.length > 1) {
        data.forEach((v) => setProfessionIds(v));
      }else{
        setProfessionIds(_apiSaveOfficePwdData.professionIds??'');
      }

    }

    _txtProfessionBangla.text = _apiSaveOfficePwdData.professionBng??"";
    _txtProfessionEnglish.text = _apiSaveOfficePwdData.professionEng??'';

    _selectedAnnualIncome = _apiSaveOfficePwdData.yearlyIncomeID==null?0:int.parse(_apiSaveOfficePwdData.yearlyIncomeID!);

  }

  void saveFormDataToApiSaveOfficePwdData() {

    _apiSaveOfficePwdData.professionIds = getProfessionIds();
    _apiSaveOfficePwdData.professionBng=_txtProfessionBangla.text.toString();
    _apiSaveOfficePwdData.professionEng=_txtProfessionBangla.text.toString();
    _apiSaveOfficePwdData.yearlyIncomeID='$selectedAnnualIncome';
    _apiSaveOfficePwdData.doneSection2 = true;

  }

  bool validate () {

    if(!_selectedProfessionNoNeed && !_selectedProfessionAgriculture && !_selectedProfessionBusiness && !_selectedProfessionGovernmentJob
        && !_selectedProfessionPrivateJob && !_selectedProfessionTeaching && !_selectedProfessionTreatment && !_selectedProfessionEngineering
        && !_selectedProfessionLaw&& !_selectedProfessionHousework&& !selectedProfessionDayLaborer && !_selectedProfessionBegging
        && !selectedProfessionArtist&& !_selectedProfessionUnemployed&& !_selectedProfessionEducation&& !_selectedProfessionOther){
      _ktpAddressState.add(
          Section2DataState(message: 'Select - ১৮. পেশা/বৃত্তি/জীবিকা '));
      return false;
    }

    if(_selectedAnnualIncome == 0){
      _ktpAddressState.add(
          Section2DataState(message: 'Select - ১৯. বার্ষিক আয় '));
      return false;
    }

    if(_selectedProfessionOther && txtProfessionEnglish.text.toString().isEmpty){
      _ktpAddressState.add(
          Section2DataState(message: 'Empty English Text - ১৮. পেশা/বৃত্তি/জীবিকা '));
      return false;
    }

    if(_selectedProfessionOther && txtProfessionBangla.text.toString().isEmpty ){
      _ktpAddressState.add(
          Section2DataState(message: 'Empty Bangla Text - ১৮. পেশা/বৃত্তি/জীবিকা '));
      return false;
    }

    return true;
  }


}
