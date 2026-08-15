// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mcu.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MCUEntity _$MCUEntityFromJson(Map<String, dynamic> json) => MCUEntity(
      mCUId: (json['MCUId'] as num?)?.toInt() ?? 0,
      districtCode: json['DistrictCode'] as String? ?? "",
      mCUCode: json['MCUCode'] as String? ?? "",
      mCUNameEng: json['MCUNameEng'] as String? ?? "",
      mCUNameBng: json['MCUNameBng'] as String? ?? "",
      mCUType: json['MCUType'] as String? ?? "",
      uCDNameEng: json['UCDNameEng'] as String? ?? "",
      uCDNameBng: json['UCDNameBng'] as String? ?? "",
      isUCDMultiple: json['IsUCDMultiple'] as String? ?? "",
    );

Map<String, dynamic> _$MCUEntityToJson(MCUEntity instance) => <String, dynamic>{
      'MCUId': instance.mCUId,
      'DistrictCode': instance.districtCode,
      'MCUCode': instance.mCUCode,
      'MCUNameEng': instance.mCUNameEng,
      'MCUNameBng': instance.mCUNameBng,
      'MCUType': instance.mCUType,
      'UCDNameEng': instance.uCDNameEng,
      'UCDNameBng': instance.uCDNameBng,
      'IsUCDMultiple': instance.isUCDMultiple,
    };
