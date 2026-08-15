
import 'package:dis_mobile/app/model/pwd_record_item.dart';
import 'package:dis_mobile/data/model/approved_pwd_record_data.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/network/entity/approved_pwd_record_data.dart';
import 'package:dis_mobile/data/network/entity/user.dart';
import 'package:dis_mobile/data/network/entity/user_dashboard_data.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';

part 'user_dashboard_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class UserDashboardDataResponse
    extends BaseTransformer<UserDashboardDataResponse, User> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  UserDashboardData? content;

  UserDashboardDataResponse({this.status=0, this.message="", this.content});

  factory UserDashboardDataResponse.fromJson(Map<String, dynamic> json) =>
      _$UserDashboardDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserDashboardDataResponseToJson(this);

  @override
  UserDashboardDataResponse restore(User data) {
    return UserDashboardDataResponse(
        content: UserDashboardData());
  }

  @override
  User transform() {
    return User(
        waitingForDoctorVerify:content?.waitingForDoctorVerify??0,
        waitingForApproved:content?.waitingForApproved??0,
        approvedRecords:content?.completedRegistration??0,
        totalIdCards:content?.totalIdCard??0,
        onlineApplications:content?.onlineRegistration??0
      );
  }
}
