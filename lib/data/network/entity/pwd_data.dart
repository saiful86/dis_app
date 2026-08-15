
import 'package:json_annotation/json_annotation.dart';

part 'pwd_data.g.dart';

@JsonSerializable()
class PWDDataEntity {

  @JsonKey(name:'NameBangla')
  String? nameBangla;

  @JsonKey(name:'NameEnglish')
  String? nameEnglish;

  @JsonKey(name:'NationalityBangla')
  String? nationalityBangla;

  @JsonKey(name:'NationalityEnglish')
  String? nationalityEnglish;

  @JsonKey(name:'EthnicityBangla')
  String? ethnicityBangla;

  @JsonKey(name:'EthnicityEnglish')
  String? ethnicityEnglish;

  @JsonKey(name:'MothersNameBangla')
  String? mothersNameBangla;

  @JsonKey(name:'MothersNameEnglish')
  String? mothersNameEnglish;

  @JsonKey(name:'FathersNameBangla')
  String? fathersNameBangla;

  @JsonKey(name:'FathersNameEnglish')
  String? fathersNameEnglish;

  @JsonKey(name:'SpouseNameBangla')
  String? spouseNameBangla;

  @JsonKey(name:'SpouseNameEnglish')
  String? spouseNameEnglish;

  @JsonKey(name:'GuardianNameBangla')
  String? guardianNameBangla;

  @JsonKey(name:'GuardianNameEnglish')
  String? guardianNameEnglish;

  @JsonKey(name:'InfoProviderNameBangla')
  String? infoProviderNameBangla;

  @JsonKey(name:'InfoProviderNameEnglish')
  String? infoProviderNameEnglish;

  @JsonKey(name:'InfoProviderRelationBangla')
  String? infoProviderRelationBangla;

  @JsonKey(name:'InfoProviderRelationEnglish')
  String? infoProviderRelationEnglish;

  @JsonKey(name:'GuardianInfoMobile')
  String? guardianInfoMobile;

  @JsonKey(name:'GuardianInfoEmail')
  String? guardianInfoEmail;

  @JsonKey(name:'DateOfBirth')
  String? dateOfBirth;

  @JsonKey(name:'AgeBangla')
  String? ageBangla;

  @JsonKey(name:'AgeEnglish')
  String? ageEnglish;

  @JsonKey(name:'BirthplaceBangla')
  String? birthplaceBangla;

  @JsonKey(name:'BirthplaceEnglish')
  String? birthplaceEnglish;

  @JsonKey(name:'FamilyMemberMaleBangla')
  String? familyMemberMaleBangla;

  @JsonKey(name:'FamilyMemberMaleEnglish')
  String? familyMemberMaleEnglish;

  @JsonKey(name:'FamilyMemberFemaleBangla')
  String? familyMemberFemaleBangla;

  @JsonKey(name:'FamilyMemberFemaleEnglish')
  String? familyMemberFemaleEnglish;

  @JsonKey(name:'FamilyMemberThirdGenderBangla')
  String? familyMemberThirdGenderBangla;

  @JsonKey(name:'FamilyMemberThirdGenderEnglish')
  String? familyMemberThirdGenderEnglish;

  @JsonKey(name:'TotalFamilyMemberBangla')
  String? totalFamilyMemberBangla;

  @JsonKey(name:'TotalFamilyMemberEnglish')
  String? totalFamilyMemberEnglish;

  @JsonKey(name:'NID')
  String? nID;

  @JsonKey(name:'BRIS')
  String? bRIS;

  @JsonKey(name:'PermAddrDivisionBangla')
  String? permAddrDivisionBangla;

  @JsonKey(name:'PermAddrDivisionEnglish')
  String? permAddrDivisionEnglish;

  @JsonKey(name:'PermAddrDistrictBangla')
  String? permAddrDistrictBangla;

  @JsonKey(name:'PermAddrDistrictEnglish')
  String? permAddrDistrictEnglish;

  @JsonKey(name:'PermAddrMCUTypeBangla')
  String? permAddrMCUTypeBangla;

  @JsonKey(name:'PermAddrMCUTypeEnglish')
  String? permAddrMCUTypeEnglish;

  @JsonKey(name:'PermAddrCityMCUBangla')
  String? permAddrCityMCUBangla;

  @JsonKey(name:'PermAddrCityMCUEnglish')
  String? permAddrCityMCUEnglish;

