// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approved_pwd_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApprovedPwdDataResponse _$ApprovedPwdDataResponseFromJson(
        Map<String, dynamic> json) =>
    ApprovedPwdDataResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      content: json['Content'] == null
          ? null
          : ApprovedPwdRecordData.fromJson(
              json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ApprovedPwdDataResponseToJson(
    ApprovedPwdDataResponse instance) {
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
