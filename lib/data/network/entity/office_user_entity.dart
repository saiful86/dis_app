import 'package:json_annotation/json_annotation.dart';
import 'office_user_item_entity.dart';
part 'office_user_entity.g.dart';

@JsonSerializable()
class OfficeUserEntity {

  @JsonKey(name:'RecordsTotal')
  int? recordsTotal;

  @JsonKey(name:'OfficeUserList')
  List<OfficeUserItemEntity>? officeUserList;

  OfficeUserEntity({this.recordsTotal=0, this.officeUserList});

  factory OfficeUserEntity.fromJson(Map<String, dynamic> json) =>
      _$OfficeUserEntityFromJson(json);

  Map<String, dynamic> toJson() => _$OfficeUserEntityToJson(this);

}