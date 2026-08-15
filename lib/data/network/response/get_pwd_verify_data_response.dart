import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
import '../../../app/model/pwd_verify_data.dart';
import '../entity/get_pwd_verify_data.dart';

part 'get_pwd_verify_data_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class GetPwdVerifyDataResponse
    extends BaseTransformer<GetPwdVerifyDataResponse, PWDVerifyData> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  GetPwdVerifyData? content;

  GetPwdVerifyDataResponse({this.status=0, this.message="",
      this.content}); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory GetPwdVerifyDataResponse.fromJson(Map<String, dynamic> json) =>
      _$GetPwdVerifyDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetPwdVerifyDataResponseToJson(this);

  @override
  GetPwdVerifyDataResponse restore(PWDVerifyData data) {
    return GetPwdVerifyDataResponse(
        content: GetPwdVerifyData());
  }

  @override
  PWDVerifyData transform() {
    return PWDVerifyData(
        DateOfBirth :content?.DateOfBirth??"",
        DisId :content?.DisId??"",
        NameEnglish :content?.NameEnglish??"",
        NameBangla :content?.NameBangla??"",
        MotherName :content?.MotherName??"",
        FatherName :content?.FatherName??"",
        Mobile :content?.Mobile??"",
        Place :content?.Place??"",
        Divsion :content?.Divsion??"",
        District :content?.District??"",
        MCU :content?.MCU??"",
        UM :content?.UM??"",
        Ward :content?.Ward??"",
        DisabilityType :content?.DisabilityType??"",
        DegreeofDisability :content?.DegreeofDisability??""
      );
  }
}
