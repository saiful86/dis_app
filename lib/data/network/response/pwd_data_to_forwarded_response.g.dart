// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwd_data_to_forwarded_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PwdDataForForwardedResponse _$PwdDataForForwardedResponseFromJson(
        Map<String, dynamic> json) =>
    PwdDataForForwardedResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      content: json['Content'] == null
          ? null
          : PwdRecordForForwardedData.fromJson(
              json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PwdDataForForwardedResponseToJson(
    PwdDataForForwardedResponse instance) {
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
