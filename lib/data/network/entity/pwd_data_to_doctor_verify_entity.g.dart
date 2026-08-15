// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwd_data_to_doctor_verify_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PwdDataToDoctorVerifyEntity _$PwdDataToDoctorVerifyEntityFromJson(
        Map<String, dynamic> json) =>
    PwdDataToDoctorVerifyEntity(
      formId: json['FormId'] as String? ?? "",
      nameBangla: json['NameBangla'] as String? ?? "",
      nameEnglish: json['NameEnglish'] as String? ?? "",
      fatherName: json['FatherName'] as String? ?? "",
      motherName: json['MotherName'] as String? ?? "",
    );

Map<String, dynamic> _$PwdDataToDoctorVerifyEntityToJson(
        PwdDataToDoctorVerifyEntity instance) =>
    <String, dynamic>{
      'FormId': instance.formId,
      'NameBangla': instance.nameBangla,
      'NameEnglish': instance.nameEnglish,
      'FatherName': instance.fatherName,
      'MotherName': instance.motherName,
    };
