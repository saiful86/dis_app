
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_dashboard_data.g.dart';

@JsonSerializable()
class UserDashboardData{

  @JsonKey(name:'WaitingForApproved')
  int? waitingForApproved;

  @JsonKey(name:'WaitingForDoctorVerification')
  int? waitingForDoctorVerify;

  @JsonKey(name:'CompletedRegistration')
  int? completedRegistration;

  @JsonKey(name:'TotalIDCard')
  int? totalIdCard;

  @JsonKey(name:'OnlineRegistration')
  int? onlineRegistration;

  UserDashboardData({this.waitingForApproved=0,this.waitingForDoctorVerify=0,this.completedRegistration=0,this.totalIdCard=0,this.onlineRegistration=0});

  factory UserDashboardData.fromJson(Map<String, dynamic> json) =>
      _$UserDashboardDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserDashboardDataToJson(this);


}