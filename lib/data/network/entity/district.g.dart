// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'district.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DistrictEntity _$DistrictEntityFromJson(Map<String, dynamic> json) =>
    DistrictEntity(
      districtId: (json['DistrictId'] as num?)?.toInt() ?? 0,
      divisionCode: json['DivisionCode'] as String? ?? "",
      districtCode: json['DistrictCode'] as String? ?? "",
      districtNameEng: json['DistrictNameEng'] as String? ?? "",
      districtNameBng: json['DistrictNameBng'] as String? ?? "",
    );

Map<String, dynamic> _$DistrictEntityToJson(DistrictEntity instance) =>
    <String, dynamic>{
      'DistrictId': instance.districtId,
      'DivisionCode': instance.divisionCode,
      'DistrictCode': instance.districtCode,
      'DistrictNameEng': instance.districtNameEng,
      'DistrictNameBng': instance.districtNameBng,
    };
