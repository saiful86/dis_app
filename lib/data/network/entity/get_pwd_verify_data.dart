
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_entity.dart';
import 'package:dis_mobile/data/network/entity/pwd_data_to_edit_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_pwd_verify_data.g.dart';

@JsonSerializable()
class GetPwdVerifyData{

  @JsonKey(name:'DateOfBirth')
  String? DateOfBirth;

  @JsonKey(name:'DisId')
  String? DisId;

  @JsonKey(name:'NameEnglish')
  String? NameEnglish;

  @JsonKey(name:'NameBangla')
  String? NameBangla;

  @JsonKey(name:'MotherName')
  String? MotherName;

  @JsonKey(name:'FatherName')
  String? FatherName;

  @JsonKey(name:'Mobile')
  String? Mobile;

  @JsonKey(name:'Place')
  String? Place;

  @JsonKey(name:'Divsion')
  String? Divsion;

  @JsonKey(name:'District')
  String? District;

  @JsonKey(name:'MCU')
  String? MCU;

  @JsonKey(name:'UM')
  String? UM;

  @JsonKey(name:'Ward')
  String? Ward;

  @JsonKey(name:'DisabilityType')
  String? DisabilityType;

  @JsonKey(name:'DegreeofDisability')
  String? DegreeofDisability;

  GetPwdVerifyData({
      this.DateOfBirth,
      this.DisId,
      this.NameEnglish,
      this.NameBangla,
      this.MotherName,
      this.FatherName,
      this.Mobile,
      this.Place,
      this.Divsion,
      this.District,
      this.MCU,
      this.UM,
      this.Ward, this.DisabilityType,this.DegreeofDisability});

  factory GetPwdVerifyData.fromJson(Map<String, dynamic> json) =>
      _$GetPwdVerifyDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetPwdVerifyDataToJson(this);


}