// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generate_otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenerateOtpApiResponse _$GenerateOtpApiResponseFromJson(
        Map<String, dynamic> json) =>
    GenerateOtpApiResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      content: json['Content'] == null
          ? null
          : GenerateOtpDataInfo.fromJson(
              json['Content'] as Map<String, dynamic>),
      SysMsg: json['SysMsg'] as String? ?? '',
    );

Map<String, dynamic> _$GenerateOtpApiResponseToJson(
    GenerateOtpApiResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Content'] = instance.content;
  writeNotNull('SysMsg', instance.SysMsg);
  return val;
}
