// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'form_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FormDefaultEntity _$FormDefaultEntityFromJson(Map<String, dynamic> json) =>
    FormDefaultEntity(
      pwdFormEntityId: (json['PwdFormEntityId'] as num?)?.toInt() ?? 0,
      elementId: json['ElementId'] as String? ?? "",
      elementOrder: json['ElementOrder'] as String? ?? "",
      elementTextEn: json['ElementTextEn'] as String? ?? "",
      elementTextBn: json['ElementTextBn'] as String? ?? "",
      elementTable: json['ElementTable'] as String? ?? "",
      status: (json['Status'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$FormDefaultEntityToJson(FormDefaultEntity instance) =>
    <String, dynamic>{
      'PwdFormEntityId': instance.pwdFormEntityId,
      'ElementId': instance.elementId,
      'ElementOrder': instance.elementOrder,
      'ElementTextEn': instance.elementTextEn,
      'ElementTextBn': instance.elementTextBn,
      'ElementTable': instance.elementTable,
      'Status': instance.status,
    };
