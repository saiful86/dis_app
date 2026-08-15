// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dis_status_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DisStatusResponse _$DisStatusResponseFromJson(Map<String, dynamic> json) =>
    DisStatusResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      userEntities: (json['Content'] as List<dynamic>?)
          ?.map((e) => DisStatusEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DisStatusResponseToJson(DisStatusResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Content'] = instance.userEntities;
  return val;
}
