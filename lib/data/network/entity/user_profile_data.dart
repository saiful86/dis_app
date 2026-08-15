import 'package:json_annotation/json_annotation.dart';

part 'user_profile_data.g.dart';

@JsonSerializable()
class UserProfileData{

  @JsonKey(name:'Id')
  int? id;

  @JsonKey(name:'UserName')
  String? userName;

  @JsonKey(name:'RoleId')
  int? roleId;

  @JsonKey(name:'RoleName')
  String? roleName;

  @JsonKey(name:'Email')
  String? email;

  @JsonKey(name:'Phone')
  String? phone;

  @JsonKey(name:'Name')
  String? name;

  @JsonKey(name:'DivisionCode')
  String? divisionCode;

  @JsonKey(name:'DivisionName')
  String? divisionName;

  @JsonKey(name:'DistrictCode')
  String? districtCode;

  @JsonKey(name:'DistrictName')
  String? districtName;

  @JsonKey(name:'McuCode')
  String? mcuCode;

  @JsonKey(name:'McuType')
  String? mcuType;

  @JsonKey(name:'McuName')
  String? mcuName;

  @JsonKey(name:'UmCode')
  String? umCode;

  @JsonKey(name:'UmName')
  String? umName;

  @JsonKey(name:'UmType')
  String? umType;

  @JsonKey(name:'UcdNo')
  String? ucdNo;

  @JsonKey(name:'UcdName')
  String? ucdName;

  @JsonKey(name:'Address')
  String? address;

  @JsonKey(name:'Website')
  String? website;

  @JsonKey(name:'Photo')
  String? photo;

  @JsonKey(name:'Signature')
  String? signature;

  @JsonKey(name:'DoctorNameEn')
  String? doctorNameEn;

  @JsonKey(name:'DoctorNameBn')
  String? doctorNameBn;

  @JsonKey(name:'RegistrationNumEn')
  String? registrationNumEn;

  @JsonKey(name:'RegistrationNumBn')
  String? registrationNumBn;

  @JsonKey(name:'Designation')
  String? designation;

  @JsonKey(name:'Workplace')
  String? workplace;

  @JsonKey(name:'Mobile')
  String? mobile;

  @JsonKey(name:'PhotoData')
  String? photoData;

  @JsonKey(name:'SignatureData')
  String? signatureData;

  UserProfileData(
      {this.id = 0,
      this.userName = "",
      this.roleId = 0,
      this.roleName = "",
      this.email = "",
      this.phone = "",
      this.name = "",
      this.divisionCode = "",
      this.divisionName = "",
      this.districtCode = "",
      this.districtName = "",
      this.mcuCode = "",
      this.mcuType = "",
      this.mcuName = "",
      this.umCode = "",
      this.umName = "",
      this.umType = "",
      this.ucdNo = "",
      this.ucdName = "",
      this.address = "",
      this.website = "",
      this.photo = "",
      this.signature = "",
      this.doctorNameEn = "",
      this.doctorNameBn = "",
      this.registrationNumBn = "",
      this.registrationNumEn = "",
      this.designation = "",
      this.workplace = "",
      this.mobile = "",
      this.photoData = "",
      this.signatureData = "",
      });

  factory UserProfileData.fromJson(Map<String, dynamic> json) =>
      _$UserProfileDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileDataToJson(this);

  @override
  String toString() {
    return 'UserProfileData{id: $id, userName: $userName, roleId: $roleId, roleName: $roleName, email: $email, phone: $phone, name: $name, divisionCode: $divisionCode, divisionName: $divisionName, districtCode: $districtCode, districtName: $districtName, mcuCode: $mcuCode, mcuType: $mcuType, mcuName: $mcuName, umCode: $umCode, umName: $umName, umType: $umType, ucdNo: $ucdNo, ucdName: $ucdName, address: $address, website: $website, photo: $photo, signature: $signature, doctorNameEn: $doctorNameEn, doctorNameBn: $doctorNameBn, registrationNumEn: $registrationNumEn, registrationNumBn: $registrationNumBn, designation: $designation, workplace: $workplace, mobile: $mobile, photoData: $photoData, signatureData: $signatureData}';
  }
}