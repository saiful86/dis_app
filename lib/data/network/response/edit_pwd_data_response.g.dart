// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_pwd_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditPwdDataResponse _$EditPwdDataResponseFromJson(Map<String, dynamic> json) =>
    EditPwdDataResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      content: json['Content'] == null
          ? null
          : EditPwdRecordData.fromJson(json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EditPwdDataResponseToJson(EditPwdDataResponse instance) {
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
