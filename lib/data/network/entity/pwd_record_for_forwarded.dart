
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pwd_record_for_forwarded.g.dart';

@JsonSerializable()
class PwdRecordForForwardedData{

  @JsonKey(name:'RecordsTotal')
  int? recordsTotal;

  @JsonKey(name:'OnlinePwdDataToSsoForwardList' )
  List<PwdDataToDoctorVerifyEntity>? dataList;

  PwdRecordForForwardedData({this.recordsTotal=0, this.dataList});

  factory PwdRecordForForwardedData.fromJson(Map<String, dynamic> json) =>
      _$PwdRecordForForwardedDataFromJson(json);

  Map<String, dynamic> toJson() => _$PwdRecordForForwardedDataToJson(this);


}