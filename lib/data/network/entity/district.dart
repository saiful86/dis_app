import 'package:json_annotation/json_annotation.dart';
part 'district.g.dart';

@JsonSerializable()
class DistrictEntity {

  @JsonKey(name: "DistrictId")
  final int? districtId;

  @JsonKey(name: "DivisionCode")
  final String? divisionCode;

  @JsonKey(name: "DistrictCode")
  final String? districtCode;

  @JsonKey(name: "DistrictNameEng")
  final String? districtNameEng;

  @JsonKey(name: "DistrictNameBng")
  final String? districtNameBng;


  DistrictEntity({this.districtId=0, this.divisionCode="", this.districtCode="",
      this.districtNameEng="", this.districtNameBng=""});

  factory DistrictEntity.fromJson(Map<String, dynamic> json) =>
      _$DistrictEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DistrictEntityToJson(this);

}