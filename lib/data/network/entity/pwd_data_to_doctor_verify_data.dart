
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pwd_data_to_doctor_verify_data.g.dart';

@JsonSerializable()
class PwdDataToDoctorVerifyData{

  @JsonKey(name:'RecordsTotal')
  int? recordsTotal;

  @JsonKey(name:'PwdDataToDoctorVerifyList' )
  List<PwdDataToDoctorVerifyEntity>? dataList;

  PwdDataToDoctorVerifyData({this.recordsTotal=0, this.dataList});

  factory PwdDataToDoctorVerifyData.fromJson(Map<String, dynamic> json) =>
      _$PwdDataToDoctorVerifyDataFromJson(json);

  Map<String, dynamic> toJson() => _$PwdDataToDoctorVerifyDataToJson(this);


}