  @JsonKey(name:'PermAddrUMBangla')
  String? permAddrUMBangla;

  @JsonKey(name:'PermAddrUMEnglish')
  String? permAddrUMEnglish;

  @JsonKey(name:'PermAddrCityWardBangla')
  String? permAddrCityWardBangla;

  @JsonKey(name:'PermAddrCityWardEnglish')
  String? permAddrCityWardEnglish;

  @JsonKey(name:'PermAddrHouseBangla')
  String? permAddrHouseBangla;

  @JsonKey(name:'PermAddrHouseEnglish')
  String? permAddrHouseEnglish;

  @JsonKey(name:'addressCheckBox')
  bool? addressCheckBox;

  @JsonKey(name:'PresAddrDivisionBangla')
  String? presAddrDivisionBangla;

  @JsonKey(name:'PresAddrDivisionEnglish')
  String? presAddrDivisionEnglish;

  @JsonKey(name:'PresAddrDistrictBangla')
  String? presAddrDistrictBangla;

  @JsonKey(name:'PresAddrDistrictEnglish')
  String? presAddrDistrictEnglish;

  @JsonKey(name:'PresAddrMCUTypeBangla')
  String? presAddrMCUTypeBangla;

  @JsonKey(name:'PresAddrMCUTypeEnglish')
  String? presAddrMCUTypeEnglish;

  @JsonKey(name:'PresAddrCityMCUBangla')
  String? presAddrCityMCUBangla;

  @JsonKey(name:'PresAddrCityMCUEnglish')
  String? presAddrCityMCUEnglish;

  @JsonKey(name:'PresAddrUMBangla')
  String? presAddrUMBangla;

  @JsonKey(name:'PresAddrUMEnglish')
  String? presAddrUMEnglish;

  @JsonKey(name:'PresAddrCityWardBangla')
  String? presAddrCityWardBangla;

  @JsonKey(name:'PresAddrCityWardEnglish')
  String? presAddrCityWardEnglish;

  @JsonKey(name:'PresAddrHouseBangla')
  String? presAddrHouseBangla;

  @JsonKey(name:'PresAddrHouseEnglish')
  String? presAddrHouseEnglish;

  @JsonKey(name:'GenderId')
  String? genderId;

  @JsonKey(name:'MaritalId')
  String? maritalId;

  @JsonKey(name:'ReligionId')
  String? religionId;

  @JsonKey(name:'txtReligionBangla')
  String? txtReligionBangla;

  @JsonKey(name:'txtReligionEnglish')
  String? txtReligionEnglish;

  @JsonKey(name:'LivingAreaId')
  String? livingAreaId;

  @JsonKey(name:'LivingGeoId')
  String? livingGeoId;

  @JsonKey(name:'txtLivingGeoBangla')
  String? txtLivingGeoBangla;

  @JsonKey(name:'txtLivingGeoEnglish')
  String? txtLivingGeoEnglish;

  @JsonKey(name:'EducationalStatusId')
  String? educationalStatusId;

  @JsonKey(name:'txtEducationalStatusBangla')
  String? txtEducationalStatusBangla;

  @JsonKey(name:'txtEducationalStatusEnglish')
  String? txtEducationalStatusEnglish;

  @JsonKey(name:'DisabilityCauseId')
  String? disabilityCauseId;

  @JsonKey(name:'txtDisabilityCauseBangla')
  String? txtDisabilityCauseBangla;

  @JsonKey(name:'txtDisabilityCauseEnglish')
  String? txtDisabilityCauseEnglish;

  @JsonKey(name:'ViolenceDescriptionIds')
  String? violenceDescriptionIds;

  @JsonKey(name:'txtViolenceDescriptionEnglish')
  String? txtViolenceDescriptionEnglish;

  @JsonKey(name:'txtViolenceDescriptionBangla')
  String? txtViolenceDescriptionBangla;

  @JsonKey(name:'ServiceBenefitIds')
  String? serviceBenefitIds;

  @JsonKey(name:'txtServiceBenefitBangla')
  String? txtServiceBenefitBangla;

  @JsonKey(name:'txtServiceBenefitEnglish')
  String? txtServiceBenefitEnglish;

  @JsonKey(name:'isRootless')
  String? isRootless;

  @JsonKey(name:'isHouseOwner')
  String? isHouseOwner;

