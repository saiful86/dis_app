// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'office_user_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfficeUserItemEntity _$OfficeUserItemEntityFromJson(
        Map<String, dynamic> json) =>
    OfficeUserItemEntity(
      userName: json['UserName'] as String? ?? "",
      sL: (json['SL'] as num?)?.toInt() ?? 0,
      mobileNumber: json['MobileNumber'] as String? ?? "",
      office: json['Office'] as String? ?? "",
    );

Map<String, dynamic> _$OfficeUserItemEntityToJson(
        OfficeUserItemEntity instance) =>
    <String, dynamic>{
      'UserName': instance.userName,
      'SL': instance.sL,
      'MobileNumber': instance.mobileNumber,
      'Office': instance.office,
    };
