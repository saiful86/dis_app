// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'province.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProvinceEntity _$ProvinceEntityFromJson(Map<String, dynamic> json) =>
    ProvinceEntity(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['nama'] as String? ?? "",
    );

Map<String, dynamic> _$ProvinceEntityToJson(ProvinceEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama': instance.name,
    };
