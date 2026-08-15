class ApiSaveOfficePwdData {

  bool? viewOnly;
  String? nameBng;
  String? nameEng;
  String? nationalityBng;
  String? nationalityEng;
  String? ethnicityCode;
  String? ethnicityBng;
  String? ethnicityEng;
  String? mothersNameBng;
  String? mothersNameEng;
  String? fathersNameBng;
  String? fathersNameEng;
  String? spouseNameBng;
  String? spouseNameEng;
  String? guardianNameBng;
  String? guardianNameEng;
  String? providerNameBng;
  String? providerNameEng;
  String? providerRelationBng;
  String? providerRelationEng;
  String? guardianInfoMobile;
  String? guardianinfoemail;
  String? dateOfBirth;
  String? ageBng;
  String? ageEng;
  String? birthplaceCode;
  String? birthplaceBng;
  String? birthplaceEng;
  String? familyMemberMaleBng;
  String? familyMemberMaleEng;
  String? familyMemberFemaleBng;
  String? familyMemberFemaleEng;
  String? familyMemberThirdGenderBng;
  String? familyMemberThirdGenderEng;
  String? totalFamilyMemberBng;
  String? totalFamilyMemberEng;
  String? nID;
  String? bRIS;
  String? permAddrDivisionCode;
  String? permAddrDivisionEng;
  String? permAddrDivisionBng;
  String? permAddrDistrictCode;
  String? permAddrDistrictEng;
  String? permAddrDistrictBng;
  String? permAddrMCUTypeEng;
  String? permAddrMCUTypeBng;
  String? permAddrCityMCUCode;
  String? permAddrCityMCUEng;
  String? permAddrCityMCUBng;
  String? permAddrUMCode;
  String? permAddrUMEng;
  String? permAddrUMBng;
  String? permAddrCityWardCode;
  String? permAddrCityWardEng;
  String? permAddrCityWardBng;
  String? permAddrHouseBng;
  String? permAddrHouseEng;
  String? addressCheckBox;

  String? presAddrDivisionCode;
  String? presAddrDivisionEng;
  String? presAddrDivisionBng;
  String? presAddrDistrictCode;
  String? presAddrDistrictEng;
  String? presAddrDistrictBng;
  String? presAddrMCUTypeEng;
  String? presAddrMCUTypeBng;
  String? presAddrCityMCUCode;
  String? presAddrCityMCUEng;
  String? presAddrCityMCUBng;
  String? presAddrUMCode;
  String? presAddrUMEng;
  String? presAddrUMBng;
  String? presAddrCityWardCode;
  String? presAddrCityWardEng;
  String? presAddrCityWardBng;
  String? presAddrHouseBng;
  String? presAddrHouseEng;
  bool? doneIntro = false;

  //sectin -1
  String? genderId;
  String? maritalId;
  String? religionId;
  String? religionBng;
  String? religionEng;
  String? livingAreaId;
  String? livingGeoId;
  String? livingGeoBng;
  String? livingGeoEng;
  String? educationalStatusId;
  String? educationalStatusBng;
  String? educationalStatusEng;
  String? disabilityCauseId;
  String? disabilityCauseBng;
  String? disabilityCauseEng;
  String? violenceDescriptionIds;
  String? violenceDescriptionEng;
  String? violenceDescriptionBng;
  String? serviceBenefitIds;
  String? serviceBenefitBng;
  String? serviceBenefitEng;
  String? isRootless;
  String? isHouseOwner;
  String? isFamilyDisability;
  String? isClubMemeber;
  String? isDependent;
  String? isObtainedCertificate;
  bool? doneSection1 = false;

  //Sectin 2
  String? professionIds;
  String? professionBng;
  String? professionEng;
  String? yearlyIncomeID;
  bool? doneSection2 = false;

  // Secton 3
  String? isdifficultToSee;
  String? isWearingSpectacles;
  String? isdifficultToSeeDayorNight;
  String? isdifficultToHear;
  String? isHearingAid;
  String? isdifficultToWalk;
  String? isdifficultTowearDress;
  String? isdifficultToMovingHands;
  String? isdifficultToUndersatnd;
  String? isdifficultToSeatStnad;
  String? isSeeHearAnyExistance;
  String? isangryORbaseless;
  String? isdelayToUnderstandSpeech;
  String? isDifferentphysicalappearance;
  String? isDifficultToExpressmindState;
  String? isAnyEyecontact;
  String? isBeingAlone;
  String? isDifficultToPlayImaginaryGame;
  String? isExpressAnger;
  String? urineorstool;
  String? isProblemSpeaking;
  String? isSleepingProblem;
  String? isProblemHitting;
  String? isCryAlone;
  String? isRepeatedbehaviour;
  String? isEpilepsy;
  String? signatureFilePath;
  bool? isReUploadedSignature = false;
  bool? doneSection3 = false;

  //Sectin 4
  String? previousDisabilityTypeId;
  String? disabilityTypeId;
  String? txtDisabilityTypeBangla;
  String? txtDisabilityTypeEnglish;
  String? degreeofDisabilityId;
  String? assistanceforPWDIds;
  String? bloodGroupID;
  String? doctorRegistrationNoEnglish;
  String? doctorRegistrationNoBangla;
  String? doctorNameBangla;
  String? doctorNameEnglish;
  String? multipleDisabilityType_One_en= ''; //"94";
  String? multipleDisabilityDegree_One_en= ''; //"106";
  String? multipleDisabilityType_Two_en= ''; //"95";
  String? multipleDisabilityDegree_Two_en= ''; //"107";
  String? multipleDisabilityType_Three_en= ''; //"96";
  String? multipleDisabilityDegree_Three_en= ''; //"108";
  bool? doneSection4 = false;

  //Section 5
  String? formNoEnglish;
  String? formNoBangla;
  String? photoNoEnglish;
  String? photoNoBangla;
  String? photoCentreNoEnglish;
  String? photoCentreNoBangla;
  String? photoDate;
  String? photoTime;
  String? photographerNameEnglish;
  String? photographerNameBangla;
  String? dataEntryNameEnglish;
  String? dataEntryNameBangla;
  bool? doneSection5 = false;

  bool? isPrintedEditRecord = false;
  String? formId;
  String? photoUrl;
  bool? isReUploadedPhoto = false;

  String? officeUser;
  String? userUcdNo;
  String? userRoleId;

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = new Map<String, dynamic>();

    void writeNotNull(String key, dynamic value) {
      if (value != null) {
        data[key] = value;
      }
    }

    writeNotNull('NameBangla', nameBng);
    writeNotNull('NameEnglish', nameEng);
    writeNotNull('NationalityBangla', nationalityBng);
    writeNotNull('NationalityEnglish', nationalityEng);
    writeNotNull('EthnicityBangla', ethnicityCode);
    writeNotNull('txtEthnicityBangla', ethnicityBng);
    writeNotNull('txtEthnicityEnglish', ethnicityEng);
    writeNotNull('MothersNameBangla', mothersNameBng);
    writeNotNull('MothersNameEnglish', mothersNameEng);
    writeNotNull('FathersNameBangla', fathersNameBng);
    writeNotNull('FathersNameEnglish', fathersNameEng);
    writeNotNull('SpouseNameBangla', spouseNameBng);
    writeNotNull('SpouseNameEnglish', spouseNameEng);
    writeNotNull('GuardianNameBangla', guardianNameBng);
    writeNotNull('GuardianNameEnglish', guardianNameEng);
    writeNotNull('InfoProviderNameBangla', providerNameBng);
    writeNotNull('InfoProviderNameEnglish', providerNameEng);
    writeNotNull('InfoProviderRelationBangla', providerRelationBng);
    writeNotNull('InfoProviderRelationEnglish', providerRelationEng);
    writeNotNull('GuardianInfoMobile', guardianInfoMobile);
    writeNotNull('guardianinfoemail', guardianinfoemail);
    writeNotNull('DateOfBirth', dateOfBirth);
    writeNotNull('AgeBangla', ageBng);
    writeNotNull('AgeEnglish', ageEng);
    writeNotNull('BirthplaceBangla', birthplaceBng);
    writeNotNull('BirthplaceEnglish', birthplaceEng);
    writeNotNull('FamilyMemberMaleBangla', familyMemberMaleBng);
    writeNotNull('FamilyMemberMaleEnglish', familyMemberMaleEng);
    writeNotNull('FamilyMemberFemaleBangla', familyMemberFemaleBng);
    writeNotNull('FamilyMemberFemaleEnglish', familyMemberFemaleEng);
    writeNotNull('FamilyMemberThirdGenderBangla', familyMemberThirdGenderBng);
    writeNotNull('FamilyMemberThirdGenderEnglish', familyMemberThirdGenderEng);
    writeNotNull('TotalFamilyMemberBangla', totalFamilyMemberBng);
    writeNotNull('TotalFamilyMemberEnglish', totalFamilyMemberEng);
    writeNotNull('NID', nID);
    writeNotNull('BRIS', bRIS);
    writeNotNull('PermAddrDivisionEnglish', permAddrDivisionEng);
    writeNotNull('PermAddrDistrictEnglish', permAddrDistrictEng);
    writeNotNull('PermAddrMCUTypeEnglish', permAddrMCUTypeEng);
    writeNotNull('PermAddrCityMCUEnglish', permAddrCityMCUEng);
    writeNotNull('PermAddrUMEnglish', permAddrUMEng);
    writeNotNull('PermAddrCityWardEnglish', permAddrCityWardEng);
    writeNotNull('PermAddrHouseBangla', permAddrHouseBng);
    writeNotNull('PermAddrHouseEnglish', permAddrHouseBng);
    writeNotNull('addressCheckBox', addressCheckBox);
    writeNotNull('PresAddrDivisionEnglish', presAddrDivisionEng);
    writeNotNull('PresAddrDistrictEnglish', presAddrDistrictEng);
    writeNotNull('PresAddrMCUTypeEnglish', presAddrMCUTypeEng);
    writeNotNull('PresAddrCityMCUEnglish', presAddrCityMCUEng);
    writeNotNull('PresAddrUMEnglish', presAddrUMEng);
    writeNotNull('PresAddrCityWardEnglish', presAddrCityWardEng);
    writeNotNull('PresAddrHouseBangla', presAddrHouseBng);
    writeNotNull('PresAddrHouseEnglish', presAddrHouseEng);

    writeNotNull('GenderId', genderId);
    writeNotNull('MaritalId', maritalId);
    writeNotNull('ReligionId', religionId);
    writeNotNull('txtReligionBangla', religionBng);
    writeNotNull('txtReligionEnglish', religionEng);
    writeNotNull('LivingAreaId', livingAreaId);
    writeNotNull('LivingGeoId', livingGeoId);
    writeNotNull('txtLivingGeoBangla', livingGeoBng);
    writeNotNull('txtLivingGeoEnglish', livingGeoEng);
    writeNotNull('EducationalStatusId', educationalStatusId);
    writeNotNull('txtEducationalStatusBangla', educationalStatusBng);
    writeNotNull('txtEducationalStatusEnglish', educationalStatusEng);
    writeNotNull('DisabilityCauseId', disabilityCauseId);
    writeNotNull('txtDisabilityCauseBangla', disabilityCauseBng);
    writeNotNull('txtDisabilityCauseEnglish', disabilityCauseEng);
    writeNotNull('ViolenceDescriptionIds', violenceDescriptionIds);
    writeNotNull('txtViolenceDescriptionEnglish', violenceDescriptionEng);
    writeNotNull('txtViolenceDescriptionBangla', violenceDescriptionBng);
    writeNotNull('ServiceBenefitIds', serviceBenefitIds);
    writeNotNull('txtServiceBenefitBangla', serviceBenefitBng);
    writeNotNull('txtServiceBenefitEnglish', serviceBenefitEng);
    writeNotNull('isRootless', isRootless);
    writeNotNull('isHouseOwner', isHouseOwner);
    writeNotNull('isFamilyDisability', isFamilyDisability);
    writeNotNull('isClubMemeber', isClubMemeber);
    writeNotNull('isDependent', isDependent);
    writeNotNull('isObtainedCertificate', isObtainedCertificate);

    writeNotNull('ProfessionIds', professionIds);
    writeNotNull('txtProfessionBangla', professionBng);
    writeNotNull('txtProfessionEnglish', professionEng);
    writeNotNull('YearlyIncomeID', yearlyIncomeID);


    writeNotNull('isdifficultToSee', isdifficultToSee);
    writeNotNull('isWearingSpectacles', isWearingSpectacles);
    writeNotNull('isdifficultToSeeDayorNight', isdifficultToSeeDayorNight);
    writeNotNull('isdifficultToHear', isdifficultToHear);
    writeNotNull('isHearingAid', isHearingAid);
    writeNotNull('isdifficultToWalk', isdifficultToWalk);
    writeNotNull('isdifficultTowearDress', isdifficultTowearDress);
    writeNotNull('isdifficultToMovingHands', isdifficultToMovingHands);
    writeNotNull('isdifficultToUndersatnd', isdifficultToUndersatnd);
    writeNotNull('isdifficultToSeatStnad', isdifficultToSeatStnad);
    writeNotNull('isSeeHearAnyExistance', isSeeHearAnyExistance);
    writeNotNull('isangryORbaseless', isangryORbaseless);
    writeNotNull('isdelayToUnderstandSpeech', isdelayToUnderstandSpeech);
    writeNotNull('isDifferentphysicalappearance', isDifferentphysicalappearance);
    writeNotNull('isDifficultToExpressmindState', isDifficultToExpressmindState);
    writeNotNull('isAnyEyecontact', isAnyEyecontact);
    writeNotNull('isBeingAlone', isBeingAlone);
    writeNotNull('isDifficultToPlayImaginaryGame', isDifficultToPlayImaginaryGame);
    writeNotNull('isExpressAnger', isExpressAnger);
    writeNotNull('urineorstool', urineorstool);
    writeNotNull('isProblemSpeaking', isProblemSpeaking);
    writeNotNull('isSleepingProblem', isSleepingProblem);
    writeNotNull('isProblemHitting', isProblemHitting);
    writeNotNull('isCryAlone', isCryAlone);
    writeNotNull('isRepeatedbehaviour', isRepeatedbehaviour);
    writeNotNull('isEpilepsy', isEpilepsy);

    if(officeUser!=null && officeUser!.isNotEmpty) {
      writeNotNull('UcdNo', userUcdNo);
      writeNotNull('OfficeUser', officeUser);
      writeNotNull('RoleId', userRoleId);
    }

    return data;
  }

  Map<String, dynamic> toJsonForDoctorApprove() {

    final Map<String, dynamic> data = new Map<String, dynamic>();

    void writeNotNull(String key, dynamic value) {
      if (value != null) {
        data[key] = value;
      }
    }

    writeNotNull('DisabilityTypeId', disabilityTypeId);
    writeNotNull('txtDisabilityTypeBangla', txtDisabilityTypeBangla);
    writeNotNull('txtDisabilityTypeEnglish', txtDisabilityTypeEnglish);
    writeNotNull('DegreeofDisabilityId', degreeofDisabilityId);
    writeNotNull('MultipleDisabilityType_One_en', multipleDisabilityType_One_en);
    writeNotNull('MultipleDisabilityDegree_One_en', multipleDisabilityDegree_One_en);
    writeNotNull('MultipleDisabilityType_Two_en', multipleDisabilityType_Two_en);
    writeNotNull('MultipleDisabilityDegree_Two_en', multipleDisabilityDegree_Two_en);
    writeNotNull('MultipleDisabilityType_Three_en', multipleDisabilityType_Three_en);
    writeNotNull('MultipleDisabilityDegree_Three_en', multipleDisabilityDegree_Three_en);
    writeNotNull('BloodGroupID', bloodGroupID);
    writeNotNull('DoctorRegistrationNoEnglish', doctorRegistrationNoEnglish);
    writeNotNull('DoctorRegistrationNoBangla', doctorRegistrationNoBangla);
    writeNotNull('DoctorNameBangla', doctorNameBangla);
    writeNotNull('DoctorNameEnglish', doctorNameEnglish);
    writeNotNull('AssistanceforPWDIds', assistanceforPWDIds);
    writeNotNull('FormNoEnglish', formNoEnglish);
    writeNotNull('FormNoBangla', formNoBangla);
    writeNotNull('PhotoNoEnglish', photoNoEnglish);
    writeNotNull('PhotoNoBangla', photoNoBangla);
    writeNotNull('PhotoCentreNoEnglish', photoCentreNoEnglish);
    writeNotNull('PhotoCentreNoBangla', photoCentreNoBangla);
    writeNotNull('PhotoDate', photoDate);
    writeNotNull('PhotoTime', photoTime);
    writeNotNull('PhotographerNameEnglish', photographerNameEnglish);
    writeNotNull('PhotographerNameBangla', photographerNameBangla);
    writeNotNull('DataEntryNameEnglish', dataEntryNameEnglish);
    writeNotNull('DataEntryNameBangla', dataEntryNameBangla);
    writeNotNull('OfficeUser', officeUser);

    return data;

  }

  Map<String, dynamic> toJsonForEditForm() {

    final Map<String, dynamic> data = new Map<String, dynamic>();

    void writeNotNull(String key, dynamic value) {
      if (value != null) {
        data[key] = value;
      }
    }

    writeNotNull('NameBangla', nameBng);
    writeNotNull('NameEnglish', nameEng);
    writeNotNull('NationalityBangla', nationalityBng);
    writeNotNull('NationalityEnglish', nationalityEng);
    writeNotNull('EthnicityBangla', ethnicityCode);
    writeNotNull('txtEthnicityBangla', ethnicityEng);
    writeNotNull('txtEthnicityEnglish', ethnicityEng);
    writeNotNull('MothersNameBangla', mothersNameBng);
    writeNotNull('MothersNameEnglish', mothersNameEng);
    writeNotNull('FathersNameBangla', fathersNameBng);
    writeNotNull('FathersNameEnglish', fathersNameEng);
    writeNotNull('SpouseNameBangla', spouseNameBng);
    writeNotNull('SpouseNameEnglish', spouseNameEng);
    writeNotNull('GuardianNameBangla', guardianNameBng);
    writeNotNull('GuardianNameEnglish', guardianNameEng);
    writeNotNull('InfoProviderNameBangla', providerNameBng);
    writeNotNull('InfoProviderNameEnglish', providerNameEng);
    writeNotNull('InfoProviderRelationBangla', providerRelationBng);
    writeNotNull('InfoProviderRelationEnglish', providerRelationEng);
    writeNotNull('GuardianInfoMobile', guardianInfoMobile);
    writeNotNull('guardianinfoemail', guardianinfoemail);
    writeNotNull('DateOfBirth', dateOfBirth);
    writeNotNull('AgeBangla', ageBng);
    writeNotNull('AgeEnglish', ageEng);
    writeNotNull('BirthplaceBangla', birthplaceBng);
    writeNotNull('BirthplaceEnglish', birthplaceEng);
    writeNotNull('FamilyMemberMaleBangla', familyMemberMaleBng);
    writeNotNull('FamilyMemberMaleEnglish', familyMemberMaleEng);
    writeNotNull('FamilyMemberFemaleBangla', familyMemberFemaleBng);
    writeNotNull('FamilyMemberFemaleEnglish', familyMemberFemaleEng);
    writeNotNull('FamilyMemberThirdGenderBangla', familyMemberThirdGenderBng);
    writeNotNull('FamilyMemberThirdGenderEnglish', familyMemberThirdGenderEng);
    writeNotNull('TotalFamilyMemberBangla', totalFamilyMemberBng);
    writeNotNull('TotalFamilyMemberEnglish', totalFamilyMemberEng);
    writeNotNull('NID', nID);
    writeNotNull('BRIS', bRIS);
    writeNotNull('PermAddrDivisionEnglish', permAddrDivisionEng);
    writeNotNull('PermAddrDistrictEnglish', permAddrDistrictEng);
    writeNotNull('PermAddrMCUTypeEnglish', permAddrMCUTypeEng);
    writeNotNull('PermAddrCityMCUEnglish', permAddrCityMCUEng);
    writeNotNull('PermAddrUMEnglish', permAddrUMEng);
    writeNotNull('PermAddrCityWardEnglish', permAddrCityWardEng);
    writeNotNull('PermAddrHouseBangla', permAddrHouseBng);
    writeNotNull('PermAddrHouseEnglish', permAddrHouseBng);
    writeNotNull('addressCheckBox', addressCheckBox);
    writeNotNull('PresAddrDivisionEnglish', presAddrDivisionEng);
    writeNotNull('PresAddrDistrictEnglish', presAddrDistrictEng);
    writeNotNull('PresAddrMCUTypeEnglish', presAddrMCUTypeEng);
    writeNotNull('PresAddrCityMCUEnglish', presAddrCityMCUEng);
    writeNotNull('PresAddrUMEnglish', presAddrUMEng);
    writeNotNull('PresAddrCityWardEnglish', presAddrCityWardEng);
    writeNotNull('PresAddrHouseBangla', presAddrHouseBng);
    writeNotNull('PresAddrHouseEnglish', presAddrHouseEng);

    writeNotNull('GenderId', genderId);
    writeNotNull('MaritalId', maritalId);
    writeNotNull('ReligionId', religionId);
    writeNotNull('txtReligionBangla', religionBng);
    writeNotNull('txtReligionEnglish', religionEng);
    writeNotNull('LivingAreaId', livingAreaId);
    writeNotNull('LivingGeoId', livingGeoId);
    writeNotNull('txtLivingGeoBangla', livingGeoBng);
    writeNotNull('txtLivingGeoEnglish', livingGeoEng);
    writeNotNull('EducationalStatusId', educationalStatusId);
    writeNotNull('txtEducationalStatusBangla', educationalStatusBng);
    writeNotNull('txtEducationalStatusEnglish', educationalStatusEng);
    writeNotNull('DisabilityCauseId', disabilityCauseId);
    writeNotNull('txtDisabilityCauseBangla', disabilityCauseBng);
    writeNotNull('txtDisabilityCauseEnglish', disabilityCauseEng);

    writeNotNull('ChangeViolenceDescriptionId', true);
    writeNotNull('ViolenceDescriptionIds', violenceDescriptionIds);
    writeNotNull('txtViolenceDescriptionEnglish', violenceDescriptionEng);
    writeNotNull('txtViolenceDescriptionBangla', violenceDescriptionBng);

    writeNotNull('ChangeServiceBenefitId', true);
    writeNotNull('ServiceBenefitIds', serviceBenefitIds);
    writeNotNull('txtServiceBenefitBangla', serviceBenefitBng);
    writeNotNull('txtServiceBenefitEnglish', serviceBenefitEng);
    writeNotNull('isRootless', isRootless);
    writeNotNull('isHouseOwner', isHouseOwner);
    writeNotNull('isFamilyDisability', isFamilyDisability);
    writeNotNull('isClubMemeber', isClubMemeber);
    writeNotNull('isDependent', isDependent);
    writeNotNull('isObtainedCertificate', isObtainedCertificate);

    writeNotNull('ChangeProfessionId', true);
    writeNotNull('ProfessionIds', professionIds);
    writeNotNull('txtProfessionBangla', professionBng);
    writeNotNull('txtProfessionEnglish', professionEng);
    writeNotNull('YearlyIncomeID', yearlyIncomeID);

    writeNotNull('isdifficultToSee', isdifficultToSee);
    writeNotNull('isWearingSpectacles', isWearingSpectacles);
    writeNotNull('isdifficultToSeeDayorNight', isdifficultToSeeDayorNight);
    writeNotNull('isdifficultToHear', isdifficultToHear);
    writeNotNull('isHearingAid', isHearingAid);
    writeNotNull('isdifficultToWalk', isdifficultToWalk);
    writeNotNull('isdifficultTowearDress', isdifficultTowearDress);
    writeNotNull('isdifficultToMovingHands', isdifficultToMovingHands);
    writeNotNull('isdifficultToUndersatnd', isdifficultToUndersatnd);
    writeNotNull('isdifficultToSeatStnad', isdifficultToSeatStnad);
    writeNotNull('isSeeHearAnyExistance', isSeeHearAnyExistance);
    writeNotNull('isangryORbaseless', isangryORbaseless);
    writeNotNull('isdelayToUnderstandSpeech', isdelayToUnderstandSpeech);
    writeNotNull('isDifferentphysicalappearance', isDifferentphysicalappearance);
    writeNotNull('isDifficultToExpressmindState', isDifficultToExpressmindState);
    writeNotNull('isAnyEyecontact', isAnyEyecontact);
    writeNotNull('isBeingAlone', isBeingAlone);
    writeNotNull('isDifficultToPlayImaginaryGame', isDifficultToPlayImaginaryGame);
    writeNotNull('isExpressAnger', isExpressAnger);
    writeNotNull('urineorstool', urineorstool);
    writeNotNull('isProblemSpeaking', isProblemSpeaking);
    writeNotNull('isSleepingProblem', isSleepingProblem);
    writeNotNull('isProblemHitting', isProblemHitting);
    writeNotNull('isCryAlone', isCryAlone);
    writeNotNull('isRepeatedbehaviour', isRepeatedbehaviour);
    writeNotNull('isEpilepsy', isEpilepsy);

    writeNotNull('DisabilityTypeId', disabilityTypeId);
    writeNotNull('PreviousDisabilityTypeId', previousDisabilityTypeId);
    writeNotNull('txtDisabilityTypeBangla', txtDisabilityTypeBangla);
    writeNotNull('txtDisabilityTypeEnglish', txtDisabilityTypeEnglish);
    writeNotNull('DegreeofDisabilityId', degreeofDisabilityId);
    writeNotNull('MultipleDisabilityType_One_en', multipleDisabilityType_One_en);
    writeNotNull('MultipleDisabilityDegree_One_en', multipleDisabilityDegree_One_en);
    writeNotNull('MultipleDisabilityType_Two_en', multipleDisabilityType_Two_en);
    writeNotNull('MultipleDisabilityDegree_Two_en', multipleDisabilityDegree_Two_en);
    writeNotNull('MultipleDisabilityType_Three_en', multipleDisabilityType_Three_en);
    writeNotNull('MultipleDisabilityDegree_Three_en', multipleDisabilityDegree_Three_en);
    writeNotNull('BloodGroupID', bloodGroupID);
    writeNotNull('ChangeDoctorInfo', true);
    writeNotNull('DoctorRegistrationNoEnglish', doctorRegistrationNoEnglish);
    writeNotNull('DoctorRegistrationNoBangla', doctorRegistrationNoBangla);
    writeNotNull('DoctorNameBangla', doctorNameBangla);
    writeNotNull('DoctorNameEnglish', doctorNameEnglish);
    writeNotNull('ChangeAssistanceforPWDId', true);
    writeNotNull('AssistanceforPWDIds', assistanceforPWDIds);

    writeNotNull('DataEntryNameEnglish', dataEntryNameEnglish);
    writeNotNull('DataEntryNameBangla', dataEntryNameBangla);

    writeNotNull('UcdNo', userUcdNo);
    writeNotNull('OfficeUser', officeUser);
    writeNotNull('RoleId', userRoleId);

    return data;
  }

  @override
  String toString() {
    return 'ApiSaveOfficePwdData{viewOnly: $viewOnly, nameBng: $nameBng, nameEng: $nameEng, nationalityBng: $nationalityBng, nationalityEng: $nationalityEng, ethnicityCode: $ethnicityCode, ethnicityBng: $ethnicityBng, ethnicityEng: $ethnicityEng, mothersNameBng: $mothersNameBng, mothersNameEng: $mothersNameEng, fathersNameBng: $fathersNameBng, fathersNameEng: $fathersNameEng, spouseNameBng: $spouseNameBng, spouseNameEng: $spouseNameEng, guardianNameBng: $guardianNameBng, guardianNameEng: $guardianNameEng, providerNameBng: $providerNameBng, providerNameEng: $providerNameEng, providerRelationBng: $providerRelationBng, providerRelationEng: $providerRelationEng, guardianInfoMobile: $guardianInfoMobile, guardianinfoemail: $guardianinfoemail, dateOfBirth: $dateOfBirth, ageBng: $ageBng, ageEng: $ageEng, birthplaceCode: $birthplaceCode, birthplaceBng: $birthplaceBng, birthplaceEng: $birthplaceEng, familyMemberMaleBng: $familyMemberMaleBng, familyMemberMaleEng: $familyMemberMaleEng, familyMemberFemaleBng: $familyMemberFemaleBng, familyMemberFemaleEng: $familyMemberFemaleEng, familyMemberThirdGenderBng: $familyMemberThirdGenderBng, familyMemberThirdGenderEng: $familyMemberThirdGenderEng, totalFamilyMemberBng: $totalFamilyMemberBng, totalFamilyMemberEng: $totalFamilyMemberEng, nID: $nID, bRIS: $bRIS, permAddrDivisionCode: $permAddrDivisionCode, permAddrDivisionEng: $permAddrDivisionEng, permAddrDivisionBng: $permAddrDivisionBng, permAddrDistrictCode: $permAddrDistrictCode, permAddrDistrictEng: $permAddrDistrictEng, permAddrDistrictBng: $permAddrDistrictBng, permAddrMCUTypeEng: $permAddrMCUTypeEng, permAddrMCUTypeBng: $permAddrMCUTypeBng, permAddrCityMCUCode: $permAddrCityMCUCode, permAddrCityMCUEng: $permAddrCityMCUEng, permAddrCityMCUBng: $permAddrCityMCUBng, permAddrUMCode: $permAddrUMCode, permAddrUMEng: $permAddrUMEng, permAddrUMBng: $permAddrUMBng, permAddrCityWardCode: $permAddrCityWardCode, permAddrCityWardEng: $permAddrCityWardEng, permAddrCityWardBng: $permAddrCityWardBng, permAddrHouseBng: $permAddrHouseBng, permAddrHouseEng: $permAddrHouseEng, addressCheckBox: $addressCheckBox, presAddrDivisionCode: $presAddrDivisionCode, presAddrDivisionEng: $presAddrDivisionEng, presAddrDivisionBng: $presAddrDivisionBng, presAddrDistrictCode: $presAddrDistrictCode, presAddrDistrictEng: $presAddrDistrictEng, presAddrDistrictBng: $presAddrDistrictBng, presAddrMCUTypeEng: $presAddrMCUTypeEng, presAddrMCUTypeBng: $presAddrMCUTypeBng, presAddrCityMCUCode: $presAddrCityMCUCode, presAddrCityMCUEng: $presAddrCityMCUEng, presAddrCityMCUBng: $presAddrCityMCUBng, presAddrUMCode: $presAddrUMCode, presAddrUMEng: $presAddrUMEng, presAddrUMBng: $presAddrUMBng, presAddrCityWardCode: $presAddrCityWardCode, presAddrCityWardEng: $presAddrCityWardEng, presAddrCityWardBng: $presAddrCityWardBng, presAddrHouseBng: $presAddrHouseBng, presAddrHouseEng: $presAddrHouseEng, doneIntro: $doneIntro, genderId: $genderId, maritalId: $maritalId, religionId: $religionId, religionBng: $religionBng, religionEng: $religionEng, livingAreaId: $livingAreaId, livingGeoId: $livingGeoId, livingGeoBng: $livingGeoBng, livingGeoEng: $livingGeoEng, educationalStatusId: $educationalStatusId, educationalStatusBng: $educationalStatusBng, educationalStatusEng: $educationalStatusEng, disabilityCauseId: $disabilityCauseId, disabilityCauseBng: $disabilityCauseBng, disabilityCauseEng: $disabilityCauseEng, violenceDescriptionIds: $violenceDescriptionIds, violenceDescriptionEng: $violenceDescriptionEng, violenceDescriptionBng: $violenceDescriptionBng, serviceBenefitIds: $serviceBenefitIds, serviceBenefitBng: $serviceBenefitBng, serviceBenefitEng: $serviceBenefitEng, isRootless: $isRootless, isHouseOwner: $isHouseOwner, isFamilyDisability: $isFamilyDisability, isClubMemeber: $isClubMemeber, isDependent: $isDependent, isObtainedCertificate: $isObtainedCertificate, doneSection1: $doneSection1, professionIds: $professionIds, professionBng: $professionBng, professionEng: $professionEng, yearlyIncomeID: $yearlyIncomeID, doneSection2: $doneSection2, isdifficultToSee: $isdifficultToSee, isWearingSpectacles: $isWearingSpectacles, isdifficultToSeeDayorNight: $isdifficultToSeeDayorNight, isdifficultToHear: $isdifficultToHear, isHearingAid: $isHearingAid, isdifficultToWalk: $isdifficultToWalk, isdifficultTowearDress: $isdifficultTowearDress, isdifficultToMovingHands: $isdifficultToMovingHands, isdifficultToUndersatnd: $isdifficultToUndersatnd, isdifficultToSeatStnad: $isdifficultToSeatStnad, isSeeHearAnyExistance: $isSeeHearAnyExistance, isangryORbaseless: $isangryORbaseless, isdelayToUnderstandSpeech: $isdelayToUnderstandSpeech, isDifferentphysicalappearance: $isDifferentphysicalappearance, isDifficultToExpressmindState: $isDifficultToExpressmindState, isAnyEyecontact: $isAnyEyecontact, isBeingAlone: $isBeingAlone, isDifficultToPlayImaginaryGame: $isDifficultToPlayImaginaryGame, isExpressAnger: $isExpressAnger, urineorstool: $urineorstool, isProblemSpeaking: $isProblemSpeaking, isSleepingProblem: $isSleepingProblem, isProblemHitting: $isProblemHitting, isCryAlone: $isCryAlone, isRepeatedbehaviour: $isRepeatedbehaviour, isEpilepsy: $isEpilepsy, signatureFilePath: $signatureFilePath, isReUploadedSignature: $isReUploadedSignature, doneSection3: $doneSection3, previousDisabilityTypeId: $previousDisabilityTypeId, disabilityTypeId: $disabilityTypeId, txtDisabilityTypeBangla: $txtDisabilityTypeBangla, txtDisabilityTypeEnglish: $txtDisabilityTypeEnglish, degreeofDisabilityId: $degreeofDisabilityId, assistanceforPWDIds: $assistanceforPWDIds, bloodGroupID: $bloodGroupID, doctorRegistrationNoEnglish: $doctorRegistrationNoEnglish, doctorRegistrationNoBangla: $doctorRegistrationNoBangla, doctorNameBangla: $doctorNameBangla, doctorNameEnglish: $doctorNameEnglish, multipleDisabilityType_One_en: $multipleDisabilityType_One_en, multipleDisabilityDegree_One_en: $multipleDisabilityDegree_One_en, multipleDisabilityType_Two_en: $multipleDisabilityType_Two_en, multipleDisabilityDegree_Two_en: $multipleDisabilityDegree_Two_en, multipleDisabilityType_Three_en: $multipleDisabilityType_Three_en, multipleDisabilityDegree_Three_en: $multipleDisabilityDegree_Three_en, doneSection4: $doneSection4, formNoEnglish: $formNoEnglish, formNoBangla: $formNoBangla, photoNoEnglish: $photoNoEnglish, photoNoBangla: $photoNoBangla, photoCentreNoEnglish: $photoCentreNoEnglish, photoCentreNoBangla: $photoCentreNoBangla, photoDate: $photoDate, photoTime: $photoTime, photographerNameEnglish: $photographerNameEnglish, photographerNameBangla: $photographerNameBangla, dataEntryNameEnglish: $dataEntryNameEnglish, dataEntryNameBangla: $dataEntryNameBangla, doneSection5: $doneSection5, isPrintedEditRecord: $isPrintedEditRecord, formId: $formId, photoUrl: $photoUrl, isReUploadedPhoto: $isReUploadedPhoto, officeUser: $officeUser, userUcdNo: $userUcdNo, userRoleId: $userRoleId}';
  }

}