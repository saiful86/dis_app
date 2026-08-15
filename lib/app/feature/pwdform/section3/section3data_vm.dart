import 'package:flutter/material.dart';
import 'package:dis_mobile/app/helpers/connectivity.dart';
import 'package:dis_mobile/app/helpers/datetimehelper.dart';
import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/app/model/api_save_office_pwd_data.dart';
import 'package:dis_mobile/app/model/section3.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/network/request/save_pwd_data_request.dart';
import 'package:dis_mobile/data/state/section3data_state.dart';
import 'package:dis_mobile/domain/usecase/save_office_pwd_data.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
import 'dart:developer' as developer;
import 'dart:io';
import "package:async/async.dart";
import 'package:path/path.dart';
import 'package:http/http.dart' as http;
import '../../../constants/app_theme.dart';

class Section3DataVM extends BaseVM {

  final ApiSaveOfficePwdData _apiSaveOfficePwdData;
  final SaveOfficePWDFormUseCase _saveOfficePWDFormUseCase;

  String _selectedEyeProblem = ''; //'(1) Yes';
  String _selectedEyeProblemWithGlass =''; //'(1) Yes';
  String _selectedEyeProblemWithDayNight = ''; //'(1) Yes';
  String _selectedEarProblem = ''; //'(1) Yes';
  String _selectedHaringAIDProblem = ''; //'(1) Yes';
  String _selectedWalkProblem = ''; //'(1) Yes';
  String _selectedDifficultyInDressing = ''; //'(1) Yes';
  String _selectedInertiaIsPrevented = ''; //'(1) Yes';
  String _selectedLearningProblem = ''; //'(1) Yes';
  String _selectedWalkingSettingProblem = ''; //'(1) Yes';
  String _selectedGettingNotExistenceSoundProblem = ''; //'(1) Yes';
  String _selectedUnknownFear = ''; //'(1) Yes';
  String _selectedSoundUnderstandingProblem = ''; //'(1) Yes';
  String _selectedFearWithFace = ''; //'(1) Yes';
  String _selectedProblemLetUnderstandToOther = ''; //'(1) Yes';
  String _selectedEyeContactProblem = ''; //'(1) Yes';
  String _selectedTendencyToBeAlone = ''; //'(1) Yes';
  String _selectedImagingGamingProblem = ''; //'(1) Yes';
  String _selectedGetsAngryProblem = ''; //'(1) Yes';
  String _selectedUrinationProblem = ''; //'(1) Yes';
  String _selectedSpeaksRepeatedlyProblem = ''; //'(1) Yes';
  String _selectedSpeaksSleepingProblem = ''; //'(1) Yes';
  String _selectedHurtYourselfOrOthersProblem = ''; //'(1) Yes';
  String _selectedMakesLaughAndCryAloneProblem = ''; //'(1) Yes';
  String _selectedRepetitiveBehaviorProblem = ''; //'(1) Yes';
  String _selectedEpilepsyProblem = ''; // '(1) Yes';

  User? user;

  String? _imagePath;

  Section3DataVM(this._saveOfficePWDFormUseCase,this._apiSaveOfficePwdData, {busy = false}) : super(busy: busy){
      if(_apiSaveOfficePwdData.doneSection3!){
        setFormDataFromApiSaveOfficePwdData();
      }
  }

  String get imagePath => _imagePath??'';

