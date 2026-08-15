// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_pwd_verify_data_by_nid_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPwdVerifyDataByNidResponse _$GetPwdVerifyDataByNidResponseFromJson(
        Map<String, dynamic> json) =>
    GetPwdVerifyDataByNidResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      content: json['Content'] == null
          ? null
          : GetPwdVerifyDataByNid.fromJson(
              json['Content'] as Map<String, dynamic>),
      SysMsg: json['SysMsg'] as String? ?? '',
    );

Map<String, dynamic> _$GetPwdVerifyDataByNidResponseToJson(
    GetPwdVerifyDataByNidResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Content'] = instance.content;
  writeNotNull('SysMsg', instance.SysMsg);
  return val;
}
