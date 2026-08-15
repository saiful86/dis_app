// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approved_pwd_record_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApprovedPwdRecordData _$ApprovedPwdRecordDataFromJson(
        Map<String, dynamic> json) =>
    ApprovedPwdRecordData(
      recordsTotal: (json['RecordsTotal'] as num?)?.toInt() ?? 0,
      dataList: (json['ApprovedPwdDataList'] as List<dynamic>?)
          ?.map((e) =>
              PwdDataToDoctorVerifyEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ApprovedPwdRecordDataToJson(
        ApprovedPwdRecordData instance) =>
    <String, dynamic>{
      'RecordsTotal': instance.recordsTotal,
      'ApprovedPwdDataList': instance.dataList,
    };
