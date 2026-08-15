// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dis_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DisStatusEntity _$DisStatusEntityFromJson(Map<String, dynamic> json) =>
    DisStatusEntity(
      gender: json['Sex'] as String? ?? '',
      totalNo: (json['SexTotal'] as num?)?.toInt() ?? 0,
      autism: (json['Autism'] as num?)?.toInt() ?? 0,
      physicalDisability: (json['PhysicalDisability'] as num?)?.toInt() ?? 0,
      longtermmentalillnessDisability:
          (json['LongtermmentalillnessDisability'] as num?)?.toInt() ?? 0,
      visualDisability: (json['VisualDisability'] as num?)?.toInt() ?? 0,
      vocalDisability: (json['VocalDisability'] as num?)?.toInt() ?? 0,
      intellectualDisability:
          (json['IntellectualDisability'] as num?)?.toInt() ?? 0,
      hearingDisability: (json['HearingDisability'] as num?)?.toInt() ?? 0,
      hearingandVisualDisability:
          (json['HearingandVisualDisability'] as num?)?.toInt() ?? 0,
      cerebralPalsy: (json['CerebralPalsy'] as num?)?.toInt() ?? 0,
      multipleDisability: (json['MultipleDisability'] as num?)?.toInt() ?? 0,
      downSyndrome: (json['DownSyndrome'] as num?)?.toInt() ?? 0,
      others: (json['Others'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$DisStatusEntityToJson(DisStatusEntity instance) =>
    <String, dynamic>{
      'Sex': instance.gender,
      'Autism': instance.autism,
      'PhysicalDisability': instance.physicalDisability,
      'LongtermmentalillnessDisability':
          instance.longtermmentalillnessDisability,
      'VisualDisability': instance.visualDisability,
      'VocalDisability': instance.vocalDisability,
      'IntellectualDisability': instance.intellectualDisability,
      'HearingDisability': instance.hearingDisability,
      'HearingandVisualDisability': instance.hearingandVisualDisability,
      'CerebralPalsy': instance.cerebralPalsy,
      'MultipleDisability': instance.multipleDisability,
      'DownSyndrome': instance.downSyndrome,
      'Others': instance.others,
      'SexTotal': instance.totalNo,
    };
