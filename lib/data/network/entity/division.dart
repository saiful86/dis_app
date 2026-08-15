import 'package:json_annotation/json_annotation.dart';
part 'division.g.dart';

@JsonSerializable()
class DivisionEntity {

  @JsonKey(name: "DivisionId")
  final int? divisionId;

  @JsonKey(name: "DivisionCode")
  final String? divisionCode;

  @JsonKey(name: "DivisionNameEng")
  final String? divisionNameEng;

  @JsonKey(name: "DivisionNameBng")
  final String? divisionNameBng;

  DivisionEntity({this.divisionId=0, this.divisionCode="", this.divisionNameEng="",
    this.divisionNameBng=""});

  factory DivisionEntity.fromJson(Map<String, dynamic> json) =>
      _$DivisionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DivisionEntityToJson(this);

}