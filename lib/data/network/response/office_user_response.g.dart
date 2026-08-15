// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'office_user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfficeUserResponse _$OfficeUserResponseFromJson(Map<String, dynamic> json) =>
    OfficeUserResponse(
      status: (json['Status'] as num?)?.toInt() ?? 0,
      message: json['Message'] as String? ?? "",
      content: json['Content'] == null
          ? null
          : OfficeUserEntity.fromJson(json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OfficeUserResponseToJson(OfficeUserResponse instance) =>
    <String, dynamic>{
      'Status': instance.status,
      'Message': instance.message,
      'Content': instance.content,
    };
