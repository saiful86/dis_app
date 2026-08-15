// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_office_address_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOfficeAddressApiResponse _$GetOfficeAddressApiResponseFromJson(
        Map<String, dynamic> json) =>
    GetOfficeAddressApiResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      content: json['Content'] == null
          ? null
          : GetOfficeAddress.fromJson(json['Content'] as Map<String, dynamic>),
      SysMsg: json['SysMsg'] as String? ?? '',
    );

Map<String, dynamic> _$GetOfficeAddressApiResponseToJson(
    GetOfficeAddressApiResponse instance) {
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
