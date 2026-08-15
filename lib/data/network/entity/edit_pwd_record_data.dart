
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_entity.dart';
import 'package:dis_mobile/data/network/entity/pwd_data_to_edit_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'edit_pwd_record_data.g.dart';

@JsonSerializable()
class EditPwdRecordData{

  @JsonKey(name:'RecordsTotal')
  int? recordsTotal;

  @JsonKey(name:'PwdDataToEditList' )
  List<PwdDataToEditEntity>? items;

  EditPwdRecordData({this.recordsTotal=0, this.items});

  factory EditPwdRecordData.fromJson(Map<String, dynamic> json) =>
      _$EditPwdRecordDataFromJson(json);

  Map<String, dynamic> toJson() => _$EditPwdRecordDataToJson(this);


}