import 'package:json_annotation/json_annotation.dart';
part 'um.g.dart';

@JsonSerializable()
class UMEntity {

  @JsonKey(name: "UMId")
  final int? uMId;

  @JsonKey(name: "DistrictCode")
  final String? districtCode;

  @JsonKey(name: "MCUCode")
  final String? mCUCode;

  @JsonKey(name: "UMCode")
  final String? uMCode;

  @JsonKey(name: "UMNameEng")
  final String? uMNameEng;

  @JsonKey(name: "UMNameBng")
  final String? uMNameBng;

  @JsonKey(name: "UMType")
  final String? uMType;

  @JsonKey(name: "UCDNo")
  final String? uCDNo;

  @JsonKey(name: "UCDNameEng")
  final String? uCDNameEng;

  @JsonKey(name: "UCDNameBng")
  final String? uCDNameBng;


  UMEntity({
      this.uMId=0,
      this.districtCode="",
      this.mCUCode="",
      this.uMCode="",
      this.uMNameEng="",
      this.uMNameBng="",
      this.uMType="",
      this.uCDNo="",
      this.uCDNameEng="",
      this.uCDNameBng=""});

  factory UMEntity.fromJson(Map<String, dynamic> json) =>
      _$UMEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UMEntityToJson(this);

}