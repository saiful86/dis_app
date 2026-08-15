
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'approved_pwd_record_data.g.dart';

@JsonSerializable()
class ApprovedPwdRecordData{

  @JsonKey(name:'RecordsTotal')
  int? recordsTotal;

  @JsonKey(name:'ApprovedPwdDataList' )
  List<PwdDataToDoctorVerifyEntity>? dataList;

  ApprovedPwdRecordData({this.recordsTotal=0, this.dataList});

  factory ApprovedPwdRecordData.fromJson(Map<String, dynamic> json) =>
      _$ApprovedPwdRecordDataFromJson(json);

  Map<String, dynamic> toJson() => _$ApprovedPwdRecordDataToJson(this);


}