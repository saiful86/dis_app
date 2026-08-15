// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwd_data_to_doctor_verify_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PwdDataToDoctorVerifyResponse _$PwdDataToDoctorVerifyResponseFromJson(
        Map<String, dynamic> json) =>
    PwdDataToDoctorVerifyResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      content: json['Content'] == null
          ? null
          : PwdDataToDoctorVerifyData.fromJson(
              json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PwdDataToDoctorVerifyResponseToJson(
    PwdDataToDoctorVerifyResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Content'] = instance.content;
  return val;
}
