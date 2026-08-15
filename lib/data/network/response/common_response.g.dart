// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommonDataResponse _$CommonDataResponseFromJson(Map<String, dynamic> json) =>
    CommonDataResponse(
      status: (json['Status'] as num?)?.toInt() ?? 0,
      message: json['Message'] as String? ?? "",
    );

Map<String, dynamic> _$CommonDataResponseToJson(CommonDataResponse instance) =>
    <String, dynamic>{
      'Status': instance.status,
      'Message': instance.message,
    };
