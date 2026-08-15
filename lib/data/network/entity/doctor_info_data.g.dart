// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_info_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorInfoData _$DoctorInfoDataFromJson(Map<String, dynamic> json) =>
    DoctorInfoData(
      registrationCodeEn: json['RegistrationCodeEn'] as String? ?? "",
      registrationCodeBn: json['RegistrationCodeBn'] as String? ?? "",
      doctorNameEn: json['DoctorNameEn'] as String? ?? "",
      doctorNameBn: json['DoctorNameBn'] as String? ?? "",
    );

Map<String, dynamic> _$DoctorInfoDataToJson(DoctorInfoData instance) =>
    <String, dynamic>{
      'RegistrationCodeEn': instance.registrationCodeEn,
      'RegistrationCodeBn': instance.registrationCodeBn,
      'DoctorNameEn': instance.doctorNameEn,
      'DoctorNameBn': instance.doctorNameBn,
    };
