// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'office_user_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfficeUserEntity _$OfficeUserEntityFromJson(Map<String, dynamic> json) =>
    OfficeUserEntity(
      recordsTotal: (json['RecordsTotal'] as num?)?.toInt() ?? 0,
      officeUserList: (json['OfficeUserList'] as List<dynamic>?)
          ?.map((e) => OfficeUserItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OfficeUserEntityToJson(OfficeUserEntity instance) =>
    <String, dynamic>{
      'RecordsTotal': instance.recordsTotal,
      'OfficeUserList': instance.officeUserList,
    };
