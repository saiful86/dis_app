// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwd_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PWDDataResponse _$PWDDataResponseFromJson(Map<String, dynamic> json) =>
    PWDDataResponse(
      status: (json['Status'] as num?)?.toInt() ?? 0,
      message: json['Message'] as String? ?? "",
      pwdDataEntity: json['Content'] == null
          ? null
          : PWDDataEntity.fromJson(json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PWDDataResponseToJson(PWDDataResponse instance) =>
    <String, dynamic>{
      'Status': instance.status,
      'Message': instance.message,
      'Content': instance.pwdDataEntity,
    };
