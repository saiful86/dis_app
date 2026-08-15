import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/network/entity/app_update_data.dart';
import 'package:dis_mobile/data/network/entity/dis_status.dart';
import 'package:dis_mobile/data/network/entity/user_profile_data.dart';
import 'package:dis_mobile/domain/model/app_update_info.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
part 'app_update_info_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class AppUpdateInfoResponse
    extends BaseTransformer<AppUpdateInfoResponse, AppUpdateInfo> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  AppUpdateData? infoEntity;

  AppUpdateInfoResponse({this.status=0, this.message="",this.infoEntity});

  factory AppUpdateInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$AppUpdateInfoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AppUpdateInfoResponseToJson(this);

  @override
  AppUpdateInfoResponse restore(AppUpdateInfo data) {
    return AppUpdateInfoResponse();
  }

  @override
  AppUpdateInfo transform() {
   return AppUpdateInfo(
      versionName: infoEntity?.versionName??"",
      versionCode: infoEntity?.versionCode??0,
      isSoftUpdate: infoEntity?.isSoftUpdate??false,
    );
  }
}
