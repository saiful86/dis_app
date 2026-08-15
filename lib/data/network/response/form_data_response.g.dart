// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'form_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FormDataResponse _$FormDataResponseFromJson(Map<String, dynamic> json) =>
    FormDataResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      commonResponseEntity: json['Content'] == null
          ? null
          : CommonResponseEntity.fromJson(
              json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FormDataResponseToJson(FormDataResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Content'] = instance.commonResponseEntity;
  return val;
}
