import 'package:json_annotation/json_annotation.dart';

part 'doctor_info_data.g.dart';

@JsonSerializable()
class DoctorInfoData{

  @JsonKey(name:'RegistrationCodeEn')
  String? registrationCodeEn;

  @JsonKey(name:'RegistrationCodeBn')
  String? registrationCodeBn;

  @JsonKey(name:'DoctorNameEn')
  String? doctorNameEn;

  @JsonKey(name:'DoctorNameBn')
  String? doctorNameBn;

  DoctorInfoData({this.registrationCodeEn="", this.registrationCodeBn="",
      this.doctorNameEn="", this.doctorNameBn=""});

  factory DoctorInfoData.fromJson(Map<String, dynamic> json) =>
      _$DoctorInfoDataFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorInfoDataToJson(this);

}