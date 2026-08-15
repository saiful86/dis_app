import 'package:json_annotation/json_annotation.dart';

part 'generate_Otp_data_info.g.dart';

@JsonSerializable()
class GenerateOtpDataInfo{

  @JsonKey(name:'UserId')
  int? UserId;

  @JsonKey(name:'OtpCode')
  String? OtpCode;


  GenerateOtpDataInfo({this.UserId=0, this.OtpCode="",});

  factory GenerateOtpDataInfo.fromJson(Map<String, dynamic> json) =>
      _$GenerateOtpDataInfoFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateOtpDataInfoToJson(this);

  @override
  String toString() {
    return 'GenerateOtpData{UserId: $UserId, OtpCode: $OtpCode}';
  }
}