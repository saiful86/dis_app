// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_profile_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorProfileResponse _$DoctorProfileResponseFromJson(
        Map<String, dynamic> json) =>
    DoctorProfileResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      userEntity: json['Content'] == null
          ? null
          : UserProfileData.fromJson(json['Content'] as Map<String, dynamic>),
      sysMsg: json['SysMsg'] as String? ?? '',
    );

Map<String, dynamic> _$DoctorProfileResponseToJson(
    DoctorProfileResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Content'] = instance.userEntity;
  writeNotNull('SysMsg', instance.sysMsg);
  return val;
}
