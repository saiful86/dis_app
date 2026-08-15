import 'package:dis_mobile/data/model/generate_otp.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
import '../../../app/model/pwd_verify_data.dart';
import '../../../app/model/pwd_verify_data_by_nid.dart';
import '../../model/office_contact_data.dart';
import '../entity/generate_Otp_data_info.dart';
import '../entity/get_office_address.dart';
import '../entity/get_pwd_verify_data.dart';
import '../entity/get_pwd_verify_data_by_nid.dart';

part 'generate_otp_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class GenerateOtpApiResponse
    extends BaseTransformer<GenerateOtpApiResponse, GenerateOtpData> {
  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  GenerateOtpDataInfo? content;

  @JsonKey(name: 'SysMsg', defaultValue: "", includeIfNull: false)
  String? SysMsg;

  GenerateOtpApiResponse(
      {this.status = 0,
      this.message = "",
      this.content,
      this.SysMsg}); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory GenerateOtpApiResponse.fromJson(Map<String, dynamic> json) =>
      _$GenerateOtpApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateOtpApiResponseToJson(this);

  @override
  GenerateOtpApiResponse restore(GenerateOtpData data) {
    return GenerateOtpApiResponse(content: GenerateOtpDataInfo());
  }

  @override
  GenerateOtpData transform() {
    return GenerateOtpData(
        OtpCode: content?.OtpCode ?? "",
      UserId:content?.UserId ?? 0
    );
  }
}
