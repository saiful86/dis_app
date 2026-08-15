// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AreaDataResponse _$AreaDataResponseFromJson(Map<String, dynamic> json) =>
    AreaDataResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      divisions: (json['Division'] as List<dynamic>?)
          ?.map((e) => DivisionEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      districts: (json['District'] as List<dynamic>?)
          ?.map((e) => DistrictEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      mCUs: (json['MCU'] as List<dynamic>?)
          ?.map((e) => MCUEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      uMs: (json['UM'] as List<dynamic>?)
          ?.map((e) => UMEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      wards: (json['Ward'] as List<dynamic>?)
          ?.map((e) => WardEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      formEntities: (json['FormEntity'] as List<dynamic>?)
          ?.map((e) => FormDefaultEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AreaDataResponseToJson(AreaDataResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Division'] = instance.divisions;
  val['District'] = instance.districts;
  val['MCU'] = instance.mCUs;
  val['UM'] = instance.uMs;
  val['Ward'] = instance.wards;
  val['FormEntity'] = instance.formEntities;
  return val;
}
