// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserEntity _$UserEntityFromJson(Map<String, dynamic> json) => UserEntity(
      userName: json['UserName'] as String? ?? "",
      id: (json['Id'] as num?)?.toInt() ?? 0,
      roleId: (json['RoleId'] as num?)?.toInt() ?? 0,
      roleName: json['RoleName'] as String? ?? "",
      email: json['Email'] as String? ?? "",
      phone: json['Phone'] as String? ?? "",
      name: json['Name'] as String? ?? "",
      divisionCode: json['DivisionCode'] as String? ?? "",
      divisionName: json['DivisionName'] as String? ?? "",
      districtCode: json['DistrictCode'] as String? ?? "",
      districtName: json['DistrictName'] as String? ?? "",
      mcuCode: json['McuCode'] as String? ?? "",
      mcuType: json['McuType'] as String? ?? "",
      mcuName: json['McuName'] as String? ?? "",
      umCode: json['UmCode'] as String? ?? "",
      umName: json['UmName'] as String? ?? "",
      umType: json['UmType'] as String? ?? "",
      ucdNo: json['UcdNo'] as String? ?? "",
      ucdName: json['UcdName'] as String? ?? "",
      photo: json['Photo'] as String? ?? '',
      doctorNameEn: json['DoctorNameEn'] as String?,
      doctorNameBn: json['DoctorNameBn'] as String?,
      registrationNumEn: json['RegistrationNumEn'] as String?,
      registrationNumBn: json['RegistrationNumBn'] as String?,
      designation: json['Designation'] as String?,
      workplace: json['Workplace'] as String?,
      mobile: json['Mobile'] as String?,
      photoData: json['PhotoData'] as String?,
      signatureData: json['SignatureData'] as String?,
      hasListForVarification: json['HasListForVarification'] as bool?,
    );

Map<String, dynamic> _$UserEntityToJson(UserEntity instance) =>
    <String, dynamic>{
      'UserName': instance.userName,
      'Id': instance.id,
      'RoleId': instance.roleId,
      'RoleName': instance.roleName,
      'Email': instance.email,
      'Phone': instance.phone,
      'Name': instance.name,
      'DivisionCode': instance.divisionCode,
      'DivisionName': instance.divisionName,
      'DistrictCode': instance.districtCode,
      'DistrictName': instance.districtName,
      'McuCode': instance.mcuCode,
      'McuType': instance.mcuType,
      'McuName': instance.mcuName,
      'UmCode': instance.umCode,
      'UmName': instance.umName,
      'UmType': instance.umType,
      'UcdNo': instance.ucdNo,
      'UcdName': instance.ucdName,
      'Photo': instance.photo,
      'DoctorNameEn': instance.doctorNameEn,
      'DoctorNameBn': instance.doctorNameBn,
      'RegistrationNumEn': instance.registrationNumEn,
      'RegistrationNumBn': instance.registrationNumBn,
      'Designation': instance.designation,
      'Workplace': instance.workplace,
      'Mobile': instance.mobile,
      'PhotoData': instance.photoData,
      'SignatureData': instance.signatureData,
          'HasListForVarification': instance.hasListForVarification,

    };
