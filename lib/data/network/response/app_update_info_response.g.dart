// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_update_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppUpdateInfoResponse _$AppUpdateInfoResponseFromJson(
        Map<String, dynamic> json) =>
    AppUpdateInfoResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      infoEntity: json['Content'] == null
          ? null
          : AppUpdateData.fromJson(json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AppUpdateInfoResponseToJson(
    AppUpdateInfoResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Content'] = instance.infoEntity;
  return val;
}