  @JsonKey(name:'isFamilyDisability')
  String? isFamilyDisability;

  @JsonKey(name:'isClubMemeber')
  String? isClubMemeber;

  @JsonKey(name:'isDependent')
  String? isDependent;

  @JsonKey(name:'isObtainedCertificate')
  String? isObtainedCertificate;

  @JsonKey(name:'ProfessionIds')
  String? professionIds;

  @JsonKey(name:'txtProfessionBangla')
  String? txtProfessionBangla;

  @JsonKey(name:'txtProfessionEnglish')
  String? txtProfessionEnglish;

  @JsonKey(name:'YearlyIncomeID')
  String? yearlyIncomeID;

  @JsonKey(name:'isdifficultToSee')
  String? isdifficultToSee;

  @JsonKey(name:'isWearingSpectacles')
  String? isWearingSpectacles;

  @JsonKey(name:'isdifficultToSeeDayorNight')
  String? isdifficultToSeeDayorNight;

  @JsonKey(name:'isdifficultToHear')
  String? isdifficultToHear;

  @JsonKey(name:'isHearingAid')
  String? isHearingAid;

  @JsonKey(name:'isdifficultToWalk')
  String? isdifficultToWalk;

  @JsonKey(name:'isdifficultTowearDress')
  String? isdifficultTowearDress;

  @JsonKey(name:'isdifficultToMovingHands')
  String? isdifficultToMovingHands;

  @JsonKey(name:'isdifficultToUndersatnd')
  String? isdifficultToUndersatnd;

  @JsonKey(name:'isdifficultToSeatStnad')
  String? isdifficultToSeatStnad;

  @JsonKey(name:'isSeeHearAnyExistance')
  String? isSeeHearAnyExistance;

  @JsonKey(name:'isangryORbaseless')
  String? isangryORbaseless;

  @JsonKey(name:'isdelayToUnderstandSpeech')
  String? isdelayToUnderstandSpeech;

  @JsonKey(name:'isDifferentphysicalappearance')
  String? isDifferentphysicalappearance;

  @JsonKey(name:'isDifficultToExpressmindState')
  String? isDifficultToExpressmindState;

  @JsonKey(name:'isAnyEyecontact')
  String? isAnyEyecontact;

  @JsonKey(name:'isBeingAlone')
  String? isBeingAlone;

  @JsonKey(name:'isDifficultToPlayImaginaryGame')
  String? isDifficultToPlayImaginaryGame;

  @JsonKey(name:'isExpressAnger')
  String? isExpressAnger;

  @JsonKey(name:'urineorstool')
  String? urineorstool;

  @JsonKey(name:'isProblemSpeaking')
  String? isProblemSpeaking;

  @JsonKey(name:'isSleepingProblem')
  String? isSleepingProblem;

  @JsonKey(name:'isProblemHitting')
  String? isProblemHitting;

  @JsonKey(name:'isCryAlone')
  String? isCryAlone;

  @JsonKey(name:'isRepeatedbehaviour')
  String? isRepeatedbehaviour;

  @JsonKey(name:'isEpilepsy')
  String? isEpilepsy;

  @JsonKey(name:'SignatureUrl')
  String? signatureUrl;

  @JsonKey(name:'DisabilityTypeId')
  String? disabilityTypeId;

  @JsonKey(name:'txtDisabilityTypeBangla')
  String? txtDisabilityTypeBangla;

  @JsonKey(name:'txtDisabilityTypeEnglish')
  String? txtDisabilityTypeEnglish;

  @JsonKey(name:'DegreeofDisabilityId')
  String? degreeofDisabilityId;

  @JsonKey(name:'MultipleDisabilityType_One_en')
  String? multipleDisabilityType_One_en;

  @JsonKey(name:'MultipleDisabilityDegree_One_en')
  String? multipleDisabilityDegree_One_en;

  @JsonKey(name:'MultipleDisabilityType_Two_en')
  String? multipleDisabilityType_Two_en;

  @JsonKey(name:'MultipleDisabilityDegree_Two_en')
  String? multipleDisabilityDegree_Two_en;

  @JsonKey(name:'MultipleDisabilityType_Three_en')
  String? multipleDisabilityType_Three_en;

  @JsonKey(name:'MultipleDisabilityDegree_Three_en')
  String? multipleDisabilityDegree_Three_en;

  @JsonKey(name:'AssistanceforPWDIds')
  String? assistanceforPWDIds;

