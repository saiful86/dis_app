
import 'package:json_annotation/json_annotation.dart';

part 'pwd_data_to_edit_entity.g.dart';

@JsonSerializable()
class PwdDataToEditEntity {

  @JsonKey(name:'NIDBRIS')
  String? NIDBRIS;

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

  PwdDataToEditEntity({this.formId="", this.nameBangla="", this.nameEnglish="",
      this.fatherName="", this.motherName=""});

  factory PwdDataToEditEntity.fromJson(Map<String, dynamic> json) =>
      _$PwdDataToEditEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PwdDataToEditEntityToJson(this);


}