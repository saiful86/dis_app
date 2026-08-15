// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwd_record_for_approval_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PwdRecordForApprovalData _$PwdRecordForApprovalDataFromJson(
        Map<String, dynamic> json) =>
    PwdRecordForApprovalData(
      recordsTotal: (json['RecordsTotal'] as num?)?.toInt() ?? 0,
      dataList: (json['PwdDataToApproveList'] as List<dynamic>?)
          ?.map((e) =>
              PwdDataToDoctorVerifyEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PwdRecordForApprovalDataToJson(
        PwdRecordForApprovalData instance) =>
    <String, dynamic>{
      'RecordsTotal': instance.recordsTotal,
      'PwdDataToApproveList': instance.dataList,
    };
