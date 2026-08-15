import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/network/entity/dis_status.dart';
import 'package:dis_mobile/data/network/entity/user_profile_data.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
part 'doctor_profile_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class DoctorProfileResponse
    extends BaseTransformer<DoctorProfileResponse, User> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  UserProfileData? userEntity;

  @JsonKey(name: 'SysMsg', defaultValue: "", includeIfNull: false)
  String? sysMsg;

  DoctorProfileResponse({this.status, this.message,this.userEntity,this.sysMsg});

  factory DoctorProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$DoctorProfileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorProfileResponseToJson(this);

  @override
  DoctorProfileResponse restore(User data) {
    return DoctorProfileResponse();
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
      doctorNameBn: userEntity?.doctorNameBn??"",
      doctorNameEn: userEntity?.doctorNameEn??"",
      registrationNumEn: userEntity?.registrationNumEn??"",
      registrationNumBn: userEntity?.registrationNumBn??"",
      designation: userEntity?.designation??"",
      workplace: userEntity?.workplace??"",
      mobile: userEntity?.mobile??"",
      photoData: userEntity?.photoData??"",
      signatureData: userEntity?.signatureData??"",
    );

    return user;
  }
}
