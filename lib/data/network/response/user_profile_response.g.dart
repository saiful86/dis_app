// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfileResponse _$UserProfileResponseFromJson(Map<String, dynamic> json) =>
    UserProfileResponse(
      status: (json['Status'] as num?)?.toInt() ?? 404,
      message: json['Message'] as String? ?? '',
      userEntity: json['Content'] == null
          ? null
          : UserProfileData.fromJson(json['Content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserProfileResponseToJson(UserProfileResponse instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('Status', instance.status);
  writeNotNull('Message', instance.message);
  val['Content'] = instance.userEntity;
  return val;
}
