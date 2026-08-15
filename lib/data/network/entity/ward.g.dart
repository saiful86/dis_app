// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WardEntity _$WardEntityFromJson(Map<String, dynamic> json) => WardEntity(
      wardId: (json['WardId'] as num?)?.toInt() ?? 0,
      districtCode: json['DistrictCode'] as String? ?? "",
      mCUCode: json['MCUCode'] as String? ?? "",
      uMCode: json['UMCode'] as String? ?? "",
      wardCode: json['WardCode'] as String? ?? "",
      wardNameEng: json['WardNameEng'] as String? ?? "",
      wardNameBng: json['WardNameBng'] as String? ?? "",
      uCDNo: json['UCDNo'] as String? ?? "",
      uCDNameEng: json['UCDNameEng'] as String? ?? "",
      cDNameBng: json['CDNameBng'] as String? ?? "",
    );

Map<String, dynamic> _$WardEntityToJson(WardEntity instance) =>
    <String, dynamic>{
      'WardId': instance.wardId,
      'DistrictCode': instance.districtCode,
      'MCUCode': instance.mCUCode,
      'UMCode': instance.uMCode,
      'WardCode': instance.wardCode,
      'WardNameEng': instance.wardNameEng,
      'WardNameBng': instance.wardNameBng,
      'UCDNo': instance.uCDNo,
      'UCDNameEng': instance.uCDNameEng,
      'CDNameBng': instance.cDNameBng,
    };
