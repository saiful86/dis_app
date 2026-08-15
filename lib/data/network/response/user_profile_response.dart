import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/network/entity/dis_status.dart';
import 'package:dis_mobile/data/network/entity/user_profile_data.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
part 'user_profile_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class UserProfileResponse
    extends BaseTransformer<UserProfileResponse, User> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  UserProfileData? userEntity;

  UserProfileResponse({this.status, this.message,this.userEntity});

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$UserProfileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileResponseToJson(this);

  @override
  UserProfileResponse restore(User data) {
    return UserProfileResponse();
  }

  @override
  User transform() {

    User user = User(
      id: userEntity?.id??0,
      userName: userEntity?.userName??"",
      roleId: userEntity?.roleId??0,
      roleName: userEntity?.roleName??"",
      name: userEntity?.name??"",
      email: userEntity?.email??"",
      phone: userEntity?.phone??"",
      photo: userEntity?.photo??"",
      divisionCode:userEntity?.divisionCode??"",
      divisionName:userEntity?.divisionName??"",
      districtCode:userEntity?.districtCode??"",
      districtName:userEntity?.districtName??"",
      mcuType:userEntity?.mcuType??"",
      mcuCode:userEntity?.mcuCode??"",
      mcuName:userEntity?.mcuName??"",
      umCode:userEntity?.umCode ??"",
      umName:userEntity?.umName ??"",
      umType:userEntity?.umType ??"",
      ucdNo :userEntity?.ucdNo ??"",
      ucdName:userEntity?.ucdName??"",
      address: userEntity?.address??"",
      website: userEntity?.website??"",
      signature: userEntity?.signature??"",
    );

    return user;
  }
}
