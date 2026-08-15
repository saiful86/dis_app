// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwd_record_for_forwarded.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PwdRecordForForwardedData _$PwdRecordForForwardedDataFromJson(
        Map<String, dynamic> json) =>
    PwdRecordForForwardedData(
      recordsTotal: (json['RecordsTotal'] as num?)?.toInt() ?? 0,
      dataList: (json['OnlinePwdDataToSsoForwardList'] as List<dynamic>?)
          ?.map((e) =>
              PwdDataToDoctorVerifyEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PwdRecordForForwardedDataToJson(
        PwdRecordForForwardedData instance) =>
    <String, dynamic>{
      'RecordsTotal': instance.recordsTotal,
      'OnlinePwdDataToSsoForwardList': instance.dataList,
    };
