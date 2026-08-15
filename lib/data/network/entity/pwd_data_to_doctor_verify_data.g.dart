// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwd_data_to_doctor_verify_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PwdDataToDoctorVerifyData _$PwdDataToDoctorVerifyDataFromJson(
        Map<String, dynamic> json) =>
    PwdDataToDoctorVerifyData(
      recordsTotal: (json['RecordsTotal'] as num?)?.toInt() ?? 0,
      dataList: (json['PwdDataToDoctorVerifyList'] as List<dynamic>?)
          ?.map((e) =>
              PwdDataToDoctorVerifyEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PwdDataToDoctorVerifyDataToJson(
        PwdDataToDoctorVerifyData instance) =>
    <String, dynamic>{
      'RecordsTotal': instance.recordsTotal,
      'PwdDataToDoctorVerifyList': instance.dataList,
    };
