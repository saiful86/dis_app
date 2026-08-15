// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'division.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DivisionEntity _$DivisionEntityFromJson(Map<String, dynamic> json) =>
    DivisionEntity(
      divisionId: (json['DivisionId'] as num?)?.toInt() ?? 0,
      divisionCode: json['DivisionCode'] as String? ?? "",
      divisionNameEng: json['DivisionNameEng'] as String? ?? "",
      divisionNameBng: json['DivisionNameBng'] as String? ?? "",
    );

Map<String, dynamic> _$DivisionEntityToJson(DivisionEntity instance) =>
    <String, dynamic>{
      'DivisionId': instance.divisionId,
      'DivisionCode': instance.divisionCode,
      'DivisionNameEng': instance.divisionNameEng,
      'DivisionNameBng': instance.divisionNameBng,
    };
