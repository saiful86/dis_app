// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dashboard_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDashboardData _$UserDashboardDataFromJson(Map<String, dynamic> json) =>
    UserDashboardData(
      waitingForApproved: (json['WaitingForApproved'] as num?)?.toInt() ?? 0,
      waitingForDoctorVerify:
          (json['WaitingForDoctorVerification'] as num?)?.toInt() ?? 0,
      completedRegistration:
          (json['CompletedRegistration'] as num?)?.toInt() ?? 0,
      totalIdCard: (json['TotalIDCard'] as num?)?.toInt() ?? 0,
      onlineRegistration: (json['OnlineRegistration'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$UserDashboardDataToJson(UserDashboardData instance) =>
    <String, dynamic>{
      'WaitingForApproved': instance.waitingForApproved,
      'WaitingForDoctorVerification': instance.waitingForDoctorVerify,
      'CompletedRegistration': instance.completedRegistration,
      'TotalIDCard': instance.totalIdCard,
      'OnlineRegistration': instance.onlineRegistration,
    };
