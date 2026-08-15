//import 'package:json_annotation/json_annotation;
import 'package:json_annotation/json_annotation.dart';

part 'ward.g.dart';

@JsonSerializable()
class WardEntity {

  @JsonKey(name: "WardId")
  final int? wardId;

  @JsonKey(name: "DistrictCode")
  final String? districtCode;

  @JsonKey(name: "MCUCode")
  final String? mCUCode;

  @JsonKey(name: "UMCode")
  final String? uMCode;

  @JsonKey(name: "WardCode")
  final String? wardCode;

  @JsonKey(name: "WardNameEng")
  final String? wardNameEng;

  @JsonKey(name: "WardNameBng")
  final String? wardNameBng;

  @JsonKey(name: "UCDNo")
  final String? uCDNo;

  @JsonKey(name: "UCDNameEng")
  final String? uCDNameEng;

  @JsonKey(name: "CDNameBng")
  final String? cDNameBng;


  WardEntity({
      this.wardId = 0,
      this.districtCode = "",
      this.mCUCode="",
      this.uMCode="",
      this.wardCode="",
      this.wardNameEng="",
      this.wardNameBng="",
      this.uCDNo="",
      this.uCDNameEng="",
      this.cDNameBng=""});

  factory WardEntity.fromJson(Map<String, dynamic> json) =>
      _$WardEntityFromJson(json);

  Map<String, dynamic> toJson() => _$WardEntityToJson(this);

}