import 'package:json_annotation/json_annotation.dart';
part 'dis_status.g.dart';

@JsonSerializable()
class DisStatusEntity {

  @JsonKey(name: "Sex")
  final String gender;

  @JsonKey(name: "Autism")
  final int autism;

  @JsonKey(name: "PhysicalDisability")
  final int physicalDisability;

  @JsonKey(name: "LongtermmentalillnessDisability")
  final int longtermmentalillnessDisability;

  @JsonKey(name: "VisualDisability")
  final int visualDisability;

  @JsonKey(name: "VocalDisability")
  final int vocalDisability;

  @JsonKey(name: "IntellectualDisability")
  final int intellectualDisability;

  @JsonKey(name: "HearingDisability")
  final int hearingDisability;

  @JsonKey(name: "HearingandVisualDisability")
  final int hearingandVisualDisability;

  @JsonKey(name: "CerebralPalsy")
  final int cerebralPalsy;

  @JsonKey(name: "MultipleDisability")
  final int multipleDisability;

  @JsonKey(name: "DownSyndrome")
  final int downSyndrome;

  @JsonKey(name: "Others")
  final int others;

  @JsonKey(name: "SexTotal")
  final int totalNo;

  DisStatusEntity({
      this.gender = '',
      this.totalNo = 0,
      this.autism = 0,
      this.physicalDisability = 0,
      this.longtermmentalillnessDisability = 0,
      this.visualDisability = 0,
      this.vocalDisability = 0,
      this.intellectualDisability = 0,
      this.hearingDisability = 0,
      this.hearingandVisualDisability = 0,
      this.cerebralPalsy = 0,
      this.multipleDisability = 0,
      this.downSyndrome = 0,
      this.others = 0});

  factory DisStatusEntity.fromJson(Map<String, dynamic> json) =>
      _$DisStatusEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DisStatusEntityToJson(this);

  @override
  String toString() {
    return 'DisStatusEntity{gender: $gender, autism: $autism, physicalDisability: $physicalDisability, longtermmentalillnessDisability: $longtermmentalillnessDisability, visualDisability: $visualDisability, vocalDisability: $vocalDisability, intellectualDisability: $intellectualDisability, hearingDisability: $hearingDisability, hearingandVisualDisability: $hearingandVisualDisability, cerebralPalsy: $cerebralPalsy, multipleDisability: $multipleDisability, downSyndrome: $downSyndrome, others: $others, totalNo: $totalNo}';
  }
}
