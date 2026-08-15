// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_update_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppUpdateData _$AppUpdateDataFromJson(Map<String, dynamic> json) =>
    AppUpdateData(
      versionName: json['ReleaseName'] as String? ?? "",
      versionCode: (json['ReleaseVersion'] as num?)?.toInt() ?? 0,
      isSoftUpdate: json['IsSoftUpdate'] as bool? ?? false,
    );

Map<String, dynamic> _$AppUpdateDataToJson(AppUpdateData instance) =>
    <String, dynamic>{
      'ReleaseName': instance.versionName,
      'ReleaseVersion': instance.versionCode,
      'IsSoftUpdate': instance.isSoftUpdate,
    };
