
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pwd_record_for_approval_data.g.dart';

@JsonSerializable()
class PwdRecordForApprovalData{

  @JsonKey(name:'RecordsTotal')
  int? recordsTotal;

  @JsonKey(name:'PwdDataToApproveList' )
  List<PwdDataToDoctorVerifyEntity>? dataList;

  PwdRecordForApprovalData({this.recordsTotal=0, this.dataList});

  factory PwdRecordForApprovalData.fromJson(Map<String, dynamic> json) =>
      _$PwdRecordForApprovalDataFromJson(json);

  Map<String, dynamic> toJson() => _$PwdRecordForApprovalDataToJson(this);


}