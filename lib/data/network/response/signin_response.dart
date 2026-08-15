import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/network/entity/user.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
part 'signin_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class SignInResponse
    extends BaseTransformer<SignInResponse, User> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  UserEntity? userEntity;


  SignInResponse({this.status=0, this.message="",
      this.userEntity}); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory SignInResponse.fromJson(Map<String, dynamic> json) =>
      _$SignInResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SignInResponseToJson(this);

  @override
  SignInResponse restore(User data) {
    return SignInResponse(
        userEntity: UserEntity());
  }

  @override
  User transform() {
    return User(
        name:userEntity?.name??"",
        userName:userEntity?.userName??"",
        id:userEntity?.id??0,
        roleId:userEntity?.roleId??0,
        roleName:userEntity?.roleName??"",
        email:userEntity?.email??"",
        phone:userEntity?.phone??"",
        divisionCode:userEntity?.divisionCode??"",
        divisionName:userEntity?.divisionName??"",
        districtCode:userEntity?.districtCode??"",
        districtName:userEntity?.districtName??"",
        mcuCode:userEntity?.mcuCode??"",
        mcuType:userEntity?.mcuType??"",
        mcuName:userEntity?.mcuName??"",
        umCode:userEntity?.umCode??"",
        umName:userEntity?.umName??"",
        umType:userEntity?.umType??"",
        ucdNo:userEntity?.ucdNo??"",
        ucdName:userEntity?.ucdName??"",
        photo:userEntity?.photo??"",
        doctorNameBn:userEntity?.doctorNameBn??"",
        doctorNameEn:userEntity?.doctorNameEn??"",
        registrationNumEn:userEntity?.registrationNumEn??"",
        registrationNumBn:userEntity?.registrationNumBn??"",
        designation:userEntity?.designation??"",
        workplace:userEntity?.workplace??"",
        mobile:userEntity?.mobile??"",
        photoData:userEntity?.photoData??"",
        signatureData:userEntity?.signatureData??"",
        hasListForVarification:userEntity?.hasListForVarification??false,
      );
  }

}
