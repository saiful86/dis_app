
import 'package:json_annotation/json_annotation.dart';

part 'pwd_data_to_doctor_verify_entity.g.dart';

@JsonSerializable()
class PwdDataToDoctorVerifyEntity {

  @JsonKey(name:'FormId')
  String? formId;

  @JsonKey(name:'NameBangla')
  String? nameBangla;

  @JsonKey(name:'NameEnglish')
  String? nameEnglish;

  @JsonKey(name:'FatherName')
  String? fatherName;

  @JsonKey(name:'MotherName')
  String? motherName;

  PwdDataToDoctorVerifyEntity({this.formId="", this.nameBangla="", this.nameEnglish="",
      this.fatherName="", this.motherName=""});

  factory PwdDataToDoctorVerifyEntity.fromJson(Map<String, dynamic> json) =>
      _$PwdDataToDoctorVerifyEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PwdDataToDoctorVerifyEntityToJson(this);


}