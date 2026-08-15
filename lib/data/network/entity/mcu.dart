import 'package:json_annotation/json_annotation.dart';
part 'mcu.g.dart';

@JsonSerializable()
class MCUEntity {

  @JsonKey(name: "MCUId")
  final int? mCUId;

  @JsonKey(name: "DistrictCode")
  final String? districtCode;

  @JsonKey(name: "MCUCode")
  final String? mCUCode;

  @JsonKey(name: "MCUNameEng")
  final String? mCUNameEng;

  @JsonKey(name: "MCUNameBng")
  final String? mCUNameBng;

  @JsonKey(name: "MCUType")
  final String? mCUType;

  @JsonKey(name: "UCDNameEng")
  final String? uCDNameEng;

  @JsonKey(name: "UCDNameBng")
  final String? uCDNameBng;

  @JsonKey(name: "IsUCDMultiple")
  final String? isUCDMultiple;


  MCUEntity({
      this.mCUId=0,
      this.districtCode="",
      this.mCUCode="",
      this.mCUNameEng="",
      this.mCUNameBng="",
      this.mCUType="",
      this.uCDNameEng="",
      this.uCDNameBng="",
      this.isUCDMultiple=""});

  factory MCUEntity.fromJson(Map<String, dynamic> json) =>
      _$MCUEntityFromJson(json);

  Map<String, dynamic> toJson() => _$MCUEntityToJson(this);

}