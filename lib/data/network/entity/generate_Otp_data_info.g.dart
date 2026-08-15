// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generate_Otp_data_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenerateOtpDataInfo _$GenerateOtpDataInfoFromJson(Map<String, dynamic> json) =>
    GenerateOtpDataInfo(
      UserId: (json['UserId'] as num?)?.toInt() ?? 0,
      OtpCode: json['OtpCode'] as String? ?? "",
    );

Map<String, dynamic> _$GenerateOtpDataInfoToJson(
        GenerateOtpDataInfo instance) =>
    <String, dynamic>{
      'UserId': instance.UserId,
      'OtpCode': instance.OtpCode,
    };
