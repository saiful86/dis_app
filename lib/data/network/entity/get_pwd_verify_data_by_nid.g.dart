// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_pwd_verify_data_by_nid.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPwdVerifyDataByNid _$GetPwdVerifyDataByNidFromJson(
        Map<String, dynamic> json) =>
    GetPwdVerifyDataByNid(
      name: json['name'] as String?,
      nameEn: json['nameEn'] as String?,
      mother: json['mother'] as String?,
      father: json['father'] as String?,
      spouse: json['spouse'] as String?,
      permanentAddress: json['permanentAddress'] == null
          ? null
          : Address.fromJson(json['permanentAddress'] as Map<String, dynamic>),
      presentAddress: json['presentAddress'] == null
          ? null
          : Address.fromJson(json['presentAddress'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetPwdVerifyDataByNidToJson(
        GetPwdVerifyDataByNid instance) =>
    <String, dynamic>{
      'name': instance.name,
      'nameEn': instance.nameEn,
      'mother': instance.mother,
      'father': instance.father,
      'spouse': instance.spouse,
      'permanentAddress': instance.permanentAddress,
      'presentAddress': instance.presentAddress,
    };

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
      division: json['division'] as String?,
      district: json['district'] as String?,
      rmo: json['rmo'] as String?,
      upozila: json['upozila'] as String?,
      unionOrWard: json['unionOrWard'] as String?,
      postOffice: json['postOffice'] as String?,
      postalCode: json['postalCode'] as String?,
      wardForUnionPorishod: json['wardForUnionPorishod'] as String?,
      additionalMouzaOrMoholla: json['additionalMouzaOrMoholla'] as String?,
      additionalVillageOrRoad: json['additionalVillageOrRoad'] as String?,
      homeOrHoldingNo: json['homeOrHoldingNo'] as String?,
      region: json['region'] as String?,
    );

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
      'division': instance.division,
      'district': instance.district,
      'rmo': instance.rmo,
      'upozila': instance.upozila,
      'unionOrWard': instance.unionOrWard,
      'postOffice': instance.postOffice,
      'postalCode': instance.postalCode,
      'wardForUnionPorishod': instance.wardForUnionPorishod,
      'additionalMouzaOrMoholla': instance.additionalMouzaOrMoholla,
      'additionalVillageOrRoad': instance.additionalVillageOrRoad,
      'homeOrHoldingNo': instance.homeOrHoldingNo,
      'region': instance.region,
    };
