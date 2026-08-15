// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'um.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UMEntity _$UMEntityFromJson(Map<String, dynamic> json) => UMEntity(
      uMId: (json['UMId'] as num?)?.toInt() ?? 0,
      districtCode: json['DistrictCode'] as String? ?? "",
      mCUCode: json['MCUCode'] as String? ?? "",
      uMCode: json['UMCode'] as String? ?? "",
      uMNameEng: json['UMNameEng'] as String? ?? "",
      uMNameBng: json['UMNameBng'] as String? ?? "",
      uMType: json['UMType'] as String? ?? "",
      uCDNo: json['UCDNo'] as String? ?? "",
      uCDNameEng: json['UCDNameEng'] as String? ?? "",
      uCDNameBng: json['UCDNameBng'] as String? ?? "",
    );

Map<String, dynamic> _$UMEntityToJson(UMEntity instance) => <String, dynamic>{
      'UMId': instance.uMId,
      'DistrictCode': instance.districtCode,
      'MCUCode': instance.mCUCode,
      'UMCode': instance.uMCode,
      'UMNameEng': instance.uMNameEng,
      'UMNameBng': instance.uMNameBng,
      'UMType': instance.uMType,
      'UCDNo': instance.uCDNo,
      'UCDNameEng': instance.uCDNameEng,
      'UCDNameBng': instance.uCDNameBng,
    };
