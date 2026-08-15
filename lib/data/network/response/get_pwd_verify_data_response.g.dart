// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_pwd_verify_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPwdVerifyDataResponse _$GetPwdVerifyDataResponseFromJson(
        Map<String, dynamic> json) =>
    GetPwdVerifyDataResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      content: json['Content'] == null
          ? null
          : GetPwdVerifyData.fromJson(json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetPwdVerifyDataResponseToJson(
    GetPwdVerifyDataResponse instance) {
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
