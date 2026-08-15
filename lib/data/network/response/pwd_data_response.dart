import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/network/entity/pwd_data.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pwd_data_response.g.dart';

@JsonSerializable()
class PWDDataResponse
    extends BaseTransformer<PWDDataResponse, PwdData> {

  @JsonKey(name: 'Status')
  int? status;

  @JsonKey(name: 'Message')
  String? message;

  @JsonKey(name: 'Content')
  PWDDataEntity? pwdDataEntity;

  PWDDataResponse({this.status=0, this.message="",this.pwdDataEntity});

  factory PWDDataResponse.fromJson(Map<String, dynamic> json) =>
      _$PWDDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PWDDataResponseToJson(this);

  @override
  PWDDataResponse restore(PwdData data) {
    return PWDDataResponse(
      pwdDataEntity: PWDDataEntity()
    );
  }

  @override
  PwdData transform() {

    return PwdData(
        nameBng:pwdDataEntity?.nameBangla??"",
        nameEng:pwdDataEntity?.nameEnglish??"",
        nationalityBng:pwdDataEntity?.nationalityBangla??"",
        nationalityEng:pwdDataEntity?.nationalityEnglish??"",
        ethnicityCode:pwdDataEntity?.ethnicityEnglish??"",
        mothersNameBng:pwdDataEntity?.mothersNameBangla??"",
        mothersNameEng:pwdDataEntity?.mothersNameEnglish??"",
        fathersNameBng:pwdDataEntity?.fathersNameBangla??"",
        fathersNameEng:pwdDataEntity?.fathersNameEnglish??"",
        spouseNameBng:pwdDataEntity?.spouseNameBangla??"",
        spouseNameEng:pwdDataEntity?.spouseNameEnglish??"",
        guardianNameBng:pwdDataEntity?.guardianNameBangla??"",
        guardianNameEng:pwdDataEntity?.guardianNameEnglish??"",
        providerNameBng:pwdDataEntity?.infoProviderNameBangla??"",
        providerNameEng:pwdDataEntity?.infoProviderNameEnglish??"",
        providerRelationBng:pwdDataEntity?.infoProviderRelationBangla??"",
        providerRelationEng:pwdDataEntity?.infoProviderRelationEnglish??"",
        guardianInfoMobile:pwdDataEntity?.guardianInfoMobile??"",
        guardianinfoemail:pwdDataEntity?.guardianInfoEmail??"",
        dateOfBirth:pwdDataEntity?.dateOfBirth??"",
        ageBng:pwdDataEntity?.ageBangla??"",
        ageEng:pwdDataEntity?.ageEnglish??"",
        birthplaceCode:pwdDataEntity?.birthplaceEnglish??"",
        familyMemberMaleBng:pwdDataEntity?.familyMemberMaleBangla??"",
        familyMemberMaleEng:pwdDataEntity?.familyMemberMaleEnglish??"",
        familyMemberFemaleBng:pwdDataEntity?.familyMemberFemaleBangla??"",
        familyMemberFemaleEng:pwdDataEntity?.familyMemberFemaleEnglish??"",
        familyMemberThirdGenderBng:pwdDataEntity?.familyMemberThirdGenderBangla??"",
        familyMemberThirdGenderEng:pwdDataEntity?.familyMemberThirdGenderEnglish??"",
        totalFamilyMemberBng:pwdDataEntity?.totalFamilyMemberBangla??"",
        totalFamilyMemberEng:pwdDataEntity?.totalFamilyMemberEnglish??"",
        nID:pwdDataEntity?.nID??"",
        bRIS:pwdDataEntity?.bRIS??"",
        permAddrDivisionCode:pwdDataEntity?.permAddrDivisionEnglish??"",
        permAddrDistrictCode:pwdDataEntity?.permAddrDistrictEnglish??"",
        permAddrMCUTypeEng:pwdDataEntity?.permAddrMCUTypeEnglish??"",
        permAddrMCUTypeBng:pwdDataEntity?.permAddrMCUTypeBangla??"",
        permAddrCityMCUCode:pwdDataEntity?.permAddrCityMCUEnglish??"",
        permAddrUMCode:pwdDataEntity?.permAddrUMEnglish??"",
        permAddrCityWardCode:pwdDataEntity?.permAddrCityWardEnglish??"",
        permAddrHouseBng:pwdDataEntity?.permAddrHouseEnglish??"",
        permAddrHouseEng:pwdDataEntity?.permAddrHouseEnglish??"",
        addressCheckBox:pwdDataEntity?.addressCheckBox??false,
        presAddrDivisionCode:pwdDataEntity?.presAddrDivisionEnglish??"",
        presAddrDistrictCode:pwdDataEntity?.presAddrDistrictEnglish??"",
        presAddrMCUTypeEng:pwdDataEntity?.presAddrMCUTypeEnglish??"",
        presAddrMCUTypeBng:pwdDataEntity?.presAddrMCUTypeBangla??"",
        presAddrCityMCUCode:pwdDataEntity?.presAddrCityMCUEnglish??"",
        presAddrUMCode:pwdDataEntity?.presAddrUMEnglish??"",
        presAddrCityWardCode:pwdDataEntity?.presAddrCityWardEnglish??"",
        presAddrHouseBng:pwdDataEntity?.presAddrHouseBangla??"",
        presAddrHouseEng:pwdDataEntity?.presAddrHouseEnglish??"",
        genderId:pwdDataEntity?.genderId??"",
        maritalId:pwdDataEntity?.maritalId??"",
        religionId:pwdDataEntity?.religionId??"",
        religionBng:pwdDataEntity?.txtReligionBangla??"",
        religionEng:pwdDataEntity?.txtReligionEnglish??"",
        livingAreaId:pwdDataEntity?.livingAreaId??"",
        livingGeoId:pwdDataEntity?.livingGeoId??"",
        livingGeoBng:pwdDataEntity?.txtLivingGeoBangla??"",
        livingGeoEng:pwdDataEntity?.txtLivingGeoEnglish??"",
        educationalStatusId:pwdDataEntity?.educationalStatusId??"",
        educationalStatusBng:pwdDataEntity?.txtEducationalStatusBangla??"",
        educationalStatusEng:pwdDataEntity?.txtEducationalStatusEnglish??"",
        disabilityCauseId:pwdDataEntity?.disabilityCauseId??"",
        disabilityCauseBng:pwdDataEntity?.txtDisabilityCauseBangla??"",
        disabilityCauseEng:pwdDataEntity?.txtDisabilityCauseEnglish??"",
        violenceDescriptionIds:pwdDataEntity?.violenceDescriptionIds??"",
        violenceDescriptionEng:pwdDataEntity?.txtViolenceDescriptionEnglish??"",
        violenceDescriptionBng:pwdDataEntity?.txtViolenceDescriptionBangla??"",
        serviceBenefitIds:pwdDataEntity?.serviceBenefitIds??"",
        serviceBenefitBng:pwdDataEntity?.txtServiceBenefitBangla??"",
        serviceBenefitEng:pwdDataEntity?.txtServiceBenefitEnglish??"",
        isRootless:pwdDataEntity?.isRootless??"",
        isHouseOwner:pwdDataEntity?.isHouseOwner??"",
        isFamilyDisability:pwdDataEntity?.isFamilyDisability??"",
        isClubMemeber:pwdDataEntity?.isClubMemeber??"",
        isDependent:pwdDataEntity?.isDependent??"",
        isObtainedCertificate:pwdDataEntity?.isObtainedCertificate??"",

        professionIds:pwdDataEntity?.professionIds??"",
        professionBng:pwdDataEntity?.txtProfessionBangla??"",
        professionEng:pwdDataEntity?.txtProfessionEnglish??"",
        yearlyIncomeID:pwdDataEntity?.yearlyIncomeID??"",

        isdifficultToSee:pwdDataEntity?.isdifficultToSee??"",
        isWearingSpectacles:pwdDataEntity?.isWearingSpectacles??"",
        isdifficultToSeeDayorNight:pwdDataEntity?.isdifficultToSeeDayorNight??"",
        isdifficultToHear:pwdDataEntity?.isdifficultToHear??"",
        isHearingAid:pwdDataEntity?.isHearingAid??"",
        isdifficultToWalk:pwdDataEntity?.isdifficultToWalk??"",
        isdifficultTowearDress:pwdDataEntity?.isdifficultTowearDress??"",
        isdifficultToMovingHands:pwdDataEntity?.isdifficultToMovingHands??"",
        isdifficultToUndersatnd:pwdDataEntity?.isdifficultToUndersatnd??"",
        isdifficultToSeatStnad:pwdDataEntity?.isdifficultToSeatStnad??"",
        isSeeHearAnyExistance:pwdDataEntity?.isSeeHearAnyExistance??"",
        isangryORbaseless:pwdDataEntity?.isangryORbaseless??"",
        isdelayToUnderstandSpeech:pwdDataEntity?.isdelayToUnderstandSpeech??"",
        isDifferentphysicalappearance:pwdDataEntity?.isDifferentphysicalappearance??"",
        isDifficultToExpressmindState:pwdDataEntity?.isDifficultToExpressmindState??"",
        isAnyEyecontact:pwdDataEntity?.isAnyEyecontact??"",
        isBeingAlone:pwdDataEntity?.isBeingAlone??"",
        isDifficultToPlayImaginaryGame:pwdDataEntity?.isDifficultToPlayImaginaryGame??"",
        isExpressAnger:pwdDataEntity?.isExpressAnger??"",
        urineorstool:pwdDataEntity?.urineorstool??"",
        isProblemSpeaking:pwdDataEntity?.isProblemSpeaking??"",
        isSleepingProblem:pwdDataEntity?.isSleepingProblem??"",
        isProblemHitting:pwdDataEntity?.isProblemHitting??"",
        isCryAlone:pwdDataEntity?.isCryAlone??"",
        isRepeatedbehaviour:pwdDataEntity?.isRepeatedbehaviour??"",
        isEpilepsy:pwdDataEntity?.isEpilepsy??"",
        signatureUrl:pwdDataEntity?.signatureUrl??"",
        disabilityTypeId:pwdDataEntity?.disabilityTypeId??"",
        disabilityTypeBng:pwdDataEntity?.txtDisabilityTypeBangla??"",
        disabilityTypeEng:pwdDataEntity?.txtDisabilityTypeEnglish??"",

        degreeofDisabilityId:pwdDataEntity?.degreeofDisabilityId??"",
        multipleDisabilityType_One_en:pwdDataEntity?.multipleDisabilityType_One_en??"",
        multipleDisabilityDegree_One_en:pwdDataEntity?.multipleDisabilityDegree_One_en??"",
        multipleDisabilityType_Two_en:pwdDataEntity?.multipleDisabilityType_Two_en??"",
        multipleDisabilityDegree_Two_en:pwdDataEntity?.multipleDisabilityDegree_Two_en??"",
        multipleDisabilityType_Three_en:pwdDataEntity?.multipleDisabilityType_Three_en??"",
        multipleDisabilityDegree_Three_en:pwdDataEntity?.multipleDisabilityDegree_Three_en??"",
        assistanceforPWDIds:pwdDataEntity?.assistanceforPWDIds??"",
        bloodGroupID:pwdDataEntity?.bloodGroupID??"",
        doctorNameBangla:pwdDataEntity?.doctorNameBangla??"",
        doctorNameEnglish:pwdDataEntity?.doctorNameEnglish??"",
        doctorRegistrationNoBangla:pwdDataEntity?.doctorRegistrationNoBangla??"",
        doctorRegistrationNoEnglish:pwdDataEntity?.doctorRegistrationNoEnglish??"",
        photoUrl:pwdDataEntity?.photoUrl??"",
        formNoEnglish:pwdDataEntity?.formNoEnglish??"",
        formNoBangla:pwdDataEntity?.formNoBangla??"",
        photoNoEnglish:pwdDataEntity?.photoNoEnglish??"",
        photoNoBangla:pwdDataEntity?.photoNoBangla??"",
        pPhotoCentreNoEnglish:pwdDataEntity?.photoCentreNoEnglish??"",
        pPhotoCentreNoBangla:pwdDataEntity?.photoCentreNoBangla??"",
        photoDate:pwdDataEntity?.photoDate??"",
        photoTime:pwdDataEntity?.photoTime??"",
        photographerNameEnglish:pwdDataEntity?.photographerNameEnglish??"",
        photographerNameBangla:pwdDataEntity?.photographerNameBangla??"",
        dataEntryNameEnglish:pwdDataEntity?.dataEntryNameEnglish??"",
        dataEntryNameBangla:pwdDataEntity?.dataEntryNameBangla??"",
        dateOfDeath:pwdDataEntity?.dateOfDeath??"",
        pwdDataStatus:pwdDataEntity?.pwdDataStatus??"",
        dataEntryOfficer:pwdDataEntity?.dataEntryOfficer??"",
        sSOfficer:pwdDataEntity?.sSOfficer??"",
        createdDate:pwdDataEntity?.createdDate??"",
        lastUpdatedBy:pwdDataEntity?.lastUpdatedBy??"",
        updatedDate:pwdDataEntity?.updatedDate??"",
        ucdNo:pwdDataEntity?.ucdNo??""
    );
  }
}