  set imagePath(String value) {
    _imagePath = value;
    _apiSaveOfficePwdData.signatureFilePath = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  @override
  void initState() {

    UserPreferences preferences = new UserPreferences();
    preferences.getUser().then((user){
      this.user = user;
    });

    super.initState();
  }

  final PublishSubject<Section3DataState> _ktpAddressState = PublishSubject<Section3DataState>();

  Stream<Section3DataState> get ktpAddressState => _ktpAddressState.stream;

  String get selectedEyeProblem => _selectedEyeProblem;
  set selectedEyeProblem(String value) {
    _selectedEyeProblem = value;
    _apiSaveOfficePwdData.isdifficultToSee = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedEyeProblemWithGlass => _selectedEyeProblemWithGlass;
  set selectedEyeProblemWithGlass(String value) {
    _selectedEyeProblemWithGlass = value;
    _apiSaveOfficePwdData.isWearingSpectacles= value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedEyeProblemWithDayNight => _selectedEyeProblemWithDayNight;
  set selectedEyeProblemWithDayNight(String value) {
    _selectedEyeProblemWithDayNight = value;
    _apiSaveOfficePwdData.isdifficultToSeeDayorNight = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedEarProblem => _selectedEarProblem;
  set selectedEarProblem(String value) {
    _selectedEarProblem = value;
    _apiSaveOfficePwdData.isdifficultToHear = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedHaringAIDProblem => _selectedHaringAIDProblem;
  set selectedHaringAIDProblem(String value) {
    _selectedHaringAIDProblem = value;
    _apiSaveOfficePwdData.isHearingAid = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedWalkProblem => _selectedWalkProblem;
  set selectedWalkProblem(String value) {
    _selectedWalkProblem = value;
    _apiSaveOfficePwdData.isdifficultToWalk = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedDifficultyInDressing => _selectedDifficultyInDressing;
  set selectedDifficultyInDressing(String value) {
    _selectedDifficultyInDressing = value;
    _apiSaveOfficePwdData.isdifficultTowearDress = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedInertiaIsPrevented => _selectedInertiaIsPrevented;
  set selectedInertiaIsPrevented(String value) {
    _selectedInertiaIsPrevented = value;
    _apiSaveOfficePwdData.isdifficultToMovingHands = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedLearningProblem => _selectedLearningProblem;
  set selectedLearningProblem(String value) {
    _selectedLearningProblem = value;
    _apiSaveOfficePwdData.isdifficultToUndersatnd = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedWalkingSettingProblem => _selectedWalkingSettingProblem;
  set selectedWalkingSettingProblem(String value) {
    _selectedWalkingSettingProblem = value;
    _apiSaveOfficePwdData.isdifficultToSeatStnad = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedGettingNotExistenceSoundProblem => _selectedGettingNotExistenceSoundProblem;
  set selectedGettingNotExistenceSoundProblem(String value) {
    _selectedGettingNotExistenceSoundProblem = value;
    _apiSaveOfficePwdData.isSeeHearAnyExistance = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedUnknownFear  => _selectedUnknownFear;
  set selectedUnknownFear(String value) {
    _selectedUnknownFear = value;
    _apiSaveOfficePwdData.isangryORbaseless = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedSoundUnderstandingProblem  => _selectedSoundUnderstandingProblem;
  set selectedSoundUnderstandingProblem(String value) {
    _selectedSoundUnderstandingProblem = value;
    _apiSaveOfficePwdData.isdelayToUnderstandSpeech = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedFearWithFace  => _selectedFearWithFace;
  set selectedFearWithFace(String value) {
    _selectedFearWithFace = value;
    _apiSaveOfficePwdData.isDifferentphysicalappearance = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedProblemLetUnderstandToOther  => _selectedProblemLetUnderstandToOther;
  set selectedProblemLetUnderstandToOther(String value) {
    _selectedProblemLetUnderstandToOther = value;
    _apiSaveOfficePwdData.isDifficultToExpressmindState = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedEyeContactProblem  => _selectedEyeContactProblem;
  set selectedEyeContactProblem(String value) {
    _selectedEyeContactProblem = value;
    _apiSaveOfficePwdData.isAnyEyecontact = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedTendencyToBeAlone  => _selectedTendencyToBeAlone;
  set selectedTendencyToBeAlone(String value) {
    _selectedTendencyToBeAlone = value;
    _apiSaveOfficePwdData.isBeingAlone = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedImagingGamingProblem  => _selectedImagingGamingProblem;
  set selectedImagingGamingProblem(String value) {
    _selectedImagingGamingProblem = value;
    _apiSaveOfficePwdData.isDifficultToPlayImaginaryGame = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedGetsAngryProblem  => _selectedGetsAngryProblem;
  set selectedGetsAngryProblem(String value) {
    _selectedGetsAngryProblem = value;
    _apiSaveOfficePwdData.isExpressAnger =value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedUrinationProblem  => _selectedUrinationProblem;
  set selectedUrinationProblem(String value) {
    _selectedUrinationProblem = value;
    _apiSaveOfficePwdData.urineorstool = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedSpeaksRepeatedlyProblem  => _selectedSpeaksRepeatedlyProblem;
  set selectedSpeaksRepeatedlyProblem(String value) {
    _selectedSpeaksRepeatedlyProblem = value;
    _apiSaveOfficePwdData.isProblemSpeaking = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedSpeaksSleepingProblem  => _selectedSpeaksSleepingProblem;
  set selectedSpeaksSleepingProblem(String value) {
    _selectedSpeaksSleepingProblem = value;
    _apiSaveOfficePwdData.isSleepingProblem = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedHurtYourselfOrOthersProblem  => _selectedHurtYourselfOrOthersProblem;
  set selectedHurtYourselfOrOthersProblem(String value) {
    _selectedHurtYourselfOrOthersProblem = value;
    _apiSaveOfficePwdData.isProblemHitting = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedMakesLaughAndCryAloneProblem  => _selectedMakesLaughAndCryAloneProblem;
  set selectedMakesLaughAndCryAloneProblem(String value) {
    _selectedMakesLaughAndCryAloneProblem = value;
    _apiSaveOfficePwdData.isCryAlone = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedRepetitiveBehaviorProblem  => _selectedRepetitiveBehaviorProblem;
  set selectedRepetitiveBehaviorProblem(String value) {
    _selectedRepetitiveBehaviorProblem = value;
    _apiSaveOfficePwdData.isRepeatedbehaviour = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }

  String get selectedEpilepsyProblem  => _selectedEpilepsyProblem;
  set selectedEpilepsyProblem(String value) {
    _selectedEpilepsyProblem = value;
    _apiSaveOfficePwdData.isEpilepsy = value;
    _apiSaveOfficePwdData.doneSection3 = true;
    notifyListeners();
  }


  void showCameraOptions(){
    _ktpAddressState.sink.add(Section3DataState(
        isSuccess: true,
        message: '',
        data:null,
        actionType: ActionType.ShowCameraOption
    ));
  }

  Future<bool> submit( BuildContext context ) async {

    if (imagePath==null || imagePath.isEmpty) {
      _ktpAddressState.sink.add(Section3DataState(
          isSuccess: false,
          message: 'ছবি আপলোড করুন'));
      return false;
    }

    bool connectivity = await Connectivity.internetConnectivity();
    if(!connectivity){
      _ktpAddressState.sink.add(Section3DataState(
          isSuccess: false,
          message: 'দুঃখিত, কোনও ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return false;
    }

    if(!validate ()){
      return false;
    }

    bool status = await _showDialog(context);

    if(status) {
      saveFormDataToApiSaveOfficePwdData();
      submitFormData();
    }

    return true;
  }

  bool validate (){

    if(selectedEyeProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২০ চোখে দেখতে অসুবিধা হয় কি? (উত্তর ‘না’ হলে ২১ নম্বর প্রশ্ন প্রযোজ্য নয়)'));
      return false;
    }

    if(selectedEyeProblemWithGlass=='' && selectedEyeProblem== '(1) Yes'){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২১. চশমা থাকা সত্ত্বেও চোখে দেখতে অসুবিধা হয় কি?'));
      return false;
    }

    if(selectedEyeProblemWithDayNight==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২২. অন্যদের তুলনায় দিনে বা রাতে দেখতে অসুবিধা হয় কি?'));
      return false;
    }

    if(selectedEarProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২৩. কানে শুনতে অসুবিধা হয় কি? (উত্তর ‘না’ হলে ২৪ নম্বর প্রশ্ন প্রযোজ্য নয়)'));
      return false;
    }

    if(selectedHaringAIDProblem=='' && selectedEarProblem== '(1) Yes'){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২৪. হিয়ারিং এইড থাকা সত্ত্বেও কানে শুনতে অসুবিধা হয় কি?'));
      return false;
    }

    if(selectedWalkProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২৫. হাঁটতে বা পদক্ষেপ নিতে অসুবিধা হয় কি?'));
      return false;
    }

    if(selectedDifficultyInDressing==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২৬. শারীরিক পরিচ্ছন্নতা বা পোষাক পরিধানে অসুবিধা হয় কি?'));
      return false;
    }

    if(selectedInertiaIsPrevented==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২৭. হাঁটা বা হাত ঘোরানোর সময় হাত বা পা’য়ে দুর্বলতা বা জড়তাবোধ হয় কি?*'));
      return false;
    }
    if(selectedLearningProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২৮. সমবয়সী অন্যদের তুলনায় সবকিছু শিখতে বুঝতে অসুবিধা হয় কি?'));
      return false;
    }

    if(selectedWalkingSettingProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ২৯. অন্যদের তুলনায় বসতে, দাঁড়াতে বা হাঁটতে অসুবিধা হয় কি?'));
      return false;
    }

    if(selectedGettingNotExistenceSoundProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩০. অস্তিত্ব নেই এমন কোনো আওয়াজ শুনতে বা কিছু দেখতে পায় কি?'));
      return false;
    }
    if(selectedUnknownFear==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩১. অমূলক বা অজানা ভয়ের কারণে নিজেকে গুটিয়ে রাখে বা ক্ষিপ্ত হয় কি?'));
      return false;
    }
    if(selectedSoundUnderstandingProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩২. কথা বুঝতে অসুবিধা বা বিলম্ব হয় কি?'));
      return false;
    }
    if(selectedFearWithFace==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩৩. চেহারা বা শারীরিক গঠন দেখে ভিন্ন রকম মনে হয় কি?'));
      return false;
    }
    if(selectedProblemLetUnderstandToOther==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩৪. কথায় বা আচরণে মনের ভাব প্রকাশ করতে অসুবিধা হয় কি?'));
      return false;
    }
    if(selectedEyeContactProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩৫. চোখে চোখে তাকায় কি? (Eye Contact)'));
      return false;
    }
    if(selectedTendencyToBeAlone==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩৬. একা থাকার প্রবণতা রয়েছে কি?'));
      return false;
    }
    if(selectedImagingGamingProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩৭. কোনো খেলনা বা জিনিস নিয়ে কল্পনামূলক খেলা খেলতে অসুবিধা হয় কি?'));
      return false;
    }
    if(selectedGetsAngryProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩৮. কোনো কারণ ছাড়াই রেগে যায় বা ধ্বংসাত্মক কাজ করে কি?'));
      return false;
    }
    if(selectedUrinationProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৩৯. যেখানে সেখানে প্রস্রাব পায়খানা করে অস্বস্তিকর অবস্থা তৈরি করে কি?'));
      return false;
    }
    if(selectedSpeaksRepeatedlyProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৪০. একই কথা বারবার বলে কি?'));
      return false;
    }
    if(selectedSpeaksSleepingProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৪১. ঘুমের সমস্যা রয়েছে কি?'));
      return false;
    }
    if(selectedHurtYourselfOrOthersProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৪২. নিজেকে বা অন্যকে আঘাত করে কি?'));
      return false;
    }
    if(selectedMakesLaughAndCryAloneProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৪৩. একা একা হাসি/ কান্না করে কি?'));
      return false;
    }
    if(selectedRepetitiveBehaviorProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৪৪. পুনরাবৃত্তিমূলক আচরণ (যেমন অনবরত দুই হাত নাড়ানো, মাথা দোলানো) করে কি?'));
      return false;
    }

    if(selectedEpilepsyProblem==''){
      _ktpAddressState.sink.add(
          Section3DataState(message: 'Select - ৪৫. ফিট বা শক্ত হয়ে যাওয়া বা মৃগী রোগ (Epilepsy) আছে কি?'));
      return false;
    }

    return true;
  }

  void setFormDataFromApiSaveOfficePwdData(){

    _selectedEyeProblem = (_apiSaveOfficePwdData.isdifficultToSee==null?'':_apiSaveOfficePwdData.isdifficultToSee)??'';
    _selectedEyeProblemWithGlass = _apiSaveOfficePwdData.isWearingSpectacles == null?'':_apiSaveOfficePwdData.isWearingSpectacles??'';
    _selectedEyeProblemWithDayNight = _apiSaveOfficePwdData.isdifficultToSeeDayorNight==null?'':_apiSaveOfficePwdData.isdifficultToSeeDayorNight??'';
     _selectedEarProblem = _apiSaveOfficePwdData.isdifficultToHear==null?'':_apiSaveOfficePwdData.isdifficultToHear??'';
     _selectedHaringAIDProblem = _apiSaveOfficePwdData.isHearingAid == null?'':_apiSaveOfficePwdData.isHearingAid??'';
     _selectedWalkProblem = _apiSaveOfficePwdData.isdifficultToWalk==null?'':_apiSaveOfficePwdData.isdifficultToWalk??'';
     _selectedDifficultyInDressing = _apiSaveOfficePwdData.isdifficultTowearDress==null?'':_apiSaveOfficePwdData.isdifficultTowearDress??'';
     _selectedInertiaIsPrevented = _apiSaveOfficePwdData.isdifficultToMovingHands==null?'':_apiSaveOfficePwdData.isdifficultToMovingHands??'';
     _selectedLearningProblem = _apiSaveOfficePwdData.isdifficultToUndersatnd==null?'':_apiSaveOfficePwdData.isdifficultToUndersatnd??'';
     _selectedWalkingSettingProblem = _apiSaveOfficePwdData.isdifficultToSeatStnad==null?'':_apiSaveOfficePwdData.isdifficultToSeatStnad??'';
     _selectedGettingNotExistenceSoundProblem = _apiSaveOfficePwdData.isSeeHearAnyExistance==null?'':_apiSaveOfficePwdData.isSeeHearAnyExistance??'';
     _selectedUnknownFear = _apiSaveOfficePwdData.isangryORbaseless==null?'':_apiSaveOfficePwdData.isangryORbaseless??'';
     _selectedSoundUnderstandingProblem = _apiSaveOfficePwdData.isdelayToUnderstandSpeech==null?'':_apiSaveOfficePwdData.isdelayToUnderstandSpeech??'';
     _selectedFearWithFace = _apiSaveOfficePwdData.isDifferentphysicalappearance==null?'':_apiSaveOfficePwdData.isDifferentphysicalappearance??'';
     _selectedProblemLetUnderstandToOther = _apiSaveOfficePwdData.isDifficultToExpressmindState==null?'':_apiSaveOfficePwdData.isDifficultToExpressmindState??'';
     _selectedEyeContactProblem = _apiSaveOfficePwdData.isAnyEyecontact == null?'':_apiSaveOfficePwdData.isAnyEyecontact??'';
     _selectedTendencyToBeAlone = _apiSaveOfficePwdData.isBeingAlone==null?'':_apiSaveOfficePwdData.isBeingAlone??'';
     _selectedImagingGamingProblem = _apiSaveOfficePwdData.isDifficultToPlayImaginaryGame==null?'':_apiSaveOfficePwdData.isDifficultToPlayImaginaryGame??'';
     _selectedGetsAngryProblem = _apiSaveOfficePwdData.isExpressAnger==null?'':_apiSaveOfficePwdData.isExpressAnger??'';
     _selectedUrinationProblem = _apiSaveOfficePwdData.urineorstool==null?'':_apiSaveOfficePwdData.urineorstool??'';
     _selectedSpeaksRepeatedlyProblem = _apiSaveOfficePwdData.isProblemSpeaking==null?'':_apiSaveOfficePwdData.isProblemSpeaking??'';
     _selectedSpeaksSleepingProblem = _apiSaveOfficePwdData.isSleepingProblem==null?'':_apiSaveOfficePwdData.isSleepingProblem??'';
     _selectedHurtYourselfOrOthersProblem = _apiSaveOfficePwdData.isProblemHitting==null?'':_apiSaveOfficePwdData.isProblemHitting??'';
     _selectedMakesLaughAndCryAloneProblem = _apiSaveOfficePwdData.isCryAlone==null?'':_apiSaveOfficePwdData.isCryAlone??'';
    _selectedRepetitiveBehaviorProblem =  _apiSaveOfficePwdData.isRepeatedbehaviour==null?'':_apiSaveOfficePwdData.isRepeatedbehaviour??'';
    _selectedEpilepsyProblem = _apiSaveOfficePwdData.isEpilepsy==null?'':_apiSaveOfficePwdData.isEpilepsy??'';
    _imagePath = _apiSaveOfficePwdData.signatureFilePath;

  }

  void saveFormDataToApiSaveOfficePwdData(){

    _apiSaveOfficePwdData.isdifficultToSee = selectedEyeProblem;
    _apiSaveOfficePwdData.isWearingSpectacles= selectedEyeProblemWithGlass;
    _apiSaveOfficePwdData.isdifficultToSeeDayorNight = selectedEyeProblemWithDayNight;
    _apiSaveOfficePwdData.isdifficultToHear = selectedEarProblem;
    _apiSaveOfficePwdData.isHearingAid = selectedHaringAIDProblem;
    _apiSaveOfficePwdData.isdifficultToWalk = selectedWalkProblem;
    _apiSaveOfficePwdData.isdifficultTowearDress = selectedDifficultyInDressing;
    _apiSaveOfficePwdData.isdifficultToMovingHands = selectedInertiaIsPrevented;
    _apiSaveOfficePwdData.isdifficultToUndersatnd = selectedLearningProblem;
    _apiSaveOfficePwdData.isdifficultToSeatStnad = selectedWalkingSettingProblem;
    _apiSaveOfficePwdData.isSeeHearAnyExistance = selectedGettingNotExistenceSoundProblem;
    _apiSaveOfficePwdData.isangryORbaseless = selectedUnknownFear;
    _apiSaveOfficePwdData.isdelayToUnderstandSpeech = selectedSoundUnderstandingProblem;
    _apiSaveOfficePwdData.isDifferentphysicalappearance = selectedFearWithFace;
    _apiSaveOfficePwdData.isDifficultToExpressmindState = selectedProblemLetUnderstandToOther;
    _apiSaveOfficePwdData.isAnyEyecontact = selectedEyeContactProblem;
    _apiSaveOfficePwdData.isBeingAlone = selectedTendencyToBeAlone;
    _apiSaveOfficePwdData.isDifficultToPlayImaginaryGame = selectedImagingGamingProblem;
    _apiSaveOfficePwdData.isExpressAnger =selectedGetsAngryProblem;
    _apiSaveOfficePwdData.urineorstool = selectedUrinationProblem;
    _apiSaveOfficePwdData.isProblemSpeaking = selectedSpeaksRepeatedlyProblem;
    _apiSaveOfficePwdData.isSleepingProblem = selectedSpeaksSleepingProblem;
    _apiSaveOfficePwdData.isProblemHitting = selectedHurtYourselfOrOthersProblem;
    _apiSaveOfficePwdData.isCryAlone = selectedMakesLaughAndCryAloneProblem;
    _apiSaveOfficePwdData.isRepeatedbehaviour = selectedRepetitiveBehaviorProblem;
    _apiSaveOfficePwdData.isEpilepsy = selectedEpilepsyProblem;
    
    _apiSaveOfficePwdData.dateOfBirth = DateTimeHelper.convertDate(_apiSaveOfficePwdData?.dateOfBirth??'', "dd-MM-yyyy", "yyyy-MM-dd");

    if(this.user?.id!=null && this.user!.name!=null && this.user!.name!.isNotEmpty){
      _apiSaveOfficePwdData.officeUser = this.user!.userName??'';
      _apiSaveOfficePwdData.userUcdNo = this.user!.ucdNo??'';
      //_apiSaveOfficePwdData.userRoleId = this.user.roleId.toString();
    }else{
      _apiSaveOfficePwdData.officeUser = null;
    }

    _apiSaveOfficePwdData.doneSection3 = true;

  }

  void submitFormData(){

    setBusy(true);

   /*developer.log(
        'log me',
        name: 'my.app.category',
        error: _apiSaveOfficePwdData.toJson().toString()
    );*/

    _saveOfficePWDFormUseCase.execute(params:SavePwdDataRequest(reqBody:_apiSaveOfficePwdData.toJson(),byOfficeUser: _apiSaveOfficePwdData.officeUser!=null?true:false) ).then((event) {

      print('Section 3 savePWDData ${event.data!.formId}');

      if(event.data != null && event.data!.status && event.data!.formId != null){

        if(_imagePath!=null && _imagePath!.isNotEmpty) {

          uploadSignature(event!.data!.formId!);

        }else{

          setBusy(false);

          _ktpAddressState.sink.add(Section3DataState(
              isSuccess: true,
              message: 'ধন্যবাদ, আপনার আবেদনটি সফলভাবে গ্রহন করা হলো',
              data: null));
        }

      }else{
        setBusy(false);
        _ktpAddressState.add(Section3DataState(
            isSuccess: false,
            message: 'দুঃখিত,  আপনার আবেদনটি গ্রহন করা যাছেনা, আবার চেষ্টা করুন',
            data: null));
      }

    }).catchError((e) {
      _ktpAddressState.add(Section3DataState(
          isSuccess: false,
          message: e.toString(),
          data: Section3()));
      print('Section 3 savePWDData $e');
      setBusy(false);
    });
  }

  Future uploadSignature(String formId) async {

    File imageFile = File(imagePath);
    var stream =
    new http.ByteStream(DelegatingStream.typed(imageFile.openRead()));
    var length = await imageFile.length(); //imageFile is your image file
    Map<String, String> headers = {
      "X-ApiKey": "ZGlzIzEyMw==",
      "Authorization": "Basic ZGlzYXBpdXNlcjpkaXMjMTIz"
    };

    //print('form id $formId');

    var uri = Uri.parse('${Constants.BASE_URL}/ApiSavePwdSignatureData?FormId=$formId');
    var request = new http.MultipartRequest("PUT", uri);
    var multipartFileSign = new http.MultipartFile('SignatureFile', stream, length,
        filename: basename(imageFile.path));

    request.files.add(multipartFileSign);

    request.headers.addAll(headers);

    var response = await request.send();

    /*print(response.statusCode);
    response.stream.transform(utf8.decoder).listen((value) {
      print(value);
    });*/

    setBusy(false);

    if(response.statusCode == 200){

      _ktpAddressState.sink.add(Section3DataState(
          isSuccess: true,
          message: 'ধন্যবাদ, আপনার আবেদনটি সফলভাবে গ্রহন করা হলো',
          data: null));

    }else{

      _ktpAddressState.add(Section3DataState(
          isSuccess: false,
          message: 'দুঃখিত,  আপনার আবেদনটি গ্রহন করা যাছেনা, আবার চেষ্টা করুন',
          data: null));
    }

  }


  @override
  void dispose() {
    _ktpAddressState.close();
    super.dispose();
  }

  _showDialog(BuildContext context) async {

    return showDialog(
        context: context,
        builder: (context) =>
          AlertDialog(
            title: Text('আপনি কি নিশ্চিত?'),
            content: Text('ফরম কি দাখিল করতে চান?'),
            actions: [
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(false);
                  },
                  child: Text('না')),
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(true);
                  },
                  child: Text('হ্যা')),
            ],
          ));
  }


}
