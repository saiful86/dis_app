import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class UserEntity {

  @JsonKey(name: "UserName")
  final String? userName;

  @JsonKey(name: "Id")
  final int? id;

  @JsonKey(name: "RoleId")
  final int? roleId;

  @JsonKey(name: "RoleName")
  final String? roleName;

  @JsonKey(name: "Email")
  final String? email;

  @JsonKey(name: "Phone")
  final String? phone;

  @JsonKey(name: "Name")
  final String? name;

  @JsonKey(name: "DivisionCode")
  final String? divisionCode;

  @JsonKey(name: "DivisionName")
  final String? divisionName;

  @JsonKey(name: "DistrictCode")
  final String? districtCode;

  @JsonKey(name: "DistrictName")
  final String? districtName;

  @JsonKey(name: "McuCode")
  final String? mcuCode;

  @JsonKey(name: "McuType")
  final String? mcuType;

  @JsonKey(name: "McuName")
  final String? mcuName;

  @JsonKey(name: "UmCode")
  final String? umCode;

  @JsonKey(name: "UmName")
  final String? umName;

  @JsonKey(name: "UmType")
  final String? umType;

  @JsonKey(name: "UcdNo")
  final String? ucdNo;

  @JsonKey(name: "UcdName")
  final String? ucdName;

  @JsonKey(name: "Photo")
  final String? photo;

  @JsonKey(name: "DoctorNameEn")
  final String? doctorNameEn;

  @JsonKey(name: "DoctorNameBn")
  final String? doctorNameBn;

  @JsonKey(name: "RegistrationNumEn")
  final String? registrationNumEn;

  @JsonKey(name: "RegistrationNumBn")
  final String? registrationNumBn;

  @JsonKey(name: "Designation")
  final String? designation;

  @JsonKey(name: "Workplace")
  final String? workplace;

  @JsonKey(name: "Mobile")
  final String? mobile;

  @JsonKey(name: "PhotoData")
  final String? photoData;

  @JsonKey(name: "SignatureData")
  final String? signatureData;

  @JsonKey(name: "HasListForVarification")
  final bool? hasListForVarification;

  UserEntity({
    this.userName = "",
    this.id = 0,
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
    this.photo = '',
    this.doctorNameEn,
    this.doctorNameBn,
    this.registrationNumEn,
    this.registrationNumBn,
    this.designation,
    this.workplace,
    this.mobile,
    this.photoData,
    this.signatureData,
    this.hasListForVarification = false
  }); //UserEntity({this.id, this.name});

  factory UserEntity.fromJson(Map<String, dynamic> json) =>
      _$UserEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserEntityToJson(this);
}
