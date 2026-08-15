// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorInfoResponse _$DoctorInfoResponseFromJson(Map<String, dynamic> json) =>
    DoctorInfoResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      doctorEntity: json['Content'] == null
          ? null
          : DoctorInfoData.fromJson(json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DoctorInfoResponseToJson(DoctorInfoResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Content'] = instance.doctorEntity;
  return val;
}
