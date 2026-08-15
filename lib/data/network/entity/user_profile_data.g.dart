// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfileData _$UserProfileDataFromJson(Map<String, dynamic> json) =>
    UserProfileData(
      id: (json['Id'] as num?)?.toInt() ?? 0,
      userName: json['UserName'] as String? ?? "",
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
      address: json['Address'] as String? ?? "",
      website: json['Website'] as String? ?? "",
      photo: json['Photo'] as String? ?? "",
      signature: json['Signature'] as String? ?? "",
      doctorNameEn: json['DoctorNameEn'] as String? ?? "",
      doctorNameBn: json['DoctorNameBn'] as String? ?? "",
      registrationNumBn: json['RegistrationNumBn'] as String? ?? "",
      registrationNumEn: json['RegistrationNumEn'] as String? ?? "",
      designation: json['Designation'] as String? ?? "",
      workplace: json['Workplace'] as String? ?? "",
      mobile: json['Mobile'] as String? ?? "",
      photoData: json['PhotoData'] as String? ?? "",
      signatureData: json['SignatureData'] as String? ?? "",
    );

Map<String, dynamic> _$UserProfileDataToJson(UserProfileData instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'UserName': instance.userName,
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
      'Address': instance.address,
      'Website': instance.website,
      'Photo': instance.photo,
      'Signature': instance.signature,
      'DoctorNameEn': instance.doctorNameEn,
      'DoctorNameBn': instance.doctorNameBn,
      'RegistrationNumEn': instance.registrationNumEn,
      'RegistrationNumBn': instance.registrationNumBn,
      'Designation': instance.designation,
      'Workplace': instance.workplace,
      'Mobile': instance.mobile,
      'PhotoData': instance.photoData,
      'SignatureData': instance.signatureData,
    };
