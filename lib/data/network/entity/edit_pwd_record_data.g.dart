// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_pwd_record_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditPwdRecordData _$EditPwdRecordDataFromJson(Map<String, dynamic> json) =>
    EditPwdRecordData(
      recordsTotal: (json['RecordsTotal'] as num?)?.toInt() ?? 0,
      items: (json['PwdDataToEditList'] as List<dynamic>?)
          ?.map((e) => PwdDataToEditEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EditPwdRecordDataToJson(EditPwdRecordData instance) =>
    <String, dynamic>{
      'RecordsTotal': instance.recordsTotal,
      'PwdDataToEditList': instance.items,
    };