  @JsonKey(name:'BloodGroupID')
  String? bloodGroupID;

  @JsonKey(name:'DoctorNameBangla')
  String? doctorNameBangla;

  @JsonKey(name:'DoctorNameEnglish')
  String? doctorNameEnglish;

  @JsonKey(name:'DoctorRegistrationNoBangla')
  String? doctorRegistrationNoBangla;

  @JsonKey(name:'DoctorRegistrationNoEnglish')
  String? doctorRegistrationNoEnglish;

  @JsonKey(name:'PhotoUrl')
  String? photoUrl;

  @JsonKey(name:'FormNoEnglish')
  String? formNoEnglish;

  @JsonKey(name:'FormNoBangla')
  String? formNoBangla;

  @JsonKey(name:'PhotoNoEnglish')
  String? photoNoEnglish;

  @JsonKey(name:'PhotoNoBangla')
  String? photoNoBangla;

  @JsonKey(name:'PhotoCentreNoEnglish')
  String? photoCentreNoEnglish;

  @JsonKey(name:'PhotoCentreNoBangla')
  String? photoCentreNoBangla;

  @JsonKey(name:'PhotoDate')
  String? photoDate;

  @JsonKey(name:'PhotoTime')
  String? photoTime;

  @JsonKey(name:'PhotographerNameEnglish')
  String? photographerNameEnglish;

  @JsonKey(name:'PhotographerNameBangla')
  String? photographerNameBangla;

  @JsonKey(name:'DataEntryNameEnglish')
  String? dataEntryNameEnglish;

  @JsonKey(name:'DataEntryNameBangla')
  String? dataEntryNameBangla;

  @JsonKey(name:'DateOfDeath')
  String? dateOfDeath;

  @JsonKey(name:'PwdDataStatus')
  String? pwdDataStatus;

  @JsonKey(name:'DataEntryOfficer')
  String? dataEntryOfficer;

  @JsonKey(name:'SSOfficer')
  String? sSOfficer;

  @JsonKey(name:'CreatedDate')
  String? createdDate;

  @JsonKey(name:'LastUpdatedBy')
  String? lastUpdatedBy;

  @JsonKey(name:'UpdatedDate')
  String? updatedDate;

  @JsonKey(name:'UcdNo')
  String? ucdNo;


