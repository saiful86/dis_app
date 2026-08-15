// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwd_data_to_edit_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PwdDataToEditEntity _$PwdDataToEditEntityFromJson(Map<String, dynamic> json) =>
    PwdDataToEditEntity(
      formId: json['FormId'] as String? ?? "",
      nameBangla: json['NameBangla'] as String? ?? "",
      nameEnglish: json['NameEnglish'] as String? ?? "",
      fatherName: json['FatherName'] as String? ?? "",
      motherName: json['MotherName'] as String? ?? "",
    )..NIDBRIS = json['NIDBRIS'] as String?;

Map<String, dynamic> _$PwdDataToEditEntityToJson(
        PwdDataToEditEntity instance) =>
    <String, dynamic>{
      'NIDBRIS': instance.NIDBRIS,
      'FormId': instance.formId,
      'NameBangla': instance.nameBangla,
      'NameEnglish': instance.nameEnglish,
      'FatherName': instance.fatherName,
      'MotherName': instance.motherName,
    };