  PWDDataEntity({
      this.nameBangla="",
      this.nameEnglish="",
      this.nationalityBangla="",
      this.nationalityEnglish="",
      this.ethnicityBangla="",
      this.ethnicityEnglish="",
      this.mothersNameBangla="",
      this.mothersNameEnglish="",
      this.fathersNameBangla="",
      this.fathersNameEnglish="",
      this.spouseNameBangla="",
      this.spouseNameEnglish="",
      this.guardianNameBangla="",
      this.guardianNameEnglish="",
      this.infoProviderNameBangla="",
      this.infoProviderNameEnglish="",
      this.infoProviderRelationBangla="",
      this.infoProviderRelationEnglish="",
      this.guardianInfoMobile="",
      this.guardianInfoEmail="",
      this.dateOfBirth='',
      this.ageBangla="",
      this.ageEnglish="",
      this.birthplaceBangla="",
      this.birthplaceEnglish="",
      this.familyMemberMaleBangla="",
      this.familyMemberMaleEnglish="",
      this.familyMemberFemaleBangla="",
      this.familyMemberFemaleEnglish="",
      this.familyMemberThirdGenderBangla="",
      this.familyMemberThirdGenderEnglish="",
      this.totalFamilyMemberBangla="",
      this.totalFamilyMemberEnglish="",
      this.nID="",
      this.bRIS="",
      this.permAddrDivisionBangla="",
      this.permAddrDivisionEnglish="",
      this.permAddrDistrictBangla="",
      this.permAddrDistrictEnglish="",
      this.permAddrMCUTypeBangla="",
      this.permAddrMCUTypeEnglish="",
      this.permAddrCityMCUBangla="",
      this.permAddrCityMCUEnglish="",
      this.permAddrUMBangla="",
      this.permAddrUMEnglish="",
      this.permAddrCityWardBangla="",
      this.permAddrCityWardEnglish="",
      this.permAddrHouseBangla="",
      this.permAddrHouseEnglish="",
      this.addressCheckBox=false,
      this.presAddrDivisionBangla="",
      this.presAddrDivisionEnglish="",
      this.presAddrDistrictBangla="",
      this.presAddrDistrictEnglish="",
      this.presAddrMCUTypeBangla="",
      this.presAddrMCUTypeEnglish="",
      this.presAddrCityMCUBangla="",
      this.presAddrCityMCUEnglish="",
      this.presAddrUMBangla="",
      this.presAddrUMEnglish="",
      this.presAddrCityWardBangla="",
      this.presAddrCityWardEnglish="",
      this.presAddrHouseBangla="",
      this.presAddrHouseEnglish="",
      this.genderId="",
      this.maritalId="",
      this.religionId="",
      this.txtReligionBangla="",
      this.txtReligionEnglish="",
      this.livingAreaId="",
      this.livingGeoId="",
      this.txtLivingGeoBangla="",
      this.txtLivingGeoEnglish="",
      this.educationalStatusId="",
      this.txtEducationalStatusBangla="",
      this.txtEducationalStatusEnglish="",
      this.disabilityCauseId="",
      this.txtDisabilityCauseBangla="",
      this.txtDisabilityCauseEnglish="",
      this.violenceDescriptionIds="",
      this.txtViolenceDescriptionEnglish="",
      this.txtViolenceDescriptionBangla="",
      this.serviceBenefitIds="",
      this.txtServiceBenefitBangla="",
      this.txtServiceBenefitEnglish="",
      this.isRootless="",
      this.isHouseOwner="",
      this.isFamilyDisability="",
      this.isClubMemeber="",
      this.isDependent="",
      this.isObtainedCertificate="",
      this.professionIds="",
      this.txtProfessionBangla="",
      this.txtProfessionEnglish="",
      this.yearlyIncomeID="",
      this.isdifficultToSee="",
      this.isWearingSpectacles="",
      this.isdifficultToSeeDayorNight="",
      this.isdifficultToHear="",
      this.isHearingAid="",
      this.isdifficultToWalk="",
      this.isdifficultTowearDress="",
      this.isdifficultToMovingHands="",
      this.isdifficultToUndersatnd="",
      this.isdifficultToSeatStnad="",
      this.isSeeHearAnyExistance="",
      this.isangryORbaseless="",
      this.isdelayToUnderstandSpeech="",
      this.isDifferentphysicalappearance="",
      this.isDifficultToExpressmindState="",
      this.isAnyEyecontact="",
      this.isBeingAlone="",
      this.isDifficultToPlayImaginaryGame="",
      this.isExpressAnger="",
      this.urineorstool="",
      this.isProblemSpeaking="",
      this.isSleepingProblem="",
      this.isProblemHitting="",
      this.isCryAlone="",
      this.isRepeatedbehaviour="",
      this.isEpilepsy="",
      this.signatureUrl="",
      this.disabilityTypeId="",
      this.txtDisabilityTypeBangla="",
      this.txtDisabilityTypeEnglish="",
      this.degreeofDisabilityId="",
      this.multipleDisabilityType_One_en="",
      this.multipleDisabilityDegree_One_en="",
      this.multipleDisabilityType_Two_en="",
      this.multipleDisabilityDegree_Two_en="",
      this.multipleDisabilityType_Three_en="",
      this.multipleDisabilityDegree_Three_en="",
      this.assistanceforPWDIds="",
      this.bloodGroupID="",
      this.doctorNameBangla="",
      this.doctorNameEnglish="",
      this.doctorRegistrationNoBangla="",
      this.doctorRegistrationNoEnglish="",
      this.photoUrl="",
      this.formNoEnglish="",
      this.formNoBangla="",
      this.photoNoEnglish="",
      this.photoNoBangla="",
      this.photoCentreNoEnglish="",
      this.photoCentreNoBangla="",
      this.photoDate="",
      this.photoTime="",
      this.photographerNameEnglish="",
      this.photographerNameBangla="",
      this.dataEntryNameEnglish="",
      this.dataEntryNameBangla="",
      this.dateOfDeath="",
      this.pwdDataStatus="",
      this.dataEntryOfficer="",
      this.sSOfficer="",
      this.createdDate="",
      this.lastUpdatedBy="",
      this.updatedDate="",
      this.ucdNo=""});

  factory PWDDataEntity.fromJson(Map<String, dynamic> json) =>
      _$PWDDataEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PWDDataEntityToJson(this);


